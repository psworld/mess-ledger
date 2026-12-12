// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sharing_dao.dart';

// ignore_for_file: type=lint
mixin _$SharingDaoMixin on DatabaseAccessor<AppDatabase> {
  $MessesTable get messes => attachedDatabase.messes;
  $MenuCategoriesTable get menuCategories => attachedDatabase.menuCategories;
  $MenuItemsTable get menuItems => attachedDatabase.menuItems;
  $MenuItemPriceHistoryTable get menuItemPriceHistory =>
      attachedDatabase.menuItemPriceHistory;
  $MealPackagesTable get mealPackages => attachedDatabase.mealPackages;
  $MealPackageComponentsTable get mealPackageComponents =>
      attachedDatabase.mealPackageComponents;
  $MealPackagePriceHistoryTable get mealPackagePriceHistory =>
      attachedDatabase.mealPackagePriceHistory;
  $MenuImportRecordsTable get menuImportRecords =>
      attachedDatabase.menuImportRecords;
  SharingDaoManager get managers => SharingDaoManager(this);
}

class SharingDaoManager {
  final _$SharingDaoMixin _db;
  SharingDaoManager(this._db);
  $$MessesTableTableManager get messes =>
      $$MessesTableTableManager(_db.attachedDatabase, _db.messes);
  $$MenuCategoriesTableTableManager get menuCategories =>
      $$MenuCategoriesTableTableManager(
        _db.attachedDatabase,
        _db.menuCategories,
      );
  $$MenuItemsTableTableManager get menuItems =>
      $$MenuItemsTableTableManager(_db.attachedDatabase, _db.menuItems);
  $$MenuItemPriceHistoryTableTableManager get menuItemPriceHistory =>
      $$MenuItemPriceHistoryTableTableManager(
        _db.attachedDatabase,
        _db.menuItemPriceHistory,
      );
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
  $$MenuImportRecordsTableTableManager get menuImportRecords =>
      $$MenuImportRecordsTableTableManager(
        _db.attachedDatabase,
        _db.menuImportRecords,
      );
}
