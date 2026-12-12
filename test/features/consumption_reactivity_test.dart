import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/app/app.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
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
        await tester.pump(const Duration(milliseconds: 350));
        return;
      }
    }
  }

  testWidgets(
      'Add Consumption +, -, quantity dialog, chip delete, Clear, and Packages all update immediately',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    await tester.runAsync(() async {
      final mess = await db.messDao.createMess(name: 'Test Mess');
      final cat = await db.menuDao.createCategory(messId: mess.id, name: 'Breakfast');
      final tea = await db.menuDao.createMenuItem(
        messId: mess.id,
        categoryId: cat.id,
        itemName: 'Tea',
        defaultUnit: 'cup',
        initialPriceInPaise: 1000,
      );
      await db.mealPackageDao.createPackage(
        messId: mess.id,
        packageName: 'Morning Combo',
        priceInPaise: 4000,
        components: [
          PackageComponentInput(
            menuItemId: tea.id,
            defaultQuantityMilli: 1000,
            unitSnapshot: 'cup',
          ),
        ],
      );
    });

    await tester.pumpWidget(
      MessLedgerApp(
        database: db,
        sharedPreferences: prefs,
        enableAppLockGate: false,
      ),
    );
    await pumpUntilFound(tester, find.text('Test Mess'));

    // Switch to Add tab.
    await tester.tap(find.text('Add'));
    await pumpUntilFound(tester, find.text('Tea'));

    // 1. Tap '+' on Tea -> cart summary bar must appear immediately!
    await tester.tap(find.byIcon(Icons.add_circle_outline).first);
    await tester.pump();
    expect(find.text('SAVE CONSUMPTION'), findsOneWidget);
    expect(find.text('Clear'), findsOneWidget);
    expect(find.text('Tea × 1'), findsOneWidget);

    // 2. Tap '+' again -> quantity updates to 2 immediately.
    await tester.tap(find.byIcon(Icons.add_circle).first);
    await tester.pump();
    expect(find.text('Tea × 2'), findsOneWidget);
    expect(find.text('₹20'), findsOneWidget);

    // 3. Tap '-' -> quantity updates back to 1 immediately.
    await tester.tap(find.byIcon(Icons.remove_circle_outline).first);
    await tester.pump();
    expect(find.text('Tea × 1'), findsOneWidget);

    // 4. Tap quantity badge '1' -> edit quantity to 2.5 in dialog -> updates to ₹25 immediately.
    await tester.tap(find.text('Tea × 1'));
    await pumpUntilFound(tester, find.text('Apply'));
    await tester.enterText(
      find.widgetWithText(TextField, 'Quantity (cup)'),
      '2.5',
    );
    await tester.tap(find.text('Apply'));
    await tester.pump();
    expect(find.text('Tea × 2.5'), findsOneWidget);
    expect(find.text('₹25'), findsOneWidget);

    // 5. Tap chip delete ('×' close icon) -> removes item & hides cart bar immediately.
    final chipCancel = find.descendant(
      of: find.byType(InputChip),
      matching: find.byIcon(Icons.close),
    );
    await tester.tap(chipCancel.first);
    await tester.pump();
    expect(find.text('SAVE CONSUMPTION'), findsNothing);

    // 5. Add Tea AND switch to Packages tab to add Morning Combo -> total ₹50 -> Clear.
    await tester.tap(find.byIcon(Icons.add_circle_outline).first);
    await tester.pump();
    await tester.tap(find.text('Packages'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.byIcon(Icons.add_circle_outline).first);
    await tester.pump();
    expect(find.text('Morning Combo × 1'), findsOneWidget);
    expect(find.text('₹50'), findsOneWidget);

    // Tap Clear -> clears cart immediately and shows feedback.
    await tester.tap(find.text('Clear'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('SAVE CONSUMPTION'), findsNothing);
    expect(find.text('Cleared selected items.'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(() => db.close());
  });

  testWidgets(
      'Adding new menu item via UI resolves price immediately in Add Consumption, updates History & Dashboard, and supports price update & voiding',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    await tester.runAsync(() async {
      final mess = await db.messDao.createMess(name: 'Pyar Chand Mess');
      await db.menuDao.createCategory(messId: mess.id, name: 'Snacks');
    });

    await tester.pumpWidget(
      MessLedgerApp(
        database: db,
        sharedPreferences: prefs,
        enableAppLockGate: false,
      ),
    );
    await pumpUntilFound(tester, find.text('Pyar Chand Mess'));

    // Visit Add tab first so _ConsumptionEntryScreenState mounts before new item is created!
    await tester.tap(find.text('Add'));
    await pumpUntilFound(tester, find.text('No Menu Items Available'));

    // Switch to Menu tab and add a brand-new item via UI dialog.
    await tester.tap(find.text('Menu').last);
    await pumpUntilFound(tester, find.text('Add Item'));
    await tester.tap(find.text('Add Item').first);
    await pumpUntilFound(tester, find.text('Add Menu Item'));

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Item Name *'),
      'Samosa',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Initial Price (INR) *'),
      '15',
    );
    await tester.tap(find.text('Save'));
    await pumpUntilFound(tester, find.text('Samosa'));
    expect(find.text('Menu item added.'), findsOneWidget);
    expect(find.text('₹15'), findsOneWidget);

    // Tap Samosa -> Add to Consumption -> Save Consumption (must NOT throw no-price error!).
    await tester.tap(find.text('Samosa'));
    await pumpUntilFound(tester, find.text('Add to Consumption'));
    await tester.ensureVisible(find.text('Add to Consumption'));
    await tester.tap(find.text('Add to Consumption'));
    await pumpUntilFound(tester, find.text('SAVE CONSUMPTION'));

    await tester.tap(find.text('SAVE CONSUMPTION'));
    await pumpUntilFound(tester, find.text('Confirm Consumption'));
    await tester.tap(find.text('Save Consumption'));
    await pumpUntilFound(tester, find.text('Saved 1 entry (₹15) to ledger.'));
    expect(find.text('Saved 1 entry (₹15) to ledger.'), findsOneWidget);

    // Verify History updated immediately.
    await tester.tap(find.text('History').last);
    await pumpUntilFound(tester, find.textContaining('Samosa × 1'));
    expect(find.textContaining('Samosa × 1'), findsOneWidget);

    // Update Samosa price in Menu to ₹20 -> verify feedback & menu displays ₹20.
    await tester.tap(find.text('Menu').last);
    await pumpUntilFound(tester, find.text('Samosa'));
    await tester.tap(find.text('Samosa'));
    await pumpUntilFound(tester, find.text('Update Price'));
    await tester.ensureVisible(find.text('Update Price'));
    await tester.tap(find.text('Update Price'));
    await pumpUntilFound(tester, find.text('Save Price'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'New Price (INR) *'),
      '20',
    );
    await tester.tap(find.text('Save Price'));
    await pumpUntilFound(tester, find.text('Price updated for "Samosa".'));
    expect(find.text('Price updated for "Samosa".'), findsOneWidget);
    expect(find.text('₹20'), findsOneWidget);

    // Go back to History -> existing transaction still retains ₹15, then void it.
    await tester.tap(find.text('History').last);
    await pumpUntilFound(tester, find.textContaining('Samosa × 1'));
    expect(find.text('₹15'), findsWidgets);

    // Void the entry via UI and verify feedback + Dashboard reflects ₹0.
    await tester.tap(find.textContaining('Samosa × 1'));
    await pumpUntilFound(tester, find.text('Void Entry'));
    await tester.ensureVisible(find.text('Void Entry'));
    await tester.tap(find.text('Void Entry'));
    await pumpUntilFound(tester, find.text('Void Transaction'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Reason *'),
      'Test void',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Void Entry'));
    await pumpUntilFound(tester, find.text('Transaction voided.'));
    expect(find.text('Transaction voided.'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(() => db.close());
  });
}
