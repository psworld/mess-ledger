import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mess_ledger/core/backup/backup_service.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/security/signing_service.dart';
import 'package:mess_ledger/core/sharing/menu_sharing_service.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/features/analytics/domain/analytics_service.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    TimezoneHelper.ensureInitialized();
  });

  testWidgets('Full 16-step offline lifecycle: create, share, import, consume, revise, report, backup & restore',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefsCreator = await SharedPreferences.getInstance();
    final creatorDb = AppDatabase.forTesting(NativeDatabase.memory());
    final recipientDb = AppDatabase.forTesting(NativeDatabase.memory());
    final restoredDb = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async {
      await creatorDb.close();
      await recipientDb.close();
      await restoredDb.close();
    });

    final t0 = DateTime.utc(2026, 12, 1).millisecondsSinceEpoch;
    final tConsume = DateTime.utc(2026, 12, 5, 7, 0).millisecondsSinceEpoch;
    final tRev2 = DateTime.utc(2026, 12, 10).millisecondsSinceEpoch;

    // 1-4. Create mess, menu, prices, and meal package on creator device.
    final mess = await creatorDb.messDao.createMess(name: 'Bhabha Hostel Mess');
    final lunch = await creatorDb.menuDao.createCategory(messId: mess.id, name: 'Lunch');
    final dal = await creatorDb.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: lunch.id,
      itemName: 'Dal',
      defaultUnit: 'bowl',
      initialPriceInPaise: 2000,
      effectiveFromUtc: t0,
    );
    final rice = await creatorDb.menuDao.createMenuItem(
      messId: mess.id,
      categoryId: lunch.id,
      itemName: 'Rice',
      defaultUnit: 'plate',
      initialPriceInPaise: 2500,
      effectiveFromUtc: t0,
    );
    final pkg = await creatorDb.mealPackageDao.createPackage(
      messId: mess.id,
      packageName: 'Standard Lunch',
      priceInPaise: 5000,
      effectiveFromUtc: t0,
      components: [
        PackageComponentInput(
          menuItemId: rice.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'plate',
        ),
        PackageComponentInput(
          menuItemId: dal.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'bowl',
        ),
      ],
    );

    // 5-7. Export shared menu & import into clean recipient installation.
    final creatorSharing = MenuSharingService(creatorDb, SigningService(prefsCreator));
    final recipientSharing = MenuSharingService(recipientDb, SigningService(prefsCreator));
    final rev1Bytes = await creatorSharing.exportMessMenuBytes(mess.id);
    final parsed1 = await recipientSharing.parseUntrustedInputBytes(rev1Bytes);
    final importedMess = await recipientSharing.commitImport(parsed1);

    // 8. Record consumption in recipient (1x Dal ₹20 + 1x Standard Lunch ₹50 = ₹70).
    await recipientDb.consumptionDao.recordBatchConsumption(
      messId: importedMess.id,
      consumedAtUtc: tConsume,
      batchIdempotencyKey: 'it-step-8',
      items: [IndividualConsumptionInput(menuItemId: dal.id, quantityMilli: 1000)],
      packages: [PackageConsumptionInput(packageId: pkg.id, quantityMilli: 1000)],
    );

    // 9-12. Update original menu price (Dal ₹20 -> ₹25), export rev 2, import into recipient,
    // verify historical Dec 5 consumption stays ₹70!
    await creatorDb.menuDao.updateItemPrice(
      menuItemId: dal.id,
      newPriceInPaise: 2500,
      effectiveFromUtc: tRev2,
    );
    final rev2Bytes = await creatorSharing.exportMessMenuBytes(mess.id);
    final parsed2 = await recipientSharing.parseUntrustedInputBytes(rev2Bytes);
    await recipientSharing.commitImport(parsed2);

    // 13. Generate monthly report on recipient DB.
    final report = await AnalyticsService(recipientDb).generateReport(
      messId: importedMess.id,
      startUtcMs: TimezoneHelper.startOfMonthUtcMs(2026, 12, 'Asia/Kolkata'),
      endUtcMs: TimezoneHelper.endOfMonthUtcMs(2026, 12, 'Asia/Kolkata'),
      prevStartUtcMs: TimezoneHelper.startOfMonthUtcMs(2026, 11, 'Asia/Kolkata'),
      prevEndUtcMs: TimezoneHelper.endOfMonthUtcMs(2026, 11, 'Asia/Kolkata'),
      timezone: 'Asia/Kolkata',
      referenceYear: 2026,
      referenceMonth: 12,
    );
    expect(report.totalPaise, 7000);

    // 14-16. Export complete backup from recipient and restore into fresh DB, verifying totals.
    final recipientPrefs = PreferencesService(prefsCreator);
    final backupSvc = BackupService(recipientDb, recipientPrefs);
    final backupBytes = await backupSvc.exportCompleteBackupBytes(password: 'verify123');

    final restoreSvc = BackupService(restoredDb, recipientPrefs);
    final inspected = await restoreSvc.inspectBackupBytes(backupBytes);
    await restoreSvc.restoreBackup(
      inspected,
      password: 'verify123',
      createSafetyBackupFile: false,
    );

    final restoredSummary = await restoredDb.consumptionDao.getActiveSummary(
      messId: importedMess.id,
      startUtcMs: TimezoneHelper.startOfMonthUtcMs(2026, 12, 'Asia/Kolkata'),
      endUtcMs: TimezoneHelper.endOfMonthUtcMs(2026, 12, 'Asia/Kolkata'),
    );
    expect(restoredSummary.totalPaise, 7000);
    expect(restoredSummary.entryCount, 2);
  });
}
