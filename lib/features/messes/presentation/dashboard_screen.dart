import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/budget_dao.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/currency_text.dart';
import 'package:mess_ledger/core/widgets/empty_state.dart';
import 'package:mess_ledger/core/widgets/mess_switcher_bar.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_form_dialog.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Future<_DashboardSnapshot>? _future;
  String? _lastMessId;
  int _lastDataVersion = -1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = context.watch<MessController>();
    if (_future == null ||
        _lastMessId != controller.selectedMessId ||
        _lastDataVersion != controller.dataVersion) {
      _lastMessId = controller.selectedMessId;
      _lastDataVersion = controller.dataVersion;
      _future = _loadDashboard(controller);
    }
  }

  Future<_DashboardSnapshot> _loadDashboard(MessController controller) async {
    final db = context.read<AppDatabase>();
    final prefs = context.read<PreferencesService>();
    final messes = controller.activeMesses;
    if (messes.isEmpty) {
      return const _DashboardSnapshot.empty();
    }

    final selectedMess = controller.selectedMess;
    final tz = selectedMess?.timezone ?? prefs.defaultTimezone;
    final nowUtc = DateTime.now().toUtc().millisecondsSinceEpoch;
    final localNow = TimezoneHelper.fromUtcEpochMs(nowUtc, tz);

    final todayStart = TimezoneHelper.startOfDayUtcMs(nowUtc, tz);
    final todayEnd = TimezoneHelper.endOfDayUtcMs(nowUtc, tz);
    final monthStart = TimezoneHelper.startOfMonthUtcMs(localNow.year, localNow.month, tz);
    final monthEnd = TimezoneHelper.endOfMonthUtcMs(localNow.year, localNow.month, tz);

    final prevMonthYear = localNow.month == 1 ? localNow.year - 1 : localNow.year;
    final prevMonth = localNow.month == 1 ? 12 : localNow.month - 1;
    final prevStart = TimezoneHelper.startOfMonthUtcMs(prevMonthYear, prevMonth, tz);
    final prevEnd = TimezoneHelper.endOfMonthUtcMs(prevMonthYear, prevMonth, tz);

    if (selectedMess == null) {
      // Consolidated All Messes report
      final totalsMap = await db.consumptionDao.getTotalsByMess(
        startUtcMs: monthStart,
        endUtcMs: monthEnd,
      );
      final todaySummary = await db.consumptionDao.getActiveSummary(
        startUtcMs: todayStart,
        endUtcMs: todayEnd,
      );
      final monthSummary = await db.consumptionDao.getActiveSummary(
        startUtcMs: monthStart,
        endUtcMs: monthEnd,
      );
      final latest = await db.consumptionDao.queryTransactions(
        const HistoryFilter(),
        limit: 6,
      );
      final budgets = await db.budgetDao.getActiveBudgets();
      final budgetUtils = <BudgetUtilization>[];
      for (final b in budgets.where((b) => b.scopeType == 'COMBINED')) {
        budgetUtils.add(
          await db.budgetDao.evaluateBudget(
            budget: b,
            monthStartUtcMs: monthStart,
            monthEndUtcMs: monthEnd,
          ),
        );
      }

      return _DashboardSnapshot(
        isEmpty: false,
        isAllMesses: true,
        timezone: tz,
        currencyCode: prefs.defaultCurrency,
        todaySummary: todaySummary,
        monthSummary: monthSummary,
        prevMonthSummary: const MessSummaryMetrics(totalPaise: 0, entryCount: 0),
        dailyAveragePaise: 0,
        highestDayPaise: 0,
        highestDayKey: null,
        perMessMonthTotals: totalsMap,
        frequentItems: const [],
        latestTransactions: latest,
        budgetUtilizations: budgetUtils,
      );
    }

    final todaySummary = await db.consumptionDao.getActiveSummary(
      messId: selectedMess.id,
      startUtcMs: todayStart,
      endUtcMs: todayEnd,
    );
    final monthSummary = await db.consumptionDao.getActiveSummary(
      messId: selectedMess.id,
      startUtcMs: monthStart,
      endUtcMs: monthEnd,
    );
    final prevSummary = await db.consumptionDao.getActiveSummary(
      messId: selectedMess.id,
      startUtcMs: prevStart,
      endUtcMs: prevEnd,
    );
    final dailyMap = await db.consumptionDao.getDailyTotals(
      messId: selectedMess.id,
      startUtcMs: monthStart,
      endUtcMs: monthEnd,
      timezone: tz,
    );

    var highestPaise = 0;
    String? highestKey;
    for (final entry in dailyMap.entries) {
      if (entry.value.totalPaise > highestPaise) {
        highestPaise = entry.value.totalPaise;
        highestKey = entry.key;
      }
    }
    final activeDays = dailyMap.length;
    final dailyAvg = activeDays == 0
        ? 0
        : (monthSummary.totalPaise + activeDays ~/ 2) ~/ activeDays;

    final frequent = await db.consumptionDao.getItemBreakdown(
      messId: selectedMess.id,
      startUtcMs: monthStart,
      endUtcMs: monthEnd,
    );
    final latest = await db.consumptionDao.queryTransactions(
      HistoryFilter(messId: selectedMess.id),
      limit: 6,
    );
    final budgets = await db.budgetDao.getActiveBudgets(messId: selectedMess.id);
    final budgetUtils = <BudgetUtilization>[];
    for (final b in budgets.where((b) => b.messId == selectedMess.id && b.scopeType == 'MESS')) {
      budgetUtils.add(
        await db.budgetDao.evaluateBudget(
          budget: b,
          monthStartUtcMs: monthStart,
          monthEndUtcMs: monthEnd,
        ),
      );
    }

    return _DashboardSnapshot(
      isEmpty: false,
      isAllMesses: false,
      timezone: tz,
      currencyCode: selectedMess.currencyCode,
      todaySummary: todaySummary,
      monthSummary: monthSummary,
      prevMonthSummary: prevSummary,
      dailyAveragePaise: dailyAvg,
      highestDayPaise: highestPaise,
      highestDayKey: highestKey,
      perMessMonthTotals: const {},
      frequentItems: frequent.take(5).toList(),
      latestTransactions: latest,
      budgetUtilizations: budgetUtils,
    );
  }

  void _reload() {
    context.read<MessController>().notifyDataChanged();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final messes = controller.activeMesses;
    final selectedMess = controller.selectedMess;

    return Scaffold(
      appBar: AppBar(
        title: Text(selectedMess?.name ?? 'Mess Ledger'),
        actions: [
          IconButton(
            tooltip: 'Share / Import Menu',
            icon: const Icon(Icons.qr_code_2_outlined),
            onPressed: () => context.push('/sharing'),
          ),
          IconButton(
            tooltip: 'Bill Reconciliation',
            icon: const Icon(Icons.receipt_long_outlined),
            onPressed: () => context.push('/reconciliation'),
          ),
          PopupMenuButton<String>(
            onSelected: (route) => context.push(route),
            itemBuilder: (context) => const [
              PopupMenuItem(value: '/messes', child: Text('Manage Messes')),
              PopupMenuItem(value: '/budgets', child: Text('Budgets')),
              PopupMenuItem(value: '/backup', child: Text('Backup & Exports')),
              PopupMenuItem(value: '/settings', child: Text('Settings')),
            ],
          ),
        ],
      ),
      body: messes.isEmpty
          ? EmptyState(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Welcome to Mess Ledger',
              message:
                  'Track your hostel mess meals offline, check menu prices, and verify monthly mess bills. Create your first mess or import a shared menu from a friend.',
              actionLabel: 'Create Mess',
              onAction: () => showMessFormDialog(context),
              secondaryLabel: 'Import Shared Menu',
              onSecondaryAction: () => context.push('/sharing'),
            )
          : Column(
              children: [
                MessSwitcherBar(
                  onAddMess: () => showMessFormDialog(context),
                ),
                const Divider(height: 1),
                Expanded(
                  child: FutureBuilder<_DashboardSnapshot>(
                    future: _future,
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final data = snapshot.data!;
                      return RefreshIndicator(
                        onRefresh: () async => _reload(),
                        child: ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            if (selectedMess?.isImported == true)
                              _ImportedNoticeCard(mess: selectedMess!),
                            if (data.isAllMesses)
                              _AllMessesSummarySection(
                                messes: messes,
                                snapshot: data,
                              )
                            else
                              _SingleMessMetricsGrid(snapshot: data),
                            if (data.budgetUtilizations.isNotEmpty) ...[
                              const SizedBox(height: 16),
                              ...data.budgetUtilizations.map(
                                (u) => Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: _BudgetCard(
                                    utilization: u,
                                    currencyCode: data.currencyCode,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 16),
                            _QuickActionsRow(
                              onRecordMeal: () => context.go('/consume'),
                              onBrowseMenu: () => context.go('/menu'),
                              onReconcile: () => context.push('/reconciliation'),
                            ),
                            if (data.frequentItems.isNotEmpty) ...[
                              const SizedBox(height: 20),
                              Text(
                                'Frequently Consumed This Month',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 8),
                              Card(
                                child: Column(
                                  children: [
                                    for (var i = 0; i < data.frequentItems.length; i++) ...[
                                      if (i > 0) const Divider(height: 1),
                                      ListTile(
                                        title: Text(data.frequentItems[i].itemName),
                                        subtitle: Text(
                                          '${MoneyMath.formatQuantityMilli(data.frequentItems[i].totalQuantityMilli)} ${data.frequentItems[i].unit} • ${data.frequentItems[i].entryCount} entries',
                                        ),
                                        trailing: CurrencyText(
                                          data.frequentItems[i].totalPaise,
                                          currencyCode: data.currencyCode,
                                          style: Theme.of(context).textTheme.titleSmall,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    'Latest Transactions',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () => context.go('/history'),
                                  child: const Text('View All'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            if (data.latestTransactions.isEmpty)
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                                      const Text('No consumption entries recorded yet.'),
                                      const SizedBox(height: 12),
                                      FilledButton.icon(
                                        onPressed: () => context.go('/consume'),
                                        icon: const Icon(Icons.add),
                                        label: const Text('Record Consumption'),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            else
                              Card(
                                child: Column(
                                  children: [
                                    for (var i = 0;
                                        i < data.latestTransactions.length;
                                        i++) ...[
                                      if (i > 0) const Divider(height: 1),
                                      _LatestTxTile(
                                        tx: data.latestTransactions[i],
                                        currencyCode: messes
                                                .where((m) =>
                                                    m.id == data.latestTransactions[i].messId)
                                                .firstOrNull
                                                ?.currencyCode ??
                                            data.currencyCode,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

class _ImportedNoticeCard extends StatelessWidget {
  const _ImportedNoticeCard({required this.mess});
  final Mess mess;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.45),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              const Icon(Icons.info_outline, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Shared menu (Revision ${mess.sourceRevision}). Offline updates are manual — import a newer .messmenu file when prices change.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AllMessesSummarySection extends StatelessWidget {
  const _AllMessesSummarySection({
    required this.messes,
    required this.snapshot,
  });

  final List<Mess> messes;
  final _DashboardSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          color: theme.colorScheme.primaryContainer.withValues(alpha: 0.55),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Combined Expenditure (This Month)', style: theme.textTheme.labelLarge),
                const SizedBox(height: 6),
                CurrencyText(
                  snapshot.monthSummary.totalPaise,
                  currencyCode: snapshot.currencyCode,
                  style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  'Today: ${snapshot.todaySummary.entryCount} entries • Month: ${snapshot.monthSummary.entryCount} entries',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              for (var i = 0; i < messes.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                ListTile(
                  title: Text(messes[i].name),
                  subtitle: Text(
                    '${snapshot.perMessMonthTotals[messes[i].id]?.entryCount ?? 0} entries this month',
                  ),
                  trailing: CurrencyText(
                    snapshot.perMessMonthTotals[messes[i].id]?.totalPaise ?? 0,
                    currencyCode: messes[i].currencyCode,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  onTap: () => context.read<MessController>().selectMess(messes[i].id),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SingleMessMetricsGrid extends StatelessWidget {
  const _SingleMessMetricsGrid({required this.snapshot});
  final _DashboardSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _MetricTile(
                label: 'Today',
                subtitle: '${snapshot.todaySummary.entryCount} entries',
                child: CurrencyText(
                  snapshot.todaySummary.totalPaise,
                  currencyCode: snapshot.currencyCode,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _MetricTile(
                label: 'This Month',
                subtitle: '${snapshot.monthSummary.entryCount} entries',
                child: CurrencyText(
                  snapshot.monthSummary.totalPaise,
                  currencyCode: snapshot.currencyCode,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _MetricTile(
                label: 'Previous Month',
                subtitle: '${snapshot.prevMonthSummary.entryCount} entries',
                child: CurrencyText(
                  snapshot.prevMonthSummary.totalPaise,
                  currencyCode: snapshot.currencyCode,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _MetricTile(
                label: 'Daily Average',
                subtitle: snapshot.highestDayKey == null
                    ? 'No records yet'
                    : 'Peak: ${snapshot.highestDayKey}',
                child: CurrencyText(
                  snapshot.dailyAveragePaise,
                  currencyCode: snapshot.currencyCode,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.child,
    required this.subtitle,
  });

  final String label;
  final Widget child;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 6),
            child,
            const SizedBox(height: 4),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BudgetCard extends StatelessWidget {
  const _BudgetCard({
    required this.utilization,
    required this.currencyCode,
  });

  final BudgetUtilization utilization;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = (utilization.utilizationPercent / 100).clamp(0.0, 1.0);
    final barColor = utilization.isExceeded
        ? theme.colorScheme.error
        : (utilization.isWarningReached
            ? Colors.amber.shade700
            : theme.colorScheme.primary);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Monthly Budget', style: theme.textTheme.labelLarge),
                Text('${utilization.utilizationPercent}% used'),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              color: barColor,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text('Spent: '),
                    CurrencyText(utilization.spentPaise, currencyCode: currencyCode),
                  ],
                ),
                Row(
                  children: [
                    Text(utilization.remainingPaise >= 0 ? 'Remaining: ' : 'Over by: '),
                    CurrencyText(
                      utilization.remainingPaise.abs(),
                      currencyCode: currencyCode,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionsRow extends StatelessWidget {
  const _QuickActionsRow({
    required this.onRecordMeal,
    required this.onBrowseMenu,
    required this.onReconcile,
  });

  final VoidCallback onRecordMeal;
  final VoidCallback onBrowseMenu;
  final VoidCallback onReconcile;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: onRecordMeal,
            icon: const Icon(Icons.add_circle_outline),
            label: const Text('Record Meal'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onBrowseMenu,
            icon: const Icon(Icons.menu_book_outlined),
            label: const Text('Menu'),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.outlined(
          tooltip: 'Reconcile Bill',
          onPressed: onReconcile,
          icon: const Icon(Icons.fact_check_outlined),
        ),
      ],
    );
  }
}

class _LatestTxTile extends StatelessWidget {
  const _LatestTxTile({required this.tx, required this.currencyCode});
  final ConsumptionTransaction tx;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<PreferencesService>();
    final when = TimezoneHelper.formatDateTime(
      tx.consumedAtUtc,
      tx.localTimezone,
      datePattern: prefs.dateFormat,
      use24Hour: prefs.use24Hour,
    );
    return ListTile(
      title: Text(
        '${tx.itemNameSnapshot} × ${MoneyMath.formatQuantityMilli(tx.quantityMilli)}',
      ),
      subtitle: Text(
        [
          when,
          if (tx.mealSessionNameSnapshot != null) tx.mealSessionNameSnapshot!,
        ].join(' • '),
      ),
      trailing: CurrencyText(
        tx.totalPricePaise,
        currencyCode: currencyCode,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _DashboardSnapshot {
  const _DashboardSnapshot({
    required this.isEmpty,
    required this.isAllMesses,
    required this.timezone,
    required this.currencyCode,
    required this.todaySummary,
    required this.monthSummary,
    required this.prevMonthSummary,
    required this.dailyAveragePaise,
    required this.highestDayPaise,
    required this.highestDayKey,
    required this.perMessMonthTotals,
    required this.frequentItems,
    required this.latestTransactions,
    required this.budgetUtilizations,
  });

  const _DashboardSnapshot.empty()
      : isEmpty = true,
        isAllMesses = false,
        timezone = TimezoneHelper.defaultTimezone,
        currencyCode = 'INR',
        todaySummary = const MessSummaryMetrics(totalPaise: 0, entryCount: 0),
        monthSummary = const MessSummaryMetrics(totalPaise: 0, entryCount: 0),
        prevMonthSummary = const MessSummaryMetrics(totalPaise: 0, entryCount: 0),
        dailyAveragePaise = 0,
        highestDayPaise = 0,
        highestDayKey = null,
        perMessMonthTotals = const {},
        frequentItems = const [],
        latestTransactions = const [],
        budgetUtilizations = const [];

  final bool isEmpty;
  final bool isAllMesses;
  final String timezone;
  final String currencyCode;
  final MessSummaryMetrics todaySummary;
  final MessSummaryMetrics monthSummary;
  final MessSummaryMetrics prevMonthSummary;
  final int dailyAveragePaise;
  final int highestDayPaise;
  final String? highestDayKey;
  final Map<String, MessSummaryMetrics> perMessMonthTotals;
  final List<ItemBreakdownRow> frequentItems;
  final List<ConsumptionTransaction> latestTransactions;
  final List<BudgetUtilization> budgetUtilizations;
}
