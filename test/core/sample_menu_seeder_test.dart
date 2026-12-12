import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/sample_menu_seeder.dart';
import 'package:mess_ledger/core/security/signing_service.dart';
import 'package:mess_ledger/core/sharing/menu_sharing_service.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    TimezoneHelper.ensureInitialized();
  });

  test('seeds Pyar Chand Mess with all 5 categories, 38 items, 5 meal packages, and Dec 2026 prices',
      () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async => db.close());

    final seeded = await SampleMenuSeeder.seedOnFirstLaunchIfNeeded(
      database: db,
      sharedPreferences: prefs,
    );
    expect(seeded, isNotNull);
    expect(seeded!.name, 'Pyar Chand Mess');
    expect(seeded.currencyCode, 'INR');
    expect(seeded.timezone, 'Asia/Kolkata');

    // Second call is a no-op (only seeds once on first launch).
    final second = await SampleMenuSeeder.seedOnFirstLaunchIfNeeded(
      database: db,
      sharedPreferences: prefs,
    );
    expect(second, isNull);

    final categories = await db.menuDao.getCategories(seeded.id);
    expect(
      categories.map((c) => c.name),
      [
        'Breakfast',
        'Lunch',
        'Dinner',
        'Extra / Special Dishes',
        'Snacks & Beverages',
      ],
    );

    final dec12 = DateTime.utc(2026, 12, 12, 8, 0).millisecondsSinceEpoch;
    final items = await db.menuDao.getMenuWithPrices(seeded.id, atUtcMs: dec12);
    expect(items.length, 38);

    int priceOf(String name) =>
        items.firstWhere((e) => e.item.itemName == name).currentPrice!.priceInPaise;

    expect(priceOf('Stuffed Paratha (Aloo)'), 2000);
    expect(priceOf('Stuffed Paratha (Paneer)'), 3000);
    expect(priceOf('Stuffed Paratha (Mix)'), 2400);
    expect(priceOf('Bread Omelette (1 Egg + 2 Bread Slices)'), 2800);
    expect(priceOf('Bread Omelette (2 Eggs + 4 Bread Slices)'), 3800);
    expect(priceOf('Chole Poori / Bhature (with Raita & Chutney)'), 5500);
    expect(priceOf('Standard Thali'), 5200);
    expect(priceOf('Special Thali'), 8500);
    expect(priceOf('Non-Veg Thali'), 10500);
    expect(priceOf('Mutton Items (200 g)'), 11000);
    expect(priceOf('Tea (150 ml)'), 1000);
    expect(priceOf('Mango Shake (200 ml)'), 3700);
    expect(priceOf('Full Milk Tea (150 ml)'), 2200);

    final packages =
        await db.mealPackageDao.getPackagesWithDetails(seeded.id, atUtcMs: dec12);
    expect(packages.length, 5);
    expect(
      packages.firstWhere((p) => p.package.packageName == 'Special Thali (Dinner)').currentPrice!.priceInPaise,
      8500,
    );

    // Exportable as a valid .messmenu file.
    final sharing = MenuSharingService(db, SigningService(prefs));
    final bytes = await sharing.exportMessMenuBytes(seeded.id);
    final parsed = await sharing.parseUntrustedInputBytes(bytes);
    expect(parsed.bundle.messName, 'Pyar Chand Mess');
    expect(parsed.bundle.items.length, 38);
    expect(parsed.bundle.packages.length, 5);
  });
}
