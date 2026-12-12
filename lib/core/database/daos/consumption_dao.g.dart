// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumption_dao.dart';

// ignore_for_file: type=lint
mixin _$ConsumptionDaoMixin on DatabaseAccessor<AppDatabase> {
  $MessesTable get messes => attachedDatabase.messes;
  $MenuCategoriesTable get menuCategories => attachedDatabase.menuCategories;
  $MenuItemsTable get menuItems => attachedDatabase.menuItems;
  $MealPackagesTable get mealPackages => attachedDatabase.mealPackages;
  $MealPackageComponentsTable get mealPackageComponents =>
      attachedDatabase.mealPackageComponents;
  $MealSessionsTable get mealSessions => attachedDatabase.mealSessions;
  $ConsumptionTransactionsTable get consumptionTransactions =>
      attachedDatabase.consumptionTransactions;
  $PackageConsumptionComponentsTable get packageConsumptionComponents =>
      attachedDatabase.packageConsumptionComponents;
  ConsumptionDaoManager get managers => ConsumptionDaoManager(this);
}

class ConsumptionDaoManager {
  final _$ConsumptionDaoMixin _db;
  ConsumptionDaoManager(this._db);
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
  $$MealSessionsTableTableManager get mealSessions =>
      $$MealSessionsTableTableManager(_db.attachedDatabase, _db.mealSessions);
  $$ConsumptionTransactionsTableTableManager get consumptionTransactions =>
      $$ConsumptionTransactionsTableTableManager(
        _db.attachedDatabase,
        _db.consumptionTransactions,
      );
  $$PackageConsumptionComponentsTableTableManager
  get packageConsumptionComponents =>
      $$PackageConsumptionComponentsTableTableManager(
        _db.attachedDatabase,
        _db.packageConsumptionComponents,
      );
}
