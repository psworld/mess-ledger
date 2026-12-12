import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('seeds default meal sessions and isolates multiple messes', () async {
    final sessions = await db.consumptionDao.getMealSessions();
    expect(sessions.map((s) => s.name), containsAll(['Breakfast', 'Lunch', 'Dinner']));

    final mainMess = await db.messDao.createMess(name: 'IGMC Main Mess');
    final bhabha = await db.messDao.createMess(name: 'Bhabha Hostel Mess');

    final mainCat = await db.menuDao.createCategory(messId: mainMess.id, name: 'Lunch');
    final bhabhaCat = await db.menuDao.createCategory(messId: bhabha.id, name: 'Lunch');

    final mainDal = await db.menuDao.createMenuItem(
      messId: mainMess.id,
      categoryId: mainCat.id,
      itemName: 'Dal',
      defaultUnit: 'bowl',
      initialPriceInPaise: 2000,
    );
    await db.menuDao.createMenuItem(
      messId: bhabha.id,
      categoryId: bhabhaCat.id,
      itemName: 'Rice',
      defaultUnit: 'plate',
      initialPriceInPaise: 2500,
    );

    // Attempting to record Main Mess item under Bhabha Mess must fail.
    await expectLater(
      db.consumptionDao.recordBatchConsumption(
        messId: bhabha.id,
        consumedAtUtc: DateTime.utc(2026, 12, 12, 8, 0).millisecondsSinceEpoch,
        batchIdempotencyKey: 'cross-mess-1',
        items: [
          IndividualConsumptionInput(menuItemId: mainDal.id, quantityMilli: 1000),
        ],
      ),
      throwsA(isA<ValidationException>()),
    );

    expect(await db.checkForeignKeysValid(), isTrue);
  });

  test('preserves historical prices on retrospective & post-update consumption', () async {
    final mess = await db.messDao.createMess(name: 'Main Mess');
    final cat = await db.menuDao.createCategory(messId: mess.id, name: 'Lunch');

    final dec1 = DateTime.utc(2025, 12, 1).millisecondsSinceEpoch;
    final dec31Consume = DateTime.utc(2025, 12, 31, 13, 0).millisecondsSinceEpoch;
    final jan1Effective = DateTime.utc(2026, 1, 1).millisecondsSinceEpoch;
    final jan2Consume = DateTime.utc(2026, 1, 2, 13, 0).millisecondsSinceEpoch;

    final dal = await db.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: cat.id,
      itemName: 'Dal',
      defaultUnit: 'bowl',
      initialPriceInPaise: 2000,
      effectiveFromUtc: dec1,
    );

    await db.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: dec31Consume,
      batchIdempotencyKey: 'dec-31',
      items: [IndividualConsumptionInput(menuItemId: dal.id, quantityMilli: 1000)],
    );

    // Price increases from ₹20 to ₹25 starting Jan 1.
    await db.menuDao.updateItemPrice(
      menuItemId: dal.id,
      newPriceInPaise: 2500,
      effectiveFromUtc: jan1Effective,
      reason: 'New semester rate',
    );

    await db.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: jan2Consume,
      batchIdempotencyKey: 'jan-2',
      items: [IndividualConsumptionInput(menuItemId: dal.id, quantityMilli: 1000)],
    );

    final decSummary = await db.consumptionDao.getActiveSummary(
      messId: mess.id,
      startUtcMs: dec1,
      endUtcMs: jan1Effective - 1,
    );
    final janSummary = await db.consumptionDao.getActiveSummary(
      messId: mess.id,
      startUtcMs: jan1Effective,
      endUtcMs: DateTime.utc(2026, 1, 31).millisecondsSinceEpoch,
    );

    expect(decSummary.totalPaise, 2000);
    expect(janSummary.totalPaise, 2500);
  });

  test('meal package snapshots components without double-charging', () async {
    final mess = await db.messDao.createMess(name: 'Bhabha Hostel Mess');
    final breakfast = await db.menuDao.createCategory(messId: mess.id, name: 'Breakfast');
    final paratha = await db.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: breakfast.id,
      itemName: 'Paratha',
      defaultUnit: 'piece',
      initialPriceInPaise: 1500,
    );
    final curd = await db.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: breakfast.id,
      itemName: 'Curd',
      defaultUnit: 'bowl',
      initialPriceInPaise: 1500,
    );

    final pkg = await db.mealPackageDao.createPackage(
      messId: mess.id,
      packageName: 'Standard Breakfast',
      priceInPaise: 4000,
      components: [
        PackageComponentInput(
          menuItemId: paratha.id,
          defaultQuantityMilli: 2000,
          unitSnapshot: 'piece',
        ),
        PackageComponentInput(
          menuItemId: curd.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'bowl',
        ),
      ],
    );

    final t = DateTime.utc(2026, 12, 12, 8, 30).millisecondsSinceEpoch;
    final txs = await db.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: t,
      batchIdempotencyKey: 'pkg-batch-1',
      packages: [PackageConsumptionInput(packageId: pkg.id, quantityMilli: 1000)],
      items: [IndividualConsumptionInput(menuItemId: curd.id, quantityMilli: 1000)],
    );

    expect(txs.length, 2);
    final summary = await db.consumptionDao.getActiveSummary(
      messId: mess.id,
      startUtcMs: t - 1000,
      endUtcMs: t + 1000,
    );
    // 1 package (₹40) + 1 extra curd (₹15) = ₹55 (5500 paise)
    expect(summary.totalPaise, 5500);

    final pkgTx = txs.firstWhere((e) => e.transactionType == TransactionType.mealPackage.dbValue);
    final snapshots = await db.consumptionDao.getPackageComponentsForTransaction(pkgTx.id);
    expect(snapshots.length, 2);
  });

  test('prevents duplicate batch submission, supports void/correction, and maintains audit chain',
      () async {
    final mess = await db.messDao.createMess(name: 'Main Mess');
    final cat = await db.menuDao.createCategory(messId: mess.id, name: 'Breakfast');
    final tea = await db.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: cat.id,
      itemName: 'Tea',
      defaultUnit: 'cup',
      initialPriceInPaise: 1000,
    );

    final t = DateTime.utc(2026, 12, 12, 9, 0).millisecondsSinceEpoch;
    final saved = await db.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: t,
      batchIdempotencyKey: 'unique-key-1',
      items: [IndividualConsumptionInput(menuItemId: tea.id, quantityMilli: 1000)],
    );

    await expectLater(
      db.consumptionDao.recordBatchConsumption(
        messId: mess.id,
        consumedAtUtc: t,
        batchIdempotencyKey: 'unique-key-1',
        items: [IndividualConsumptionInput(menuItemId: tea.id, quantityMilli: 1000)],
      ),
      throwsA(isA<DuplicateSubmissionException>()),
    );

    // Correct Tea from 1 cup to 2 cups.
    final replacement = await db.consumptionDao.correctTransaction(
      originalTransactionId: saved.single.id,
      newQuantityMilli: 2000,
      newUnitPricePaise: 1000,
      newConsumedAtUtc: t,
      reason: 'Had 2 cups',
    );
    expect(replacement.totalPricePaise, 2000);

    // Void the replacement.
    await db.consumptionDao.voidTransaction(
      transactionId: replacement.id,
      reason: 'Entered on wrong day',
    );

    final summary = await db.consumptionDao.getActiveSummary(
      messId: mess.id,
      startUtcMs: t - 1000,
      endUtcMs: t + 1000,
    );
    expect(summary.totalPaise, 0);
    expect(summary.entryCount, 0);

    // Mess with financial history cannot be silently deleted.
    await expectLater(
      db.messDao.deleteMessLocallyIfEmpty(mess.id),
      throwsA(isA<ValidationException>()),
    );

    // Hash-chained audit log verifies cleanly.
    final verification = await db.auditDao.verifyChain();
    expect(verification.isValid, isTrue);
    expect(verification.entriesChecked, greaterThanOrEqualTo(5));
  });

  test('migrates v1 SQLite database to v2 preserving all existing financial records', () async {
    final rawDb = raw_sqlite.sqlite3.openInMemory();
    rawDb.execute('PRAGMA user_version = 1;');
    rawDb.execute('''
      CREATE TABLE messes (
        id TEXT NOT NULL PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT NOT NULL DEFAULT '',
        location TEXT NOT NULL DEFAULT '',
        currency_code TEXT NOT NULL DEFAULT 'INR',
        timezone TEXT NOT NULL DEFAULT 'Asia/Kolkata',
        origin_mess_id TEXT,
        source_revision INTEGER NOT NULL DEFAULT 1,
        is_imported INTEGER NOT NULL DEFAULT 0,
        is_archived INTEGER NOT NULL DEFAULT 0,
        creator_label TEXT,
        notes TEXT NOT NULL DEFAULT '',
        created_at_utc INTEGER NOT NULL,
        updated_at_utc INTEGER NOT NULL,
        last_imported_at_utc INTEGER
      );
      CREATE TABLE menu_categories (
        id TEXT NOT NULL PRIMARY KEY,
        mess_id TEXT NOT NULL,
        name TEXT NOT NULL,
        description TEXT NOT NULL DEFAULT '',
        display_order INTEGER NOT NULL DEFAULT 0,
        is_archived INTEGER NOT NULL DEFAULT 0,
        created_at_utc INTEGER NOT NULL,
        updated_at_utc INTEGER NOT NULL
      );
      CREATE TABLE menu_items (
        id TEXT NOT NULL PRIMARY KEY,
        mess_id TEXT NOT NULL,
        category_id TEXT NOT NULL,
        item_name TEXT NOT NULL,
        description TEXT NOT NULL DEFAULT '',
        default_unit TEXT NOT NULL DEFAULT 'plate',
        display_order INTEGER NOT NULL DEFAULT 0,
        is_active INTEGER NOT NULL DEFAULT 1,
        created_at_utc INTEGER NOT NULL,
        updated_at_utc INTEGER NOT NULL,
        archived_at_utc INTEGER
      );
      CREATE TABLE menu_item_price_history (
        id TEXT NOT NULL PRIMARY KEY,
        mess_id TEXT NOT NULL,
        menu_item_id TEXT NOT NULL,
        price_in_paise INTEGER NOT NULL,
        effective_from_utc INTEGER NOT NULL,
        effective_until_utc INTEGER,
        price_revision INTEGER NOT NULL DEFAULT 1,
        created_at_utc INTEGER NOT NULL
      );
      CREATE TABLE meal_packages (
        id TEXT NOT NULL PRIMARY KEY,
        mess_id TEXT NOT NULL,
        package_name TEXT NOT NULL,
        description TEXT NOT NULL DEFAULT '',
        is_active INTEGER NOT NULL DEFAULT 1,
        created_at_utc INTEGER NOT NULL,
        updated_at_utc INTEGER NOT NULL,
        archived_at_utc INTEGER
      );
      CREATE TABLE meal_package_components (
        id TEXT NOT NULL PRIMARY KEY,
        package_id TEXT NOT NULL,
        menu_item_id TEXT NOT NULL,
        default_quantity_milli INTEGER NOT NULL,
        unit_snapshot TEXT NOT NULL
      );
      CREATE TABLE meal_package_price_history (
        id TEXT NOT NULL PRIMARY KEY,
        mess_id TEXT NOT NULL,
        package_id TEXT NOT NULL,
        price_in_paise INTEGER NOT NULL,
        effective_from_utc INTEGER NOT NULL,
        effective_until_utc INTEGER,
        price_revision INTEGER NOT NULL DEFAULT 1,
        created_at_utc INTEGER NOT NULL
      );
      CREATE TABLE consumption_transactions (
        id TEXT NOT NULL PRIMARY KEY,
        mess_id TEXT NOT NULL,
        transaction_type TEXT NOT NULL,
        menu_item_id TEXT,
        meal_package_id TEXT,
        item_name_snapshot TEXT NOT NULL,
        category_name_snapshot TEXT NOT NULL DEFAULT '',
        package_name_snapshot TEXT,
        quantity_milli INTEGER NOT NULL,
        unit_snapshot TEXT NOT NULL,
        unit_price_paise INTEGER NOT NULL,
        total_price_paise INTEGER NOT NULL,
        price_source TEXT NOT NULL,
        price_revision INTEGER NOT NULL DEFAULT 1,
        consumed_at_utc INTEGER NOT NULL,
        local_timezone TEXT NOT NULL DEFAULT 'Asia/Kolkata',
        notes TEXT NOT NULL DEFAULT '',
        transaction_status TEXT NOT NULL DEFAULT 'ACTIVE',
        superseded_by_transaction_id TEXT,
        correction_reason TEXT,
        import_status TEXT NOT NULL DEFAULT 'LOCAL',
        idempotency_key TEXT NOT NULL UNIQUE,
        created_at_utc INTEGER NOT NULL,
        updated_at_utc INTEGER NOT NULL
      );
      CREATE TABLE package_consumption_components (
        id TEXT NOT NULL PRIMARY KEY,
        package_transaction_id TEXT NOT NULL,
        menu_item_origin_id TEXT,
        item_name_snapshot TEXT NOT NULL,
        quantity_milli INTEGER NOT NULL,
        unit_snapshot TEXT NOT NULL
      );
      CREATE TABLE audit_logs (
        id TEXT NOT NULL PRIMARY KEY,
        entity_type TEXT NOT NULL,
        entity_id TEXT NOT NULL,
        action_type TEXT NOT NULL,
        old_value_json TEXT,
        new_value_json TEXT,
        reason TEXT,
        previous_entry_hash TEXT,
        entry_hash TEXT NOT NULL,
        performed_at_utc INTEGER NOT NULL
      );
      CREATE TABLE bill_reconciliations (
        id TEXT NOT NULL PRIMARY KEY,
        mess_id TEXT NOT NULL,
        billing_period_start_utc INTEGER NOT NULL,
        billing_period_end_utc INTEGER NOT NULL,
        reported_amount_paise INTEGER NOT NULL,
        recorded_consumption_amount_paise INTEGER NOT NULL,
        difference_paise INTEGER NOT NULL,
        notes TEXT NOT NULL DEFAULT '',
        bill_date_utc INTEGER NOT NULL,
        created_at_utc INTEGER NOT NULL,
        updated_at_utc INTEGER NOT NULL
      );
      CREATE TABLE bill_payments (
        id TEXT NOT NULL PRIMARY KEY,
        mess_id TEXT NOT NULL,
        reconciliation_id TEXT,
        amount_paise INTEGER NOT NULL,
        paid_at_utc INTEGER NOT NULL,
        payment_method TEXT NOT NULL DEFAULT 'UPI',
        reference_note TEXT NOT NULL DEFAULT '',
        created_at_utc INTEGER NOT NULL
      );
    ''');

    rawDb.execute(
      "INSERT INTO messes (id, name, created_at_utc, updated_at_utc) VALUES ('m1', 'Legacy Mess', 1000, 1000);",
    );
    rawDb.execute(
      "INSERT INTO consumption_transactions (id, mess_id, transaction_type, item_name_snapshot, quantity_milli, unit_snapshot, unit_price_paise, total_price_paise, price_source, consumed_at_utc, idempotency_key, created_at_utc, updated_at_utc) "
      "VALUES ('tx1', 'm1', 'INDIVIDUAL_ITEM', 'Rice', 1000, 'plate', 2500, 2500, 'CURRENT_LOCAL', 2000, 'legacy-k1', 2000, 2000);",
    );

    final upgradedDb = AppDatabase.forTesting(NativeDatabase.opened(rawDb));
    addTearDown(() async => upgradedDb.close());

    final messes = await upgradedDb.messDao.getAllMesses();
    expect(messes.single.name, 'Legacy Mess');

    final summary = await upgradedDb.consumptionDao.getActiveSummary(
      messId: 'm1',
      startUtcMs: 0,
      endUtcMs: 5000,
    );
    expect(summary.totalPaise, 2500);
    expect(summary.entryCount, 1);

    // v2 tables and seeded meal sessions exist post-upgrade
    final sessions = await upgradedDb.consumptionDao.getMealSessions();
    expect(sessions.length, greaterThanOrEqualTo(6));
    expect(await upgradedDb.checkForeignKeysValid(), isTrue);
  });
}
