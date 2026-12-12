// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_dao.dart';

// ignore_for_file: type=lint
mixin _$BudgetDaoMixin on DatabaseAccessor<AppDatabase> {
  $MessesTable get messes => attachedDatabase.messes;
  $MenuCategoriesTable get menuCategories => attachedDatabase.menuCategories;
  $BudgetsTable get budgets => attachedDatabase.budgets;
  $MenuItemsTable get menuItems => attachedDatabase.menuItems;
  $MealPackagesTable get mealPackages => attachedDatabase.mealPackages;
  $MealSessionsTable get mealSessions => attachedDatabase.mealSessions;
  $ConsumptionTransactionsTable get consumptionTransactions =>
      attachedDatabase.consumptionTransactions;
  BudgetDaoManager get managers => BudgetDaoManager(this);
}

class BudgetDaoManager {
  final _$BudgetDaoMixin _db;
  BudgetDaoManager(this._db);
  $$MessesTableTableManager get messes =>
      $$MessesTableTableManager(_db.attachedDatabase, _db.messes);
  $$MenuCategoriesTableTableManager get menuCategories =>
      $$MenuCategoriesTableTableManager(
        _db.attachedDatabase,
        _db.menuCategories,
      );
  $$BudgetsTableTableManager get budgets =>
      $$BudgetsTableTableManager(_db.attachedDatabase, _db.budgets);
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
