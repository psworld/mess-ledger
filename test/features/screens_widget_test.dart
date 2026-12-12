import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/app/app.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    TimezoneHelper.ensureInitialized();
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  Future<void> pumpUntilFound(
    WidgetTester tester,
    Finder finder, {
    int maxPumps = 40,
  }) async {
    for (var i = 0; i < maxPumps; i++) {
      await tester.pump(const Duration(milliseconds: 30));
      if (finder.evaluate().isNotEmpty) {
        await tester.pump(const Duration(milliseconds: 300));
        return;
      }
    }
  }

  testWidgets('Secondary screens (Reconciliation, Sharing, Backup, Settings, Messes) render and function',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    await tester.runAsync(() async {
      final m1 = await db.messDao.createMess(name: 'Main Mess');
      final m2 = await db.messDao.createMess(name: 'Bhabha Mess');
      final cat1 = await db.menuDao.createCategory(messId: m1.id, name: 'Lunch');
      final rice = await db.menuDao.createMenuItem(
        messId: m1.id,
        categoryId: cat1.id,
        itemName: 'Rice',
        defaultUnit: 'plate',
        initialPriceInPaise: 2500,
      );
      await db.consumptionDao.recordBatchConsumption(
        messId: m1.id,
        consumedAtUtc: DateTime.now().toUtc().millisecondsSinceEpoch,
        batchIdempotencyKey: 'ui-sec-1',
        items: [IndividualConsumptionInput(menuItemId: rice.id, quantityMilli: 2000)],
      );
      final now = DateTime.now();
      final start = TimezoneHelper.startOfMonthUtcMs(now.year, now.month, 'Asia/Kolkata');
      final end = TimezoneHelper.endOfMonthUtcMs(now.year, now.month, 'Asia/Kolkata');
      await db.reconciliationDao.createReconciliation(
        messId: m1.id,
        billingPeriodStartUtc: start,
        billingPeriodEndUtc: end,
        reportedAmountPaise: 6000,
        billDateUtc: end,
      );
      expect(m2.name, 'Bhabha Mess');
    });

    await tester.pumpWidget(
      MessLedgerApp(
        database: db,
        sharedPreferences: prefs,
        enableAppLockGate: false,
      ),
    );
    await pumpUntilFound(tester, find.text('Combined Expenditure (This Month)'));
    expect(find.text('Combined Expenditure (This Month)'), findsOneWidget);

    // Select Main Mess via Mess Switcher, then verify Bill Reconciliation screen.
    await tester.tap(find.text('Main Mess').first);
    await pumpUntilFound(tester, find.text('Today'));

    // Open Offline Sharing screen from AppBar action.
    await tester.tap(find.byTooltip('Share / Import Menu'));
    await pumpUntilFound(tester, find.text('Offline Menu Sharing'));
    expect(find.text('Server-Free Manual Menu Sharing'), findsOneWidget);
    await tester.pageBack();
    await pumpUntilFound(tester, find.text('Mess Ledger'));

    // Open Bill Reconciliation screen from AppBar action.
    await tester.tap(find.byTooltip('Bill Reconciliation'));
    await pumpUntilFound(tester, find.text('Amount above recorded consumption'));
    expect(find.text('Amount above recorded consumption'), findsOneWidget);
    await tester.pageBack();
    await pumpUntilFound(tester, find.text('Mess Ledger'));

    // Open Overflow -> Backup & Exports.
    await tester.tap(find.byType(PopupMenuButton<String>));
    await pumpUntilFound(tester, find.text('Backup & Exports'));
    await tester.tap(find.text('Backup & Exports'));
    await pumpUntilFound(tester, find.text('Local Backup & Exports'));
    expect(find.text('Save Complete Backup (.messledger)'), findsOneWidget);
    await tester.pageBack();
    await pumpUntilFound(tester, find.text('Mess Ledger'));

    // Open Overflow -> Settings.
    await tester.tap(find.byType(PopupMenuButton<String>));
    await pumpUntilFound(tester, find.text('Settings'));
    await tester.tap(find.text('Settings'));
    await pumpUntilFound(tester, find.text('Appearance & Formats'));
    await tester.scrollUntilVisible(
      find.text('100% Offline Guarantee'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('100% Offline Guarantee'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(() => db.close());
  });
}
