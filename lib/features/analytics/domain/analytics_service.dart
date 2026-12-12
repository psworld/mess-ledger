import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';

class DailyTrendPoint {
  const DailyTrendPoint({
    required this.dayNumber,
    required this.dayKey,
    required this.totalPaise,
    required this.hasRecords,
  });

  final int dayNumber;
  final String dayKey;
  final int totalPaise;
  final bool hasRecords;
}

class MonthlyComparisonPoint {
  const MonthlyComparisonPoint({
    required this.year,
    required this.month,
    required this.label,
    required this.totalPaise,
    required this.entryCount,
  });

  final int year;
  final int month;
  final String label;
  final int totalPaise;
  final int entryCount;
}

class ItemAnalyticsRow {
  const ItemAnalyticsRow({
    required this.itemName,
    required this.unit,
    required this.totalQuantityMilli,
    required this.totalPaise,
    required this.averageUnitPricePaise,
    required this.entryCount,
    required this.sharePercent,
  });

  final String itemName;
  final String unit;
  final int totalQuantityMilli;
  final int totalPaise;
  final int averageUnitPricePaise;
  final int entryCount;
  final int sharePercent;
}

class AnalyticsReport {
  const AnalyticsReport({
    required this.totalPaise,
    required this.entryCount,
    required this.recordedDayCount,
    required this.daysWithZeroExpenditure,
    required this.daysWithoutRecords,
    required this.averagePerRecordedDayPaise,
    required this.highestDayPaise,
    required this.highestDayKey,
    required this.lowestDayPaise,
    required this.lowestDayKey,
    required this.previousPeriodTotalPaise,
    required this.changePercent,
    required this.itemRows,
    required this.categoryRows,
    required this.packageRows,
    required this.totalPackagesConsumedMilli,
    required this.packageExpenditurePaise,
    required this.individualExpenditurePaise,
    required this.dailyTrend,
    required this.monthlyComparison,
  });

  final int totalPaise;
  final int entryCount;
  final int recordedDayCount;
  final int daysWithZeroExpenditure;
  final int daysWithoutRecords;
  final int averagePerRecordedDayPaise;
  final int highestDayPaise;
  final String? highestDayKey;
  final int lowestDayPaise;
  final String? lowestDayKey;
  final int previousPeriodTotalPaise;
  final int? changePercent;
  final List<ItemAnalyticsRow> itemRows;
  final List<CategoryBreakdownRow> categoryRows;
  final List<PackageBreakdownRow> packageRows;
  final int totalPackagesConsumedMilli;
  final int packageExpenditurePaise;
  final int individualExpenditurePaise;
  final List<DailyTrendPoint> dailyTrend;
  final List<MonthlyComparisonPoint> monthlyComparison;
}

class AnalyticsService {
  AnalyticsService(this._db);
  final AppDatabase _db;

