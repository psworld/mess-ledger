// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mess_dao.dart';

// ignore_for_file: type=lint
mixin _$MessDaoMixin on DatabaseAccessor<AppDatabase> {
  $MessesTable get messes => attachedDatabase.messes;
  $MenuCategoriesTable get menuCategories => attachedDatabase.menuCategories;
  $MenuItemsTable get menuItems => attachedDatabase.menuItems;
  $MealPackagesTable get mealPackages => attachedDatabase.mealPackages;
  $MealSessionsTable get mealSessions => attachedDatabase.mealSessions;
  $ConsumptionTransactionsTable get consumptionTransactions =>
      attachedDatabase.consumptionTransactions;
  $BillReconciliationsTable get billReconciliations =>
      attachedDatabase.billReconciliations;
  MessDaoManager get managers => MessDaoManager(this);
}

class MessDaoManager {
  final _$MessDaoMixin _db;
  MessDaoManager(this._db);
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
  $$MealSessionsTableTableManager get mealSessions =>
      $$MealSessionsTableTableManager(_db.attachedDatabase, _db.mealSessions);
  $$ConsumptionTransactionsTableTableManager get consumptionTransactions =>
      $$ConsumptionTransactionsTableTableManager(
        _db.attachedDatabase,
        _db.consumptionTransactions,
      );
  $$BillReconciliationsTableTableManager get billReconciliations =>
      $$BillReconciliationsTableTableManager(
        _db.attachedDatabase,
        _db.billReconciliations,
      );
}
