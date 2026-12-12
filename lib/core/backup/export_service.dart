import 'dart:convert';
import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/features/analytics/domain/analytics_service.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ExportService {
  ExportService(this._db);

  final AppDatabase _db;

  Future<String> exportTransactionsCsv({String? messId}) async {
    final messes = await _db.messDao.getAllMesses(includeArchived: true);
    final messMap = {for (final m in messes) m.id: m};
    final txs = await _db.consumptionDao.queryTransactions(
      HistoryFilter(messId: messId),
      limit: 100000,
      offset: 0,
    );

    final buf = StringBuffer();
    buf.writeln(
      'transaction_id,mess_name,currency,consumed_local_datetime,consumed_at_utc,type,item_or_package,category,meal_session,quantity,unit,unit_price_decimal,total_price_decimal,unit_price_minor,total_price_minor,price_source,price_revision,status,notes',
    );
    for (final tx in txs) {
      final mess = messMap[tx.messId];
      final localStr = TimezoneHelper.formatDateTime(
        tx.consumedAtUtc,
        tx.localTimezone,
        datePattern: 'yyyy-MM-dd',
        use24Hour: true,
      );
      buf.writeln([
        _csv(tx.id),
        _csv(mess?.name ?? ''),
        _csv(mess?.currencyCode ?? 'INR'),
        _csv(localStr),
        tx.consumedAtUtc,
        _csv(tx.transactionType),
        _csv(tx.itemNameSnapshot),
        _csv(tx.categoryNameSnapshot),
        _csv(tx.mealSessionNameSnapshot ?? ''),
        _csv(MoneyMath.formatQuantityMilli(tx.quantityMilli)),
        _csv(tx.unitSnapshot),
        _csv(MoneyMath.formatEditablePaise(tx.unitPricePaise)),
        _csv(MoneyMath.formatEditablePaise(tx.totalPricePaise)),
        tx.unitPricePaise,
        tx.totalPricePaise,
        _csv(tx.priceSource),
        tx.priceRevision,
        _csv(tx.transactionStatus),
        _csv(tx.notes),
      ].join(','));
    }
    return buf.toString();
  }

  Future<String> exportMenuCsv(String messId) async {
    final mess = await _db.messDao.getMessById(messId);
    final items = await _db.menuDao.getMenuWithPrices(messId, includeArchived: true);
    final buf = StringBuffer();
    buf.writeln('mess_name,currency,category,item_name,unit,current_price,active,revision');
    for (final entry in items) {
      buf.writeln([
        _csv(mess?.name ?? ''),
        _csv(mess?.currencyCode ?? 'INR'),
        _csv(entry.category.name),
        _csv(entry.item.itemName),
        _csv(entry.item.defaultUnit),
        _csv(
          entry.currentPrice == null
              ? ''
              : MoneyMath.formatEditablePaise(entry.currentPrice!.priceInPaise),
        ),
        entry.item.isActive,
        entry.currentPrice?.priceRevision ?? 1,
      ].join(','));
    }
    return buf.toString();
  }

  Future<String> exportPriceHistoryCsv(String messId) async {
    final mess = await _db.messDao.getMessById(messId);
    final items = await _db.menuDao.getItems(messId, includeArchived: true);
    final buf = StringBuffer();
    buf.writeln(
      'mess_name,currency,item_name,unit,price_decimal,price_minor,price_revision,effective_from_local,effective_until_local',
    );
    for (final item in items) {
      final prices = await _db.menuDao.getItemPriceHistory(item.id);
      for (final p in prices) {
        buf.writeln([
          _csv(mess?.name ?? ''),
          _csv(mess?.currencyCode ?? 'INR'),
          _csv(item.itemName),
          _csv(item.defaultUnit),
          _csv(MoneyMath.formatEditablePaise(p.priceInPaise)),
          p.priceInPaise,
          p.priceRevision,
          _csv(
            TimezoneHelper.formatDateTime(
              p.effectiveFromUtc,
              mess?.timezone ?? TimezoneHelper.defaultTimezone,
              datePattern: 'yyyy-MM-dd',
              use24Hour: true,
            ),
          ),
          _csv(
            p.effectiveUntilUtc == null
                ? 'Present'
                : TimezoneHelper.formatDateTime(
                    p.effectiveUntilUtc!,
                    mess?.timezone ?? TimezoneHelper.defaultTimezone,
                    datePattern: 'yyyy-MM-dd',
                    use24Hour: true,
                  ),
          ),
        ].join(','));
      }
    }
    return buf.toString();
  }

  /// Generates an offline monthly PDF report using built-in Type1 Helvetica fonts
  /// and explicit currency codes (e.g. `INR 2,850`) so rendering never requires network fonts.
  Future<Uint8List> exportMonthlyPdfReport({
    String? messId,
    required int year,
    required int month,
    required String timezone,
    required String currencyCode,
  }) async {
    final mess = messId == null ? null : await _db.messDao.getMessById(messId);
    final startUtc = TimezoneHelper.startOfMonthUtcMs(year, month, timezone);
    final endUtc = TimezoneHelper.endOfMonthUtcMs(year, month, timezone);
    final prevDt = DateTime(year, month - 1);
    final prevStart = TimezoneHelper.startOfMonthUtcMs(prevDt.year, prevDt.month, timezone);
    final prevEnd = TimezoneHelper.endOfMonthUtcMs(prevDt.year, prevDt.month, timezone);

    final report = await AnalyticsService(_db).generateReport(
      messId: messId,
      startUtcMs: startUtc,
      endUtcMs: endUtc,
      prevStartUtcMs: prevStart,
      prevEndUtcMs: prevEnd,
      timezone: timezone,
      referenceYear: year,
      referenceMonth: month,
    );

    final monthLabel = DateFormat('MMMM yyyy').format(DateTime(year, month));
    final titleScope = mess?.name ?? 'All Messes Combined';

    String fmtMoney(int paise) {
      final sign = paise < 0 ? '-' : '';
      final abs = paise.abs();
      final major = abs ~/ 100;
      final minor = abs % 100;
      final dec = minor == 0 ? '' : '.${minor.toString().padLeft(2, '0')}';
      return '$sign$currencyCode $major$dec';
    }

    final doc = pw.Document();
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (ctx) => [
          pw.Header(
            level: 0,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Mess Ledger - Monthly Expenditure Report',
                  style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
                ),
                pw.SizedBox(height: 4),
                pw.Text('$titleScope | $monthLabel | Timezone: $timezone'),
              ],
            ),
          ),
          pw.SizedBox(height: 10),
          pw.TableHelper.fromTextArray(
            headers: const ['Metric', 'Value'],
            data: [
              ['Total Expenditure', fmtMoney(report.totalPaise)],
              ['Recorded Transactions', '${report.entryCount}'],
              ['Days with Records', '${report.recordedDayCount}'],
              ['Days without Records', '${report.daysWithoutRecords}'],
              ['Average per Recorded Day', fmtMoney(report.averagePerRecordedDayPaise)],
              [
                'Highest Day',
                report.highestDayKey == null
                    ? '-'
                    : '${fmtMoney(report.highestDayPaise)} (${report.highestDayKey})',
              ],
              ['Meal Package Expenditure', fmtMoney(report.packageExpenditurePaise)],
              ['Individual Items Expenditure', fmtMoney(report.individualExpenditurePaise)],
            ],
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Category Breakdown',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          if (report.categoryRows.isEmpty)
            pw.Text('No entries recorded for this period.')
          else
            pw.TableHelper.fromTextArray(
              headers: const ['Category', 'Entries', 'Total'],
              data: report.categoryRows
                  .map(
                    (c) => [
                      c.categoryName,
                      '${c.entryCount}',
                      fmtMoney(c.totalPaise),
                    ],
                  )
                  .toList(),
            ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Item Breakdown',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          if (report.itemRows.isEmpty)
            pw.Text('No items recorded for this period.')
          else
            pw.TableHelper.fromTextArray(
              headers: const ['Item', 'Quantity', 'Entries', 'Total', 'Share'],
              data: report.itemRows
                  .map(
                    (i) => [
                      i.itemName,
                      '${MoneyMath.formatQuantityMilli(i.totalQuantityMilli)} ${i.unit}',
                      '${i.entryCount}',
                      fmtMoney(i.totalPaise),
                      '${i.sharePercent}%',
                    ],
                  )
                  .toList(),
            ),
        ],
      ),
    );

    return doc.save();
  }

  static Uint8List utf8WithBom(String csvContent) =>
      Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(csvContent)]);

  static String _csv(String value) {
    final escaped = value.replaceAll('"', '""');
    if (escaped.contains(',') ||
        escaped.contains('"') ||
        escaped.contains('\n') ||
        escaped.contains('\r')) {
      return '"$escaped"';
    }
    return escaped;
  }
}