  Future<AnalyticsReport> generateReport({
    String? messId,
    required int startUtcMs,
    required int endUtcMs,
    required int prevStartUtcMs,
    required int prevEndUtcMs,
    required String timezone,
    required int referenceYear,
    required int referenceMonth,
  }) async {
    final summary = await _db.consumptionDao.getActiveSummary(
      messId: messId,
      startUtcMs: startUtcMs,
      endUtcMs: endUtcMs,
    );
    final prevSummary = await _db.consumptionDao.getActiveSummary(
      messId: messId,
      startUtcMs: prevStartUtcMs,
      endUtcMs: prevEndUtcMs,
    );
    final dailyTotals = await _db.consumptionDao.getDailyTotals(
      messId: messId,
      startUtcMs: startUtcMs,
      endUtcMs: endUtcMs,
      timezone: timezone,
    );
    final itemBreakdown = await _db.consumptionDao.getItemBreakdown(
      messId: messId,
      startUtcMs: startUtcMs,
      endUtcMs: endUtcMs,
    );
    final categoryBreakdown = await _db.consumptionDao.getCategoryBreakdown(
      messId: messId,
      startUtcMs: startUtcMs,
      endUtcMs: endUtcMs,
    );
    final packageBreakdown = await _db.consumptionDao.getPackageBreakdown(
      messId: messId,
      startUtcMs: startUtcMs,
      endUtcMs: endUtcMs,
    );

    final activeTxs = await _db.consumptionDao.getActiveTransactionsForPeriod(
      messId: messId,
      startUtcMs: startUtcMs,
      endUtcMs: endUtcMs,
    );

    var pkgTotal = 0;
    var indTotal = 0;
    for (final tx in activeTxs) {
      if (tx.transactionType == TransactionType.mealPackage.dbValue) {
        pkgTotal += tx.totalPricePaise;
      } else {
        indTotal += tx.totalPricePaise;
      }
    }

    var highestPaise = 0;
    String? highestKey;
    var lowestPaise = 0;
    String? lowestKey;
    var zeroExpDays = 0;

    for (final entry in dailyTotals.entries) {
      final v = entry.value.totalPaise;
      if (v == 0) zeroExpDays++;
      if (highestKey == null || v > highestPaise) {
        highestPaise = v;
        highestKey = entry.key;
      }
      if (lowestKey == null || v < lowestPaise) {
        lowestPaise = v;
        lowestKey = entry.key;
      }
    }

    // Enumerate calendar days in [startUtcMs, endUtcMs] to distinguish recorded vs unrecorded days.
    final startLocal = TimezoneHelper.fromUtcEpochMs(startUtcMs, timezone);
    final endLocal = TimezoneHelper.fromUtcEpochMs(endUtcMs, timezone);
    final totalCalendarDays = DateTime.utc(endLocal.year, endLocal.month, endLocal.day)
            .difference(DateTime.utc(startLocal.year, startLocal.month, startLocal.day))
            .inDays +
        1;
    final recordedDays = dailyTotals.length;
    final daysWithoutRecords =
        (totalCalendarDays - recordedDays).clamp(0, totalCalendarDays);

    final avgPerRecordedDay = recordedDays == 0
        ? 0
        : (summary.totalPaise + recordedDays ~/ 2) ~/ recordedDays;

    int? changePercent;
    if (prevSummary.totalPaise > 0) {
      final diff = summary.totalPaise - prevSummary.totalPaise;
      changePercent = MoneyMath.percentOf(
        numerator: diff.abs(),
        denominator: prevSummary.totalPaise,
      );
      if (diff < 0) changePercent = -changePercent;
    }

    final itemRows = itemBreakdown.map((row) {
      final avgUnit = row.totalQuantityMilli == 0
          ? 0
          : ((BigInt.from(row.totalPaise) * BigInt.from(MoneyMath.milliPerUnit) +
                      BigInt.from(row.totalQuantityMilli ~/ 2)) ~/
                  BigInt.from(row.totalQuantityMilli))
              .toInt();
      return ItemAnalyticsRow(
        itemName: row.itemName,
        unit: row.unit,
        totalQuantityMilli: row.totalQuantityMilli,
        totalPaise: row.totalPaise,
        averageUnitPricePaise: avgUnit,
        entryCount: row.entryCount,
        sharePercent: MoneyMath.percentOf(
          numerator: row.totalPaise,
          denominator: summary.totalPaise,
        ),
      );
    }).toList();

    final trend = <DailyTrendPoint>[];
    final loopDays = totalCalendarDays.clamp(1, 31);
    for (var i = 0; i < loopDays; i++) {
      final d = DateTime.utc(startLocal.year, startLocal.month, startLocal.day)
          .add(Duration(days: i));
      final key =
          '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
      final metrics = dailyTotals[key];
      trend.add(
        DailyTrendPoint(
          dayNumber: d.day,
          dayKey: key,
          totalPaise: metrics?.totalPaise ?? 0,
          hasRecords: metrics != null,
        ),
      );
    }

    const monthShort = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final monthlyPoints = <MonthlyComparisonPoint>[];
    for (var offset = 5; offset >= 0; offset--) {
      final dt = DateTime(referenceYear, referenceMonth - offset, 1);
      final mStart = TimezoneHelper.startOfMonthUtcMs(dt.year, dt.month, timezone);
      final mEnd = TimezoneHelper.endOfMonthUtcMs(dt.year, dt.month, timezone);
      final mSum = await _db.consumptionDao.getActiveSummary(
        messId: messId,
        startUtcMs: mStart,
        endUtcMs: mEnd,
      );
      monthlyPoints.add(
        MonthlyComparisonPoint(
          year: dt.year,
          month: dt.month,
          label: monthShort[dt.month - 1],
          totalPaise: mSum.totalPaise,
          entryCount: mSum.entryCount,
        ),
      );
    }

    final totalPkgQty = packageBreakdown.fold<int>(
      0,
      (sum, row) => sum + row.totalQuantityMilli,
    );

    return AnalyticsReport(
      totalPaise: summary.totalPaise,
      entryCount: summary.entryCount,
      recordedDayCount: recordedDays,
      daysWithZeroExpenditure: zeroExpDays,
      daysWithoutRecords: daysWithoutRecords,
      averagePerRecordedDayPaise: avgPerRecordedDay,
      highestDayPaise: highestPaise,
      highestDayKey: highestKey,
      lowestDayPaise: lowestKey == null ? 0 : lowestPaise,
      lowestDayKey: lowestKey,
      previousPeriodTotalPaise: prevSummary.totalPaise,
      changePercent: changePercent,
      itemRows: itemRows,
      categoryRows: categoryBreakdown,
      packageRows: packageBreakdown,
      totalPackagesConsumedMilli: totalPkgQty,
      packageExpenditurePaise: pkgTotal,
      individualExpenditurePaise: indTotal,
      dailyTrend: trend,
      monthlyComparison: monthlyPoints,
    );
  }
}
