// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_package_dao.dart';

// ignore_for_file: type=lint
mixin _$MealPackageDaoMixin on DatabaseAccessor<AppDatabase> {
  $MessesTable get messes => attachedDatabase.messes;
  $MenuCategoriesTable get menuCategories => attachedDatabase.menuCategories;
  $MenuItemsTable get menuItems => attachedDatabase.menuItems;
  $MealPackagesTable get mealPackages => attachedDatabase.mealPackages;
  $MealPackageComponentsTable get mealPackageComponents =>
      attachedDatabase.mealPackageComponents;
  $MealPackagePriceHistoryTable get mealPackagePriceHistory =>
      attachedDatabase.mealPackagePriceHistory;
  MealPackageDaoManager get managers => MealPackageDaoManager(this);
}

class MealPackageDaoManager {
  final _$MealPackageDaoMixin _db;
  MealPackageDaoManager(this._db);
  $$MessesTableTableManager get messes =>
      $$MessesTableTableManager(_db.attachedDatabase, _db.messes);
  $$MenuCategoriesTableTableManager get menuCategories =>
      $$MenuCategoriesTableTableManager(
        _db.attachedDatabase,
        _db.menuCategories,
      );
  $$MenuItemsTableTableManager get menuItems =>
      $$MenuItemsTableTableManager(_db.attachedDatabase, _db.menuItems);
  $$MealPackagesTableTableManager get mealPackages =>
      $$MealPackagesTableTableManager(_db.attachedDatabase, _db.mealPackages);
  $$MealPackageComponentsTableTableManager get mealPackageComponents =>
      $$MealPackageComponentsTableTableManager(
        _db.attachedDatabase,
        _db.mealPackageComponents,
      );
  $$MealPackagePriceHistoryTableTableManager get mealPackagePriceHistory =>
      $$MealPackagePriceHistoryTableTableManager(
        _db.attachedDatabase,
        _db.mealPackagePriceHistory,
      );
}
