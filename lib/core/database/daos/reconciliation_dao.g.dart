// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reconciliation_dao.dart';

// ignore_for_file: type=lint
mixin _$ReconciliationDaoMixin on DatabaseAccessor<AppDatabase> {
  $MessesTable get messes => attachedDatabase.messes;
  $BillReconciliationsTable get billReconciliations =>
      attachedDatabase.billReconciliations;
  $BillPaymentsTable get billPayments => attachedDatabase.billPayments;
  $MenuCategoriesTable get menuCategories => attachedDatabase.menuCategories;
  $MenuItemsTable get menuItems => attachedDatabase.menuItems;
  $MealPackagesTable get mealPackages => attachedDatabase.mealPackages;
  $MealSessionsTable get mealSessions => attachedDatabase.mealSessions;
  $ConsumptionTransactionsTable get consumptionTransactions =>
      attachedDatabase.consumptionTransactions;
  ReconciliationDaoManager get managers => ReconciliationDaoManager(this);
}

class ReconciliationDaoManager {
  final _$ReconciliationDaoMixin _db;
  ReconciliationDaoManager(this._db);
  $$MessesTableTableManager get messes =>
      $$MessesTableTableManager(_db.attachedDatabase, _db.messes);
  $$BillReconciliationsTableTableManager get billReconciliations =>
      $$BillReconciliationsTableTableManager(
        _db.attachedDatabase,
        _db.billReconciliations,
      );
  $$BillPaymentsTableTableManager get billPayments =>
      $$BillPaymentsTableTableManager(_db.attachedDatabase, _db.billPayments);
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
}
