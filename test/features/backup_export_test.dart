import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mess_ledger/core/backup/backup_service.dart';
import 'package:mess_ledger/core/backup/export_service.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    TimezoneHelper.ensureInitialized();
  });

  test('exports and restores unencrypted and AES-256-GCM encrypted .messledger backups cleanly',
      () async {
    SharedPreferences.setMockInitialValues({});
    final prefsA = PreferencesService(await SharedPreferences.getInstance());
    final dbA = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async => dbA.close());

    final mess = await dbA.messDao.createMess(name: 'IGMC Main Mess');
    final cat = await dbA.menuDao.createCategory(messId: mess.id, name: 'Dinner');
    final dal = await dbA.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: cat.id,
      itemName: 'Dal',
      defaultUnit: 'bowl',
      initialPriceInPaise: 2000,
      effectiveFromUtc: DateTime.utc(2026, 12, 1).millisecondsSinceEpoch,
    );
    await dbA.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: DateTime.utc(2026, 12, 12, 15, 0).millisecondsSinceEpoch,
      batchIdempotencyKey: 'bk-tx-1',
      items: [IndividualConsumptionInput(menuItemId: dal.id, quantityMilli: 2000)],
    );
    await dbA.reconciliationDao.createReconciliation(
      messId: mess.id,
      billingPeriodStartUtc: DateTime.utc(2026, 12, 1).millisecondsSinceEpoch,
      billingPeriodEndUtc: DateTime.utc(2026, 12, 31).millisecondsSinceEpoch,
      reportedAmountPaise: 5000,
      billDateUtc: DateTime.utc(2026, 12, 31).millisecondsSinceEpoch,
    );

    final backupA = BackupService(dbA, prefsA);
    final plainBytes = await backupA.exportCompleteBackupBytes();
    final encryptedBytes = await backupA.exportCompleteBackupBytes(password: 'hostelSecret99');

    // Restore unencrypted backup into clean dbB.
    final dbB = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async => dbB.close());
    final prefsB = PreferencesService(await SharedPreferences.getInstance());
    final backupB = BackupService(dbB, prefsB);

    final inspectedPlain = await backupB.inspectBackupBytes(plainBytes);
    expect(inspectedPlain.manifest.encrypted, isFalse);
    expect(inspectedPlain.manifest.counts['consumption_transactions'], 1);

    await backupB.restoreBackup(inspectedPlain, createSafetyBackupFile: false);
    final restoredSummary = await dbB.consumptionDao.getActiveSummary(
      messId: mess.id,
      startUtcMs: DateTime.utc(2026, 12, 1).millisecondsSinceEpoch,
      endUtcMs: DateTime.utc(2026, 12, 31).millisecondsSinceEpoch,
    );
    expect(restoredSummary.totalPaise, 4000);
    expect(await dbB.checkForeignKeysValid(), isTrue);

    // Restore encrypted backup into clean dbC.
    final dbC = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async => dbC.close());
    final prefsC = PreferencesService(await SharedPreferences.getInstance());
    final backupC = BackupService(dbC, prefsC);

    final inspectedEnc = await backupC.inspectBackupBytes(encryptedBytes);
    expect(inspectedEnc.manifest.encrypted, isTrue);

    // Wrong password fails.
    await expectLater(
      backupC.restoreBackup(
        inspectedEnc,
        password: 'wrongPassword',
        createSafetyBackupFile: false,
      ),
      throwsA(isA<BackupException>()),
    );

    // Correct password succeeds.
    await backupC.restoreBackup(
      inspectedEnc,
      password: 'hostelSecret99',
      createSafetyBackupFile: false,
    );
    final restoredEncSummary = await dbC.consumptionDao.getActiveSummary(
      messId: mess.id,
      startUtcMs: DateTime.utc(2026, 12, 1).millisecondsSinceEpoch,
      endUtcMs: DateTime.utc(2026, 12, 31).millisecondsSinceEpoch,
    );
    expect(restoredEncSummary.totalPaise, 4000);

    // Corrupted bytes fail cleanly.
    await expectLater(
      backupC.inspectBackupBytes(Uint8List.fromList([1, 2, 3, 4])),
      throwsA(isA<BackupException>()),
    );
  });

  test('generates Transaction CSV, Menu CSV, Price History CSV, and Monthly PDF offline',
      () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async => db.close());

    final mess = await db.messDao.createMess(name: 'CSV Mess');
    final cat = await db.menuDao.createCategory(messId: mess.id, name: 'Breakfast');
    final item = await db.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: cat.id,
      itemName: 'Paratha, Aloo',
      defaultUnit: 'piece',
      initialPriceInPaise: 1500,
      effectiveFromUtc: DateTime.utc(2026, 12, 1).millisecondsSinceEpoch,
    );
    await db.consumptionDao.recordBatchConsumption(
      messId: mess.id,
      consumedAtUtc: DateTime.utc(2026, 12, 12, 8, 0).millisecondsSinceEpoch,
      batchIdempotencyKey: 'csv-tx-1',
      items: [IndividualConsumptionInput(menuItemId: item.id, quantityMilli: 2000)],
    );

    final exporter = ExportService(db);
    final txCsv = await exporter.exportTransactionsCsv(messId: mess.id);
    expect(txCsv, contains('"Paratha, Aloo"'));
    expect(txCsv, contains('3000'));

    final menuCsv = await exporter.exportMenuCsv(mess.id);
    expect(menuCsv, contains('Breakfast'));

    final priceCsv = await exporter.exportPriceHistoryCsv(mess.id);
    expect(priceCsv, contains('1500'));

    final pdfBytes = await exporter.exportMonthlyPdfReport(
      messId: mess.id,
      year: 2026,
      month: 12,
      timezone: 'Asia/Kolkata',
      currencyCode: 'INR',
    );
    expect(pdfBytes.length, greaterThan(500));
    expect(String.fromCharCodes(pdfBytes.take(5)), '%PDF-');
  });
}
