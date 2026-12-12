import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/app/app.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/security/signing_service.dart';
import 'package:mess_ledger/core/sharing/menu_sharing_service.dart';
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
    int maxPumps = 50,
  }) async {
    for (var i = 0; i < maxPumps; i++) {
      await tester.pump(const Duration(milliseconds: 30));
      if (finder.evaluate().isNotEmpty) {
        await tester.pump(const Duration(milliseconds: 200));
        return;
      }
    }
  }

  Future<void> pumpUntilGone(
    WidgetTester tester,
    Finder finder, {
    int maxPumps = 50,
  }) async {
    for (var i = 0; i < maxPumps; i++) {
      await tester.pump(const Duration(milliseconds: 30));
      if (finder.evaluate().isEmpty) {
        await tester.pump(const Duration(milliseconds: 100));
        return;
      }
    }
  }

  testWidgets(
      'Mess create/edit/archive/restore, Package create/record, and Entry Correction update views immediately',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    await tester.runAsync(() async {
      final mess = await db.messDao.createMess(name: 'Campus Mess');
      final cat = await db.menuDao.createCategory(messId: mess.id, name: 'Meals');
      await db.menuDao.createMenuItem(
        messId: mess.id,
        categoryId: cat.id,
        itemName: 'Dal',
        defaultUnit: 'bowl',
        initialPriceInPaise: 2000,
      );
      await db.menuDao.createMenuItem(
        messId: mess.id,
        categoryId: cat.id,
        itemName: 'Rice',
        defaultUnit: 'plate',
        initialPriceInPaise: 2500,
      );
    });

    await tester.pumpWidget(
      MessLedgerApp(
        database: db,
        sharedPreferences: prefs,
        enableAppLockGate: false,
      ),
    );
    await pumpUntilFound(tester, find.text('Campus Mess'));

    // 1. Open Manage Messes -> create a second mess -> edit -> archive -> restore.
    await tester.tap(find.byType(PopupMenuButton<String>));
    await pumpUntilFound(tester, find.text('Manage Messes'));
    await tester.tap(find.text('Manage Messes'));
    await pumpUntilFound(tester, find.text('New Mess'));

    await tester.tap(find.text('New Mess').last);
    await pumpUntilFound(tester, find.text('Mess Name *'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mess Name *'),
      'Hostel North Mess',
    );
    await tester.tap(find.text('Save'));
    await pumpUntilFound(tester, find.text('Created mess "Hostel North Mess".'));
    await pumpUntilGone(tester, find.text('Mess Name *'));
    expect(find.text('Hostel North Mess'), findsWidgets);

    await tester.ensureVisible(find.text('Edit').last);
    await tester.tap(find.text('Edit').last);
    await pumpUntilFound(tester, find.text('Edit Mess'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mess Name *'),
      'Hostel North Dining',
    );
    await tester.tap(find.text('Save'));
    await pumpUntilFound(tester, find.text('Updated mess "Hostel North Dining".'));
    await pumpUntilGone(tester, find.text('Mess Name *'));
    expect(find.text('Hostel North Dining'), findsWidgets);

    await tester.ensureVisible(find.text('Archive').last);
    await tester.tap(find.text('Archive').last);
    await pumpUntilFound(tester, find.text('Archived "Hostel North Dining".'));
    await tester.tap(find.text('Archived (1)'));
    await tester.pumpAndSettle();
    await pumpUntilFound(tester, find.text('Restore'));
    await tester.tap(find.text('Restore'));
    await pumpUntilFound(tester, find.text('Restored "Hostel North Dining".'));
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Switch back to Campus Mess (which has Dal & Rice).
    await tester.tap(find.text('Campus Mess').first);
    await pumpUntilFound(tester, find.text('Today'));

    // 2. Menu -> Meal Packages tab -> Create Meal Package -> Add to Consumption -> Save!
    await tester.tap(find.text('Menu').last);
    await pumpUntilFound(tester, find.text('Meal Packages'));
    await tester.tap(find.text('Meal Packages'));
    await pumpUntilFound(tester, find.text('Create Meal Package'));
    await tester.tap(find.text('Create Meal Package'));
    await pumpUntilFound(tester, find.text('Package Name *'));

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Package Name *'),
      'Simple Combo',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Package Price (INR) *'),
      '40',
    );
    await tester.tap(find.text('Dal'));
    await tester.pump();
    await tester.tap(find.text('Rice'));
    await tester.pump();
    await tester.tap(find.text('Save Package'));
    await pumpUntilFound(tester, find.text('Meal package created.'));
    await pumpUntilGone(tester, find.text('Package Name *'));
    expect(find.text('Simple Combo'), findsOneWidget);

    await tester.tap(find.text('Add to Consumption'));
    await pumpUntilFound(tester, find.text('SAVE CONSUMPTION'));
    await tester.tap(find.text('SAVE CONSUMPTION'));
    await pumpUntilFound(tester, find.text('Confirm Consumption'));
    await tester.tap(find.text('Save Consumption'));
    await pumpUntilFound(tester, find.text('Saved 1 entry (₹40) to ledger.'));

    // 3. History -> inspect Simple Combo -> Correct Entry quantity from 1 -> 2 (₹80).
    await tester.tap(find.text('History').last);
    await pumpUntilFound(tester, find.textContaining('Simple Combo × 1'));
    await tester.tap(find.textContaining('Simple Combo × 1'));
    await pumpUntilFound(tester, find.text('Included Package Items (Snapshot)'));
    await tester.scrollUntilVisible(
      find.text('Correct Entry'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Correct Entry'));
    await pumpUntilFound(tester, find.text('Correct Transaction'));

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Quantity (package) *'),
      '2',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Correction Reason *'),
      'Had two combos',
    );
    await tester.ensureVisible(find.text('Save Correction'));
    await tester.tap(find.text('Save Correction'));
    await pumpUntilFound(tester, find.text('Correction saved to ledger.'));
    await pumpUntilFound(tester, find.textContaining('Simple Combo × 2'));
    expect(find.textContaining('Simple Combo × 2'), findsOneWidget);

    // Dashboard must reflect ₹80 immediately without manual pull-to-refresh.
    await tester.tap(find.text('Dashboard').last);
    await pumpUntilFound(tester, find.text('₹80'));
    expect(find.text('₹80'), findsWidgets);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 150));
    await tester.runAsync(() => db.close());
  });

  testWidgets(
      'Reconciliation bill/payment, Budgets create/delete, and Sharing paste-preview import workflows work via UI',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    // Generate a valid shared JSON payload from a separate in-memory DB.
    late String sharedJsonPayload;
    final donorDb = AppDatabase.forTesting(NativeDatabase.memory());
    await tester.runAsync(() async {
      final m = await donorDb.messDao.createMess(
        name: 'Hostel C Mess',
        creatorLabel: 'Mess Rep',
      );
      final c = await donorDb.menuDao.createCategory(messId: m.id, name: 'Snacks');
      await donorDb.menuDao.createMenuItem(
        messId: m.id,
        categoryId: c.id,
        itemName: 'Tea',
        defaultUnit: 'cup',
        initialPriceInPaise: 1000,
      );
      final sharingSvc = MenuSharingService(
        donorDb,
        SigningService(prefs),
      );
      sharedJsonPayload = await sharingSvc.exportJsonBundleString(
        m.id,
        signWithCreatorKey: false,
      );
      await donorDb.close();
    });

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await tester.runAsync(() async {
      await db.messDao.createMess(name: 'My Mess');
    });

    await tester.pumpWidget(
      MessLedgerApp(
        database: db,
        sharedPreferences: prefs,
        enableAppLockGate: false,
      ),
    );
    await pumpUntilFound(tester, find.text('My Mess'));

    // 1. Bill Reconciliation -> Add Mess Bill -> Record Payment -> Verify UI updates + SnackBars.
    await tester.tap(find.byTooltip('Bill Reconciliation'));
    await pumpUntilFound(tester, find.text('Add Mess Bill'));
    await tester.tap(find.text('Add Mess Bill').first);
    await pumpUntilFound(tester, find.text('Save Bill'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mess-Demanded Bill Amount (INR) *'),
      '1500',
    );
    await tester.tap(find.text('Save Bill'));
    await pumpUntilFound(tester, find.text('Mess bill saved and reconciled.'));
    expect(find.text('Amount above recorded consumption'), findsOneWidget);

    await tester.tap(find.text('Record Payment'));
    await pumpUntilFound(tester, find.text('Save Payment'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Amount Paid (INR) *'),
      '500',
    );
    await tester.tap(find.text('Save Payment'));
    await pumpUntilFound(tester, find.text('Payment recorded.'));
    expect(find.text('₹1,000'), findsOneWidget);

    await tester.pageBack();
    await pumpUntilFound(tester, find.text('Mess Ledger'));

    // 2. Budgets -> Create Budget -> Verify saved & Delete -> Verify removed.
    await tester.tap(find.byType(PopupMenuButton<String>));
    await pumpUntilFound(tester, find.text('Budgets'));
    await tester.tap(find.text('Budgets'));
    await pumpUntilFound(tester, find.text('Add Budget'));
    await tester.tap(find.text('Add Budget'));
    await pumpUntilFound(tester, find.text('Monthly Limit *'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Monthly Limit *'),
      '4000',
    );
    await tester.tap(find.text('Save'));
    await pumpUntilFound(tester, find.text('Budget saved.'));
    expect(find.text('₹4,000'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await pumpUntilFound(tester, find.text('Budget removed.'));
    expect(find.text('No Budgets Configured'), findsOneWidget);

    await tester.pageBack();
    await pumpUntilFound(tester, find.text('Mess Ledger'));

    // 3. Offline Sharing -> Paste Payload -> Preview -> Import Menu -> Verify imported menu opens!
    await tester.tap(find.byTooltip('Share / Import Menu'));
    await pumpUntilFound(tester, find.text('Paste Payload'));
    await tester.tap(find.text('Paste Payload'));
    await pumpUntilFound(tester, find.text('Paste Menu JSON / QR Payload'));
    await tester.enterText(find.byType(TextField).last, sharedJsonPayload);
    await tester.tap(find.text('Preview'));
    await pumpUntilFound(tester, find.text('Import Shared Menu'));
    expect(find.text('Hostel C Mess'), findsOneWidget);
    expect(find.text('Import Menu'), findsOneWidget);

    await tester.tap(find.text('Import Menu'));
    await pumpUntilFound(tester, find.text('Imported "Hostel C Mess" (Revision 1).'));
    expect(find.text('Tea'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 150));
    await tester.runAsync(() => db.close());
  });

  testWidgets(
      'History grouping by Week, Month, and Mess displays full date on entries while Date grouping shows time only',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    final consumedUtc = DateTime.now().toUtc().millisecondsSinceEpoch;
    final expectedDate = TimezoneHelper.formatDate(
      consumedUtc,
      'Asia/Kolkata',
      pattern: 'dd MMM yyyy',
    );
    final expectedDateTime = TimezoneHelper.formatDateTime(
      consumedUtc,
      'Asia/Kolkata',
      datePattern: 'dd MMM yyyy',
      use24Hour: false,
    );

    await tester.runAsync(() async {
      final mess = await db.messDao.createMess(name: 'Pyar Chand Mess');
      final cat = await db.menuDao.createCategory(messId: mess.id, name: 'Breakfast');
      final tea = await db.menuDao.createMenuItem(
        messId: mess.id,
        categoryId: cat.id,
        itemName: 'Tea',
        defaultUnit: 'cup',
        initialPriceInPaise: 1000,
      );
      await db.consumptionDao.recordBatchConsumption(
        messId: mess.id,
        consumedAtUtc: consumedUtc,
        batchIdempotencyKey: 'hist-group-test-1',
        items: [IndividualConsumptionInput(menuItemId: tea.id, quantityMilli: 1000)],
      );
    });

    await tester.pumpWidget(
      MessLedgerApp(
        database: db,
        sharedPreferences: prefs,
        enableAppLockGate: false,
      ),
    );
    await pumpUntilFound(tester, find.text('Pyar Chand Mess'));

    await tester.tap(find.text('History').last);
    await pumpUntilFound(tester, find.textContaining('Tea × 1'));

    // Default grouping is By Date -> entry subtitle shows time only, not full date+time.
    expect(find.textContaining(expectedDateTime), findsNothing);

    // Switch to By Week -> entry subtitle shows full date + time.
    await tester.tap(find.text('By Date'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('By Week').last);
    await tester.pumpAndSettle();
    expect(find.textContaining(expectedDateTime), findsOneWidget);
    expect(find.textContaining(expectedDate), findsWidgets);

    // Switch to By Month -> entry subtitle still shows full date + time.
    await tester.tap(find.text('By Week'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('By Month').last);
    await tester.pumpAndSettle();
    expect(find.textContaining(expectedDateTime), findsOneWidget);

    // Switch to By Mess -> entry subtitle still shows full date + time.
    await tester.tap(find.text('By Month'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('By Mess').last);
    await tester.pumpAndSettle();
    expect(find.textContaining(expectedDateTime), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 150));
    await tester.runAsync(() => db.close());
  });
}
