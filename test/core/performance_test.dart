import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';

void main() {
  setUpAll(() {
    TimezoneHelper.ensureInitialized();
  });

  test('handles 1,000 menu items and 10,000 consumption transactions responsively',
      () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async => db.close());

    final mess = await db.messDao.createMess(name: 'High Volume Hostel Mess');
    final cat = await db.menuDao.createCategory(messId: mess.id, name: 'Lunch');
    final now = DateTime.utc(2026, 12, 12, 12, 0).millisecondsSinceEpoch;

    // Insert 1,000 menu items + prices in a batch.
    final itemIds = <String>[];
    await db.batch((b) {
      for (var i = 0; i < 1000; i++) {
        final itemId = IdGenerator.newId();
        itemIds.add(itemId);
        b.insert(
          db.menuItems,
          MenuItemsCompanion.insert(
            id: itemId,
            messId: mess.id,
            categoryId: cat.id,
            itemName: 'Item $i',
            defaultUnit: const Value('plate'),
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );
        b.insert(
          db.menuItemPriceHistory,
          MenuItemPriceHistoryCompanion.insert(
            id: IdGenerator.newId(),
            messId: mess.id,
            menuItemId: itemId,
            priceInPaise: 2000,
            effectiveFromUtc: now - 86400000,
            createdAtUtc: now,
          ),
        );
      }
    });

    // Insert 10,000 consumption transactions in a batch.
    final startTs = DateTime.utc(2026, 1, 1).millisecondsSinceEpoch;
    await db.batch((b) {
      for (var i = 0; i < 10000; i++) {
        b.insert(
          db.consumptionTransactions,
          ConsumptionTransactionsCompanion.insert(
            id: IdGenerator.newId(),
            messId: mess.id,
            transactionType: 'INDIVIDUAL_ITEM',
            menuItemId: Value(itemIds[i % 1000]),
            itemNameSnapshot: 'Item ${i % 1000}',
            categoryNameSnapshot: const Value('Lunch'),
            quantityMilli: 1000,
            unitSnapshot: 'plate',
            unitPricePaise: 2000,
            totalPricePaise: 2000,
            priceSource: 'CURRENT_LOCAL',
            consumedAtUtc: startTs + i * 60000,
            idempotencyKey: 'perf-$i',
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );
      }
    });

    final sw = Stopwatch()..start();
    final summary = await db.consumptionDao.getActiveSummary(
      messId: mess.id,
      startUtcMs: startTs,
      endUtcMs: startTs + 10000 * 60000,
    );
    final page1 = await db.consumptionDao.queryTransactions(
      HistoryFilter(messId: mess.id),
      limit: 50,
      offset: 0,
    );
    final breakdown = await db.consumptionDao.getItemBreakdown(
      messId: mess.id,
      startUtcMs: startTs,
      endUtcMs: startTs + 10000 * 60000,
    );
    sw.stop();

    expect(summary.entryCount, 10000);
    expect(summary.totalPaise, 20000000);
    expect(page1.length, 50);
    expect(breakdown.length, 1000);
    expect(sw.elapsedMilliseconds, lessThan(2000));
  });
}
