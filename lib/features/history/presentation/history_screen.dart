import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/currency_text.dart';
import 'package:mess_ledger/core/widgets/empty_state.dart';
import 'package:mess_ledger/core/widgets/mess_switcher_bar.dart';
import 'package:mess_ledger/features/history/presentation/transaction_detail_sheet.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_form_dialog.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

enum HistoryGroupBy {
  date('Date'),
  week('Week'),
  month('Month'),
  mess('Mess'),
  category('Category'),
  item('Food Item'),
  package('Package'),
  mealSession('Meal Session'),
  none('None (Flat)');

  const HistoryGroupBy(this.label);
  final String label;
}

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  static const int _pageSize = 50;

  final _searchCtrl = TextEditingController();
  DateTimeRange? _dateRange;
  String? _categoryFilter;
  String? _mealSessionFilter;
  TransactionType? _typeFilter;
  TransactionStatus? _statusFilter = TransactionStatus.active;
  int? _minTotalPaise;
  int? _maxTotalPaise;
  HistorySortOrder? _sortOrder;
  HistoryGroupBy _groupBy = HistoryGroupBy.date;

  final List<ConsumptionTransaction> _loaded = [];
  MessSummaryMetrics _summary = const MessSummaryMetrics(totalPaise: 0, entryCount: 0);
  bool _loading = false;
  bool _hasMore = true;
  String? _lastMessId;
  int _lastDataVersion = -1;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = context.watch<MessController>();
    final prefs = context.read<PreferencesService>();
    _sortOrder ??= prefs.defaultHistorySort;

    if (_lastMessId != controller.selectedMessId ||
        _lastDataVersion != controller.dataVersion) {
      _lastMessId = controller.selectedMessId;
      _lastDataVersion = controller.dataVersion;
      _resetAndLoad();
    }
  }

  HistoryFilter _buildFilter(String? messId) {
    final tz = context.read<MessController>().selectedMess?.timezone ??
        context.read<PreferencesService>().defaultTimezone;
    int? startUtc;
    int? endUtc;
    if (_dateRange != null) {
      startUtc = TimezoneHelper.startOfDayUtcMs(
        _dateRange!.start.toUtc().millisecondsSinceEpoch,
        tz,
      );
      endUtc = TimezoneHelper.endOfDayUtcMs(
        _dateRange!.end.toUtc().millisecondsSinceEpoch,
        tz,
      );
    }
    return HistoryFilter(
      messId: messId,
      startUtcMs: startUtc,
      endUtcMs: endUtc,
      categoryName: _categoryFilter,
      mealSessionId: _mealSessionFilter,
      minTotalPaise: _minTotalPaise,
      maxTotalPaise: _maxTotalPaise,
      transactionType: _typeFilter,
      transactionStatus: _statusFilter,
      searchQuery: _searchCtrl.text.trim(),
      sortOrder: _sortOrder ?? HistorySortOrder.newestFirst,
    );
  }

  Future<void> _resetAndLoad() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _loaded.clear();
      _hasMore = true;
    });
    final db = context.read<AppDatabase>();
    final messId = context.read<MessController>().selectedMessId;
    final filter = _buildFilter(messId);

    final summary = await db.consumptionDao.getFilteredActiveSummary(filter);
    final rows = await db.consumptionDao.queryTransactions(
      filter,
      limit: _pageSize,
      offset: 0,
    );
    if (!mounted) return;
    setState(() {
      _summary = summary;
      _loaded.addAll(rows);
      _hasMore = rows.length == _pageSize;
      _loading = false;
    });
  }

  Future<void> _loadMore() async {
    if (_loading || !_hasMore) return;
    setState(() => _loading = true);
    final db = context.read<AppDatabase>();
    final messId = context.read<MessController>().selectedMessId;
    final rows = await db.consumptionDao.queryTransactions(
      _buildFilter(messId),
      limit: _pageSize,
      offset: _loaded.length,
    );
    if (!mounted) return;
    setState(() {
      _loaded.addAll(rows);
      _hasMore = rows.length == _pageSize;
      _loading = false;
    });
  }

  Future<void> _openFilterSheet() async {
    final db = context.read<AppDatabase>();
    final sessions = await db.consumptionDao.getMealSessions();
    final minCtrl = TextEditingController(
      text: _minTotalPaise != null ? MoneyMath.formatEditablePaise(_minTotalPaise!) : '',
    );
    final maxCtrl = TextEditingController(
      text: _maxTotalPaise != null ? MoneyMath.formatEditablePaise(_maxTotalPaise!) : '',
    );
    var tempStatus = _statusFilter;
    var tempType = _typeFilter;
    var tempSession = _mealSessionFilter;
    var tempRange = _dateRange;

    if (!mounted) return;
    final applied = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            24 + MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filter History',
                  style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Date Range'),
                  subtitle: Text(
                    tempRange == null
                        ? 'All Dates'
                        : '${DateFormat('dd MMM yyyy').format(tempRange!.start)} – ${DateFormat('dd MMM yyyy').format(tempRange!.end)}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (tempRange != null)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () => setModalState(() => tempRange = null),
                        ),
                      TextButton(
                        onPressed: () async {
                          final picked = await showDateRangePicker(
                            context: ctx,
                            firstDate: DateTime(2020),
                            lastDate: DateTime.now().add(const Duration(days: 1)),
                            initialDateRange: tempRange,
                          );
                          if (picked != null) {
                            setModalState(() => tempRange = picked);
                          }
                        },
                        child: const Text('Select'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<TransactionStatus?>(
                  initialValue: tempStatus,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All Statuses')),
                    ...TransactionStatus.values.map(
                      (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                    ),
                  ],
                  onChanged: (v) => setModalState(() => tempStatus = v),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<TransactionType?>(
                  initialValue: tempType,
                  decoration: const InputDecoration(labelText: 'Transaction Type'),
                  items: const [
                    DropdownMenuItem(value: null, child: Text('Items & Packages')),
                    DropdownMenuItem(
                      value: TransactionType.individualItem,
                      child: Text('Individual Items Only'),
                    ),
                    DropdownMenuItem(
                      value: TransactionType.mealPackage,
                      child: Text('Meal Packages Only'),
                    ),
                  ],
                  onChanged: (v) => setModalState(() => tempType = v),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String?>(
                  initialValue: tempSession,
                  decoration: const InputDecoration(labelText: 'Meal Session'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('Any Session')),
                    ...sessions.map(
                      (s) => DropdownMenuItem(value: s.id, child: Text(s.name)),
                    ),
                  ],
                  onChanged: (v) => setModalState(() => tempSession = v),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: minCtrl,
                        decoration: const InputDecoration(labelText: 'Min Amount'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: maxCtrl,
                        decoration: const InputDecoration(labelText: 'Max Amount'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setModalState(() {
                            tempRange = null;
                            tempStatus = TransactionStatus.active;
                            tempType = null;
                            tempSession = null;
                            minCtrl.clear();
                            maxCtrl.clear();
                          });
                        },
                        child: const Text('Reset'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.of(ctx).pop(true),
                        child: const Text('Apply Filters'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (applied == true && mounted) {
      int? minPaise;
      int? maxPaise;
      if (minCtrl.text.trim().isNotEmpty) {
        minPaise = MoneyMath.parseMoneyToPaise(minCtrl.text);
      }
      if (maxCtrl.text.trim().isNotEmpty) {
        maxPaise = MoneyMath.parseMoneyToPaise(maxCtrl.text);
      }
      setState(() {
        _dateRange = tempRange;
        _statusFilter = tempStatus;
        _typeFilter = tempType;
        _mealSessionFilter = tempSession;
        _minTotalPaise = minPaise;
        _maxTotalPaise = maxPaise;
      });
      await _resetAndLoad();
    }
    minCtrl.dispose();
    maxCtrl.dispose();
  }

  List<_HistoryGroup> _groupTransactions(List<Mess> messes) {
    final messMap = {for (final m in messes) m.id: m};
    if (_groupBy == HistoryGroupBy.none) {
      return [
        _HistoryGroup(
          title: 'All Matching Entries',
          transactions: _loaded,
          activeSubtotalPaise: _loaded
              .where((t) => t.transactionStatus == TransactionStatus.active.dbValue)
              .fold(0, (s, t) => s + t.totalPricePaise),
        ),
      ];
    }

    final grouped = <String, List<ConsumptionTransaction>>{};
    for (final tx in _loaded) {
      final key = switch (_groupBy) {
        HistoryGroupBy.date => TimezoneHelper.formatDate(
            tx.consumedAtUtc,
            tx.localTimezone,
            pattern: 'dd MMMM yyyy',
          ),
        HistoryGroupBy.week => () {
            final local = TimezoneHelper.fromUtcEpochMs(tx.consumedAtUtc, tx.localTimezone);
            final monday = local.subtract(Duration(days: local.weekday - 1));
            return 'Week of ${DateFormat('dd MMM yyyy').format(monday)}';
          }(),
        HistoryGroupBy.month => TimezoneHelper.formatDate(
            tx.consumedAtUtc,
            tx.localTimezone,
            pattern: 'MMMM yyyy',
          ),
        HistoryGroupBy.mess => messMap[tx.messId]?.name ?? 'Mess',
        HistoryGroupBy.category =>
          tx.categoryNameSnapshot.isEmpty ? 'Uncategorized' : tx.categoryNameSnapshot,
        HistoryGroupBy.item => tx.itemNameSnapshot,
        HistoryGroupBy.package =>
          tx.packageNameSnapshot ?? 'Individual Items',
        HistoryGroupBy.mealSession => tx.mealSessionNameSnapshot ?? 'No Session',
        HistoryGroupBy.none => 'All',
      };
      grouped.putIfAbsent(key, () => []).add(tx);
    }

    return grouped.entries.map((e) {
      final subtotal = e.value
          .where((t) => t.transactionStatus == TransactionStatus.active.dbValue)
          .fold<int>(0, (sum, t) => sum + t.totalPricePaise);
      return _HistoryGroup(
        title: e.key,
        transactions: e.value,
        activeSubtotalPaise: subtotal,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final prefs = context.watch<PreferencesService>();
    final messes = controller.allMesses;
    final messMap = {for (final m in messes) m.id: m};
    final activeCurrency = controller.selectedMess?.currencyCode ?? prefs.defaultCurrency;
    final groups = _groupTransactions(messes);

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          IconButton(
            tooltip: 'Filter',
            icon: const Icon(Icons.filter_list),
            onPressed: _openFilterSheet,
          ),
          PopupMenuButton<HistorySortOrder>(
            tooltip: 'Sort',
            icon: const Icon(Icons.sort),
            initialValue: _sortOrder,
            onSelected: (v) {
              setState(() => _sortOrder = v);
              _resetAndLoad();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: HistorySortOrder.newestFirst,
                child: Text('Newest first'),
              ),
              PopupMenuItem(
                value: HistorySortOrder.oldestFirst,
                child: Text('Oldest first'),
              ),
              PopupMenuItem(
                value: HistorySortOrder.highestExpenditure,
                child: Text('Highest expenditure'),
              ),
              PopupMenuItem(
                value: HistorySortOrder.lowestExpenditure,
                child: Text('Lowest expenditure'),
              ),
              PopupMenuItem(
                value: HistorySortOrder.alphabetical,
                child: Text('Alphabetical (A–Z)'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          MessSwitcherBar(
            onAddMess: () => showMessFormDialog(context),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchCtrl,
                    decoration: InputDecoration(
                      hintText: 'Search item, category, notes...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchCtrl.text.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchCtrl.clear();
                                _resetAndLoad();
                              },
                            ),
                      isDense: true,
                    ),
                    onSubmitted: (_) => _resetAndLoad(),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<HistoryGroupBy>(
                  value: _groupBy,
                  underline: const SizedBox.shrink(),
                  items: HistoryGroupBy.values
                      .map((g) => DropdownMenuItem(value: g, child: Text('By ${g.label}')))
                      .toList(),
                  onChanged: (g) {
                    if (g != null) setState(() => _groupBy = g);
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${_summary.entryCount} active entries',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Total: ', style: Theme.of(context).textTheme.bodySmall),
                      Flexible(
                        child: CurrencyText(
                          _summary.totalPaise,
                          currencyCode: activeCurrency,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: _loaded.isEmpty && !_loading
                ? const EmptyState(
                    icon: Icons.history_outlined,
                    title: 'No Matching Transactions',
                    message: 'Record meals or adjust your search and filters to view entries.',
                  )
                : RefreshIndicator(
                    onRefresh: _resetAndLoad,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: groups.length + (_hasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == groups.length) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Center(
                              child: _loading
                                  ? const CircularProgressIndicator()
                                  : OutlinedButton(
                                      onPressed: _loadMore,
                                      child: const Text('Load More'),
                                    ),
                            ),
                          );
                        }
                        final group = groups[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10, bottom: 6),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      group.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: Theme.of(context).colorScheme.primary,
                                          ),
                                    ),
                                  ),
                                  CurrencyText(
                                    group.activeSubtotalPaise,
                                    currencyCode: activeCurrency,
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Card(
                              child: Column(
                                children: [
                                  for (var i = 0; i < group.transactions.length; i++) ...[
                                    if (i > 0) const Divider(height: 1),
                                    _HistoryRow(
                                      tx: group.transactions[i],
                                      mess: messMap[group.transactions[i].messId],
                                      showFullDate: _groupBy != HistoryGroupBy.date,
                                      onTap: () {
                                        final mess = messMap[group.transactions[i].messId];
                                        showTransactionDetailSheet(
                                          context,
                                          transaction: group.transactions[i],
                                          messName: mess?.name ?? 'Mess',
                                          currencyCode: mess?.currencyCode ?? 'INR',
                                          onChanged: _resetAndLoad,
                                        );
                                      },
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({
    required this.tx,
    required this.mess,
    required this.showFullDate,
    required this.onTap,
  });

  final ConsumptionTransaction tx;
  final Mess? mess;
  final bool showFullDate;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<PreferencesService>();
    final status = TransactionStatus.fromDb(tx.transactionStatus);
    final isInactive = status != TransactionStatus.active;
    final timestampStr = showFullDate
        ? TimezoneHelper.formatDateTime(
            tx.consumedAtUtc,
            tx.localTimezone,
            datePattern: prefs.dateFormat,
            use24Hour: prefs.use24Hour,
          )
        : TimezoneHelper.formatTime(
            tx.consumedAtUtc,
            tx.localTimezone,
            use24Hour: prefs.use24Hour,
          );

    return ListTile(
      onTap: onTap,
      title: Text(
        '${tx.itemNameSnapshot} × ${MoneyMath.formatQuantityMilli(tx.quantityMilli)}',
        style: TextStyle(
          decoration: isInactive ? TextDecoration.lineThrough : null,
          color: isInactive ? Theme.of(context).colorScheme.onSurfaceVariant : null,
        ),
      ),
      subtitle: Text(
        [
          timestampStr,
          if (tx.mealSessionNameSnapshot != null) tx.mealSessionNameSnapshot!,
          if (mess != null) mess!.name,
          if (isInactive) status.label,
        ].join(' • '),
      ),
      trailing: CurrencyText(
        tx.totalPricePaise,
        currencyCode: mess?.currencyCode ?? 'INR',
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              decoration: isInactive ? TextDecoration.lineThrough : null,
            ),
      ),
    );
  }
}

class _HistoryGroup {
  const _HistoryGroup({
    required this.title,
    required this.transactions,
    required this.activeSubtotalPaise,
  });

  final String title;
  final List<ConsumptionTransaction> transactions;
  final int activeSubtotalPaise;
}
