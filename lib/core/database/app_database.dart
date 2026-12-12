import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:mess_ledger/core/database/daos/audit_dao.dart';
import 'package:mess_ledger/core/database/daos/budget_dao.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/database/daos/menu_dao.dart';
import 'package:mess_ledger/core/database/daos/mess_dao.dart';
import 'package:mess_ledger/core/database/daos/reconciliation_dao.dart';
import 'package:mess_ledger/core/database/daos/sharing_dao.dart';
import 'package:mess_ledger/core/database/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Messes,
    MenuCategories,
    MenuItems,
    MenuItemPriceHistory,
    MealPackages,
    MealPackageComponents,
    MealPackagePriceHistory,
    MealSessions,
    ConsumptionTransactions,
    PackageConsumptionComponents,
    AuditLogs,
    BillReconciliations,
    BillPayments,
    Budgets,
    MenuImportRecords,
  ],
  daos: [
    AuditDao,
    MessDao,
    MenuDao,
    MealPackageDao,
    ConsumptionDao,
    ReconciliationDao,
    BudgetDao,
    SharingDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Constructor for deterministic in-memory or file-backed unit/migration tests.
  AppDatabase.forTesting(super.executor);

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'mess_ledger_db',
      native: const DriftNativeOptions(shareAcrossIsolates: false),
    );
  }

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await consumptionDao.seedDefaultMealSessions();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await _migrateV1ToV2(m);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
          if (details.wasCreated || details.hadUpgrade) {
            await consumptionDao.seedDefaultMealSessions();
          }
        },
      );

  Future<void> _migrateV1ToV2(Migrator m) async {
    Future<bool> tableExists(String name) async {
      final rows = await customSelect(
        "SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
        variables: [Variable.withString(name)],
      ).get();
      return rows.isNotEmpty;
    }

    Future<bool> columnExists(String table, String column) async {
      final rows = await customSelect('PRAGMA table_info($table)').get();
      return rows.any((r) => r.read<String>('name') == column);
    }

    if (!await tableExists('meal_sessions')) {
      await m.createTable(mealSessions);
    }
    if (!await tableExists('budgets')) {
      await m.createTable(budgets);
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_budgets_scope_mess ON budgets (scope_type, mess_id)',
      );
    }
    if (!await tableExists('menu_import_records')) {
      await m.createTable(menuImportRecords);
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_imports_mess_rev ON menu_import_records (mess_id, imported_revision)',
      );
    }
    if (await tableExists('consumption_transactions')) {
      if (!await columnExists('consumption_transactions', 'meal_session_id')) {
        await m.addColumn(
          consumptionTransactions,
          consumptionTransactions.mealSessionId,
        );
      }
      if (!await columnExists('consumption_transactions', 'meal_session_name_snapshot')) {
        await m.addColumn(
          consumptionTransactions,
          consumptionTransactions.mealSessionNameSnapshot,
        );
      }
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_tx_mess_status_consumed ON consumption_transactions (mess_id, transaction_status, consumed_at_utc)',
      );
    }
    await consumptionDao.seedDefaultMealSessions();
  }

  /// Verifies SQLite foreign key constraints across the entire database.
  Future<bool> checkForeignKeysValid() async {
    final rows = await customSelect('PRAGMA foreign_key_check').get();
    return rows.isEmpty;
  }
}
