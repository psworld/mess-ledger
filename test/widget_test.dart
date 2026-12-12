import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/app/app.dart';
import 'package:mess_ledger/core/database/app_database.dart';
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
        await tester.pump(const Duration(milliseconds: 350));
        return;
      }
    }
  }

  testWidgets('Renders welcome empty state when no messes exist', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await tester.runAsync(() => db.messDao.getAllMesses());

    await tester.pumpWidget(
      MessLedgerApp(
        database: db,
        sharedPreferences: prefs,
        enableAppLockGate: false,
      ),
    );
    await pumpUntilFound(tester, find.text('Welcome to Mess Ledger'));
    expect(find.text('Welcome to Mess Ledger'), findsOneWidget);
    expect(find.text('Create Mess'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(() => db.close());
  });

  testWidgets('Full UI smoke flow: browse menu, record consumption, inspect history & analytics',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    await tester.runAsync(() async {
      final mess = await db.messDao.createMess(name: 'Bhabha Hostel Mess');
      final cat = await db.menuDao.createCategory(messId: mess.id, name: 'Breakfast');
      await db.menuDao.createMenuItem(
        messId: mess.id,
        categoryId: cat.id,
        itemName: 'Paratha',
        defaultUnit: 'piece',
        initialPriceInPaise: 1500,
      );
      await db.menuDao.createMenuItem(
        messId: mess.id,
        categoryId: cat.id,
        itemName: 'Tea',
        defaultUnit: 'cup',
        initialPriceInPaise: 1000,
      );
    });

    await tester.pumpWidget(
      MessLedgerApp(
        database: db,
        sharedPreferences: prefs,
        enableAppLockGate: false,
      ),
    );
    await pumpUntilFound(tester, find.text('Bhabha Hostel Mess'));
    expect(find.text('Bhabha Hostel Mess'), findsWidgets);

    // Navigate to Menu tab.
    await tester.tap(find.text('Menu').last);
    await pumpUntilFound(tester, find.text('Paratha'));
    expect(find.text('Paratha'), findsOneWidget);
    expect(find.text('₹15'), findsOneWidget);

    // Tapping item opens details sheet without automatically recording consumption.
    await tester.tap(find.text('Paratha'));
    await pumpUntilFound(tester, find.text('Add to Consumption'));
    expect(find.text('Price History'), findsOneWidget);
    expect(find.text('Add to Consumption'), findsOneWidget);

    // Explicitly tap Add to Consumption -> navigates to Add Consumption screen with Paratha selected.
    await tester.ensureVisible(find.text('Add to Consumption'));
    await tester.tap(find.text('Add to Consumption'));
    await pumpUntilFound(tester, find.text('SAVE CONSUMPTION'));
    expect(find.text('Add Consumption'), findsOneWidget);
    expect(find.text('SAVE CONSUMPTION'), findsOneWidget);

    // Save consumption via confirmation sheet.
    await tester.tap(find.text('SAVE CONSUMPTION'));
    await pumpUntilFound(tester, find.text('Confirm Consumption'));
    expect(find.text('Confirm Consumption'), findsOneWidget);
    await tester.tap(find.text('Save Consumption'));
    await pumpUntilFound(tester, find.text('Saved 1 entry (₹15) to ledger.'));
    expect(find.text('Saved 1 entry (₹15) to ledger.'), findsOneWidget);

    // Navigate to History tab and verify entry appears.
    await tester.tap(find.text('History').last);
    await pumpUntilFound(tester, find.textContaining('Paratha × 1'));
    expect(find.textContaining('Paratha × 1'), findsOneWidget);

    // Navigate to Analytics tab and verify summary renders.
    await tester.tap(find.text('Analytics').last);
    await pumpUntilFound(tester, find.text('Total Expenditure'));
    expect(find.text('Total Expenditure'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(() => db.close());
  });
}
