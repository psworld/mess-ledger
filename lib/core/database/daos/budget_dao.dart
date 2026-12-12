import 'package:drift/drift.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/database/tables.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';

part 'budget_dao.g.dart';

class BudgetUtilization {
  const BudgetUtilization({
    required this.budget,
    required this.spentPaise,
    required this.remainingPaise,
    required this.utilizationPercent,
    required this.isWarningReached,
    required this.isExceeded,
  });

  final Budget budget;
  final int spentPaise;
  final int remainingPaise;
  final int utilizationPercent;
  final bool isWarningReached;
  final bool isExceeded;
}

@DriftAccessor(tables: [Budgets, Messes, MenuCategories, ConsumptionTransactions])
class BudgetDao extends DatabaseAccessor<AppDatabase> with _$BudgetDaoMixin {
  BudgetDao(super.db);

  Future<List<Budget>> getActiveBudgets({String? messId}) {
    final query = select(budgets)..where((t) => t.isActive.equals(true));
    if (messId != null) {
      query.where(
        (t) =>
            t.messId.equals(messId) |
            t.scopeType.equals(BudgetScopeType.combined.dbValue),
      );
    }
    query.orderBy([(t) => OrderingTerm(expression: t.createdAtUtc, mode: OrderingMode.asc)]);
    return query.get();
  }

  Future<Budget> upsertBudget({
    String? existingId,
    required BudgetScopeType scopeType,
    String? messId,
    String? categoryId,
    required int monthlyLimitPaise,
    int warningThresholdPercent = 80,
  }) async {
    if (monthlyLimitPaise <= 0) {
      throw const ValidationException('Monthly budget must be greater than zero.');
    }
    if (warningThresholdPercent < 1 || warningThresholdPercent > 100) {
      throw const ValidationException('Warning threshold must be between 1% and 100%.');
    }
    if (scopeType == BudgetScopeType.mess && messId == null) {
      throw const ValidationException('Select a mess for a mess-specific budget.');
    }
    if (scopeType == BudgetScopeType.category && (messId == null || categoryId == null)) {
      throw const ValidationException('Select both a mess and a category for a category budget.');
    }

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = existingId ?? IdGenerator.newId();

    return transaction(() async {
      if (existingId != null) {
        await (update(budgets)..where((t) => t.id.equals(existingId))).write(
          BudgetsCompanion(
            scopeType: Value(scopeType.dbValue),
            messId: Value(scopeType == BudgetScopeType.combined ? null : messId),
            categoryId: Value(scopeType == BudgetScopeType.category ? categoryId : null),
            monthlyLimitPaise: Value(monthlyLimitPaise),
            warningThresholdPercent: Value(warningThresholdPercent),
            isActive: const Value(true),
            updatedAtUtc: Value(now),
          ),
        );
      } else {
        await into(budgets).insert(
          BudgetsCompanion.insert(
            id: id,
            scopeType: scopeType.dbValue,
            messId: Value(scopeType == BudgetScopeType.combined ? null : messId),
            categoryId: Value(scopeType == BudgetScopeType.category ? categoryId : null),
            monthlyLimitPaise: monthlyLimitPaise,
            warningThresholdPercent: Value(warningThresholdPercent),
            isActive: const Value(true),
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );
      }
      await db.auditDao.recordEvent(
        entityType: 'budget',
        entityId: id,
        actionType: existingId != null ? 'UPDATE' : 'CREATE',
        newValue: {
          'scope_type': scopeType.dbValue,
          'mess_id': messId,
          'category_id': categoryId,
          'monthly_limit_paise': monthlyLimitPaise,
          'warning_threshold_percent': warningThresholdPercent,
        },
        performedAtUtc: now,
      );
      return (select(budgets)..where((t) => t.id.equals(id))).getSingle();
    });
  }

  Future<void> deleteBudget(String budgetId) async {
    await (update(budgets)..where((t) => t.id.equals(budgetId))).write(
      BudgetsCompanion(
        isActive: const Value(false),
        updatedAtUtc: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
      ),
    );
  }

  Future<BudgetUtilization> evaluateBudget({
    required Budget budget,
    required int monthStartUtcMs,
    required int monthEndUtcMs,
  }) async {
    final scope = BudgetScopeType.fromDb(budget.scopeType);
    String? catName;
    if (scope == BudgetScopeType.category && budget.categoryId != null) {
      final cat = await (select(menuCategories)
            ..where((t) => t.id.equals(budget.categoryId!)))
          .getSingleOrNull();
      catName = cat?.name;
    }

    final summary = await db.consumptionDao.getFilteredActiveSummary(
      HistoryFilter(
        messId: scope == BudgetScopeType.combined ? null : budget.messId,
        startUtcMs: monthStartUtcMs,
        endUtcMs: monthEndUtcMs,
        categoryName: catName,
      ),
    );

    final remaining = budget.monthlyLimitPaise - summary.totalPaise;
    final pct = MoneyMath.percentOf(
      numerator: summary.totalPaise,
      denominator: budget.monthlyLimitPaise,
    );
    return BudgetUtilization(
      budget: budget,
      spentPaise: summary.totalPaise,
      remainingPaise: remaining,
      utilizationPercent: pct,
      isWarningReached: pct >= budget.warningThresholdPercent,
      isExceeded: summary.totalPaise > budget.monthlyLimitPaise,
    );
  }
}
