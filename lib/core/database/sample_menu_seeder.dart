import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Seeds the pre-installed "Pyar Chand Mess" sample menu on first app launch.
abstract final class SampleMenuSeeder {
  static const String _seededKey = 'sample_pyar_chand_seeded_v1';

  /// Effective start date: December 1, 2026 (Asia/Kolkata).
  static int get december2026EffectiveUtcMs =>
      TimezoneHelper.startOfMonthUtcMs(2026, 12, TimezoneHelper.defaultTimezone);

  static Future<Mess?> seedOnFirstLaunchIfNeeded({
    required AppDatabase database,
    required SharedPreferences sharedPreferences,
  }) async {
    if (sharedPreferences.getBool(_seededKey) == true) {
      return null;
    }
    final existing = await database.messDao.getAllMesses(includeArchived: true);
    if (existing.isNotEmpty) {
      await sharedPreferences.setBool(_seededKey, true);
      return null;
    }
    final mess = await seedPyarChandMess(database);
    await sharedPreferences.setBool(_seededKey, true);

    final prefs = PreferencesService(sharedPreferences);
    if (prefs.activeMessId == null) {
      await prefs.setActiveMessId(mess.id);
    }
    if (prefs.defaultMessId == null) {
      await prefs.setDefaultMessId(mess.id);
    }
    return mess;
  }

