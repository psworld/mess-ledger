import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/budget_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/core/widgets/currency_text.dart';
import 'package:mess_ledger/core/widgets/empty_state.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

class BudgetsScreen extends StatefulWidget {
  const BudgetsScreen({super.key});

  @override
  State<BudgetsScreen> createState() => _BudgetsScreenState();
}

class _BudgetsScreenState extends State<BudgetsScreen> {
  Future<List<_BudgetDisplay>>? _future;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _future ??= _loadBudgets();
  }

  Future<List<_BudgetDisplay>> _loadBudgets() async {
    final db = context.read<AppDatabase>();
    final prefs = context.read<PreferencesService>();
    final messes = await db.messDao.getAllMesses(includeArchived: true);
    final messMap = {for (final m in messes) m.id: m};
    final budgets = await db.budgetDao.getActiveBudgets();
    final nowUtc = DateTime.now().toUtc().millisecondsSinceEpoch;

    final result = <_BudgetDisplay>[];
    for (final b in budgets) {
      final mess = b.messId == null ? null : messMap[b.messId!];
      final tz = mess?.timezone ?? prefs.defaultTimezone;
      final local = TimezoneHelper.fromUtcEpochMs(nowUtc, tz);
      final start = TimezoneHelper.startOfMonthUtcMs(local.year, local.month, tz);
      final end = TimezoneHelper.endOfMonthUtcMs(local.year, local.month, tz);
      final util = await db.budgetDao.evaluateBudget(
        budget: b,
        monthStartUtcMs: start,
        monthEndUtcMs: end,
      );
      String title;
      if (b.scopeType == BudgetScopeType.combined.dbValue) {
        title = 'All Messes Combined';
      } else if (b.scopeType == BudgetScopeType.category.dbValue && mess != null) {
        final cats = await db.menuDao.getCategories(mess.id, includeArchived: true);
        final catName = cats.where((c) => c.id == b.categoryId).firstOrNull?.name ?? 'Category';
        title = '${mess.name} • $catName';
      } else {
        title = mess?.name ?? 'Mess Budget';
      }
      result.add(
        _BudgetDisplay(
          title: title,
          currencyCode: mess?.currencyCode ?? prefs.defaultCurrency,
          utilization: util,
        ),
      );
    }
    return result;
  }

  void _reload() {
    final next = _loadBudgets();
    setState(() {
      _future = next;
    });
    context.read<MessController>().notifyDataChanged();
  }

  Future<void> _showUpsertDialog({Budget? existing}) async {
    final db = context.read<AppDatabase>();
    final messes = context.read<MessController>().activeMesses;
    final formKey = GlobalKey<FormState>();
    final limitCtrl = TextEditingController(
      text: existing != null ? MoneyMath.formatEditablePaise(existing.monthlyLimitPaise) : '',
    );
    final thresholdCtrl = TextEditingController(
      text: '${existing?.warningThresholdPercent ?? 80}',
    );

    var scope = existing != null
        ? BudgetScopeType.fromDb(existing.scopeType)
        : (messes.isEmpty ? BudgetScopeType.combined : BudgetScopeType.mess);
    String? messId = existing?.messId ?? messes.firstOrNull?.id;
    String? categoryId = existing?.categoryId;
    var categories =
        messId == null ? <MenuCategory>[] : await db.menuDao.getCategories(messId);

    if (!mounted) return;
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: () {
          limitCtrl.dispose();
          thresholdCtrl.dispose();
        },
        child: StatefulBuilder(
          builder: (ctx, setModalState) => AlertDialog(
            title: Text(existing == null ? 'Create Budget' : 'Edit Budget'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<BudgetScopeType>(
                    initialValue: scope,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Budget Scope'),
                    items: BudgetScopeType.values
                        .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
                        .toList(),
                    onChanged: (v) async {
                      if (v == null) return;
                      setModalState(() => scope = v);
                    },
                  ),
                  if (scope != BudgetScopeType.combined) ...[
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: messId,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Mess'),
                      items: messes
                          .map((m) => DropdownMenuItem(value: m.id, child: Text(m.name)))
                          .toList(),
                      onChanged: (v) async {
                        if (v == null) return;
                        final cats = await db.menuDao.getCategories(v);
                        setModalState(() {
                          messId = v;
                          categories = cats;
                          categoryId = cats.firstOrNull?.id;
                        });
                      },
                    ),
                  ],
                  if (scope == BudgetScopeType.category) ...[
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: categoryId ?? categories.firstOrNull?.id,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: categories
                          .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                          .toList(),
                      onChanged: (v) => setModalState(() => categoryId = v),
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: limitCtrl,
                    decoration: const InputDecoration(labelText: 'Monthly Limit *'),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    validator: (v) {
                      try {
                        final p = MoneyMath.parseMoneyToPaise(v ?? '');
                        return p <= 0 ? 'Must be positive' : null;
                      } catch (e) {
                        return e.toString();
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: thresholdCtrl,
                    decoration: const InputDecoration(labelText: 'Warning Threshold (%)'),
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      final n = int.tryParse(v ?? '');
                      if (n == null || n < 1 || n > 100) {
                        return 'Enter 1 to 100';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                await db.budgetDao.upsertBudget(
                  existingId: existing?.id,
                  scopeType: scope,
                  messId: scope == BudgetScopeType.combined ? null : messId,
                  categoryId: scope == BudgetScopeType.category
                      ? (categoryId ?? categories.firstOrNull?.id)
                      : null,
                  monthlyLimitPaise: MoneyMath.parseMoneyToPaise(limitCtrl.text),
                  warningThresholdPercent: int.parse(thresholdCtrl.text.trim()),
                );
                if (ctx.mounted) Navigator.of(ctx).pop(true);
              },
              child: const Text('Save'),
            ),
          ],
        ),
        ),
      ),
    );
    if (saved == true) {
      _reload();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Budget saved.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Monthly Budgets')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showUpsertDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Add Budget'),
      ),
      body: FutureBuilder<List<_BudgetDisplay>>(
        future: _future,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snapshot.data!;
          if (items.isEmpty) {
            return EmptyState(
              icon: Icons.savings_outlined,
              title: 'No Budgets Configured',
              message:
                  'Set optional monthly budgets per mess, across all messes, or for a specific food category.',
              actionLabel: 'Create Budget',
              onAction: () => _showUpsertDialog(),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              final util = item.utilization;
              final progress = (util.utilizationPercent / 100).clamp(0.0, 1.0);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit_outlined, size: 20),
                            onPressed: () => _showUpsertDialog(existing: util.budget),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, size: 20),
                            onPressed: () async {
                              await context
                                  .read<AppDatabase>()
                                  .budgetDao
                                  .deleteBudget(util.budget.id);
                              _reload();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Budget removed.')),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                        color: util.isExceeded
                            ? Theme.of(context).colorScheme.error
                            : null,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Text('Spent: '),
                              CurrencyText(
                                util.spentPaise,
                                currencyCode: item.currencyCode,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const Text('Budget: '),
                              CurrencyText(
                                util.budget.monthlyLimitPaise,
                                currencyCode: item.currencyCode,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        util.remainingPaise >= 0
                            ? 'Remaining (${util.utilizationPercent}% used, alert at ${util.budget.warningThresholdPercent}%)'
                            : 'Over budget (${util.utilizationPercent}% used)',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _BudgetDisplay {
  const _BudgetDisplay({
    required this.title,
    required this.currencyCode,
    required this.utilization,
  });

  final String title;
  final String currencyCode;
  final BudgetUtilization utilization;
}