  static Future<Mess> seedPyarChandMess(AppDatabase db) async {
    final effectiveFrom = december2026EffectiveUtcMs;

    final mess = await db.messDao.createMess(
      name: 'Pyar Chand Mess',
      description: 'Pre-installed mess menu (Rate list effective December 2026 onwards)',
      currencyCode: 'INR',
      timezone: TimezoneHelper.defaultTimezone,
      notes: 'Rate list effective: December 2026 onwards (as printed: December, 26 onwards)',
    );

    final breakfast = await db.menuDao.createCategory(
      messId: mess.id,
      name: 'Breakfast',
      displayOrder: 1,
    );
    final lunch = await db.menuDao.createCategory(
      messId: mess.id,
      name: 'Lunch',
      displayOrder: 2,
    );
    final dinner = await db.menuDao.createCategory(
      messId: mess.id,
      name: 'Dinner',
      displayOrder: 3,
    );
    final extras = await db.menuDao.createCategory(
      messId: mess.id,
      name: 'Extra / Special Dishes',
      displayOrder: 4,
    );
    final snacks = await db.menuDao.createCategory(
      messId: mess.id,
      name: 'Snacks & Beverages',
      displayOrder: 5,
    );

    Future<MenuItem> addItem(
      MenuCategory category,
      String name,
      String unit,
      int rupees,
      int order, {
      String description = '',
    }) {
      return db.menuDao.createMenuItem(
        messId: mess.id,
        categoryId: category.id,
        itemName: name,
        defaultUnit: unit,
        initialPriceInPaise: rupees * 100,
        displayOrder: order,
        description: description,
        effectiveFromUtc: effectiveFrom,
      );
    }

    // 1. BREAKFAST
    final parathaAloo = await addItem(breakfast, 'Stuffed Paratha (Aloo)', 'piece', 20, 1);
    await addItem(breakfast, 'Stuffed Paratha (Gobhi)', 'piece', 20, 2);
    await addItem(breakfast, 'Stuffed Paratha (Paneer)', 'piece', 30, 3);
    await addItem(breakfast, 'Stuffed Paratha (Mix)', 'piece', 24, 4);
    await addItem(
      breakfast,
      'Stuffed Paratha Combo (2 pcs + Curd/Butter & Tea)',
      'plate',
      40,
      5,
      description: '2 Stuffed Parathas with Curd/Butter & Tea',
    );
    await addItem(breakfast, 'Bread Omelette (1 Egg + 2 Bread Slices)', 'plate', 28, 6);
    await addItem(breakfast, 'Bread Omelette (2 Eggs + 4 Bread Slices)', 'plate', 38, 7);
    await addItem(
      breakfast,
      'Bread Butter (4 slices with Amul butter)',
      'plate',
      27,
      8,
    );
    await addItem(
      breakfast,
      'Chole Poori / Bhature (with Raita & Chutney)',
      'plate',
      55,
      9,
    );
    await addItem(breakfast, 'Dalia / Poha (200 ml)', 'bowl', 34, 10);
    await addItem(breakfast, 'Omelette / Two Eggs Bhurji / Deep Fry', 'plate', 34, 11);

    // 2. LUNCH
    final lunchFull = await addItem(
      lunch,
      'Dal, Seasonal Veg, Rice, Chapati with Salad',
      'plate',
      52,
      1,
    );
    await addItem(lunch, 'Dal Chawal / Kadhi Chawal / Rajmah Chawal', 'plate', 45, 2);
    await addItem(lunch, 'Vegetable Pulao with Raita', 'plate', 55, 3);

    // 3. DINNER
    final stdThali = await addItem(
      dinner,
      'Standard Thali',
      'plate',
      52,
      1,
      description: 'Dal, Seasonal Vegetable, Rice, Chapati, Salad',
    );
    final splThali = await addItem(
      dinner,
      'Special Thali',
      'plate',
      85,
      2,
      description: 'Dal, Paneer Subzi, Fried Rice, Chapati, Salad, Raita, Sweet Dish',
    );
    final nonVegThali = await addItem(
      dinner,
      'Non-Veg Thali',
      'plate',
      105,
      3,
      description: 'Chicken / Mutton (3 pieces), Rice, Salad, Chapati',
    );

    // 4. EXTRA / SPECIAL DISHES
    final paneerItem = await addItem(extras, 'Paneer Item (~200 g)', 'serving', 55, 1);
    await addItem(extras, 'Mushroom Item (~200 g)', 'serving', 45, 2);
    final chickenItem = await addItem(extras, 'Chicken Items (200 g)', 'serving', 100, 3);
    await addItem(extras, 'Mutton Items (200 g)', 'serving', 110, 4);
    await addItem(extras, 'Bhindi Masala', 'serving', 45, 5);
    await addItem(extras, 'Channa Masala', 'serving', 50, 6);
    await addItem(extras, 'Dal Makhani', 'serving', 50, 7);
    await addItem(extras, 'Vegetable Pulao', 'plate', 55, 8);

    // 5. SNACKS & BEVERAGES
    final tea = await addItem(snacks, 'Tea (150 ml)', 'cup', 10, 1);
    await addItem(snacks, 'Coffee (150 ml)', 'cup', 24, 2);
    await addItem(snacks, 'Milk (200 ml)', 'glass', 27, 3);
    await addItem(snacks, 'Banana Shake (200 ml)', 'glass', 27, 4);
    await addItem(snacks, 'Mango Shake (200 ml)', 'glass', 37, 5);
    await addItem(snacks, 'Samosa / Bread Pakora', 'piece', 15, 6);
    await addItem(snacks, 'Maggi (Plain)', 'plate', 20, 7);
    await addItem(snacks, 'Maggi (Masala Veg)', 'plate', 25, 8);
    await addItem(snacks, 'Vegetable Sandwich (4 slices)', 'plate', 30, 9);
    await addItem(snacks, 'Momos (8 pieces)', 'plate', 45, 10);
    await addItem(snacks, 'Spring Roll (2 rolls)', 'plate', 40, 11);
    await addItem(snacks, 'Burger', 'piece', 27, 12);
    await addItem(snacks, 'Full Milk Tea (150 ml)', 'cup', 22, 13);

    // FIXED-PRICE MEAL PACKAGES
    await db.mealPackageDao.createPackage(
      messId: mess.id,
      packageName: 'Breakfast Paratha Combo',
      description: '2 Stuffed Parathas with Curd/Butter & Tea',
      priceInPaise: 4000,
      effectiveFromUtc: effectiveFrom,
      components: [
        PackageComponentInput(
          menuItemId: parathaAloo.id,
          defaultQuantityMilli: 2000,
          unitSnapshot: 'piece',
        ),
        PackageComponentInput(
          menuItemId: tea.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'cup',
        ),
      ],
    );

    await db.mealPackageDao.createPackage(
      messId: mess.id,
      packageName: 'Lunch Meal (Dal, Veg, Rice, Chapati, Salad)',
      description: 'Dal, Seasonal Vegetable, Rice, Chapati with Salad',
      priceInPaise: 5200,
      effectiveFromUtc: effectiveFrom,
      components: [
        PackageComponentInput(
          menuItemId: lunchFull.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'plate',
        ),
      ],
    );

    await db.mealPackageDao.createPackage(
      messId: mess.id,
      packageName: 'Standard Thali (Dinner)',
      description: 'Dal, Seasonal Vegetable, Rice, Chapati, Salad',
      priceInPaise: 5200,
      effectiveFromUtc: effectiveFrom,
      components: [
        PackageComponentInput(
          menuItemId: stdThali.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'plate',
        ),
      ],
    );

    await db.mealPackageDao.createPackage(
      messId: mess.id,
      packageName: 'Special Thali (Dinner)',
      description: 'Dal, Paneer Subzi, Fried Rice, Chapati, Salad, Raita, Sweet Dish',
      priceInPaise: 8500,
      effectiveFromUtc: effectiveFrom,
      components: [
        PackageComponentInput(
          menuItemId: splThali.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'plate',
        ),
        PackageComponentInput(
          menuItemId: paneerItem.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'serving',
        ),
      ],
    );

    await db.mealPackageDao.createPackage(
      messId: mess.id,
      packageName: 'Non-Veg Thali (Dinner)',
      description: 'Chicken / Mutton (3 pieces), Rice, Salad, Chapati',
      priceInPaise: 10500,
      effectiveFromUtc: effectiveFrom,
      components: [
        PackageComponentInput(
          menuItemId: nonVegThali.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'plate',
        ),
        PackageComponentInput(
          menuItemId: chickenItem.id,
          defaultQuantityMilli: 1000,
          unitSnapshot: 'serving',
        ),
      ],
    );

    return mess;
  }
}
