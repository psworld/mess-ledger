import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/formatters/currency_formatter.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/currency_text.dart';
import 'package:mess_ledger/core/widgets/empty_state.dart';
import 'package:mess_ledger/core/widgets/mess_switcher_bar.dart';
import 'package:mess_ledger/features/analytics/domain/analytics_service.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_form_dialog.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

enum AnalyticsPeriodMode { monthly, yearly, custom }

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  AnalyticsPeriodMode _mode = AnalyticsPeriodMode.monthly;
  DateTime _selectedMonth = DateTime(DateTime.now().year, DateTime.now().month);
  int _selectedYear = DateTime.now().year;
  DateTimeRange _customRange = DateTimeRange(
    start: DateTime.now().subtract(const Duration(days: 29)),
    end: DateTime.now(),
  );

  Future<AnalyticsReport>? _future;
  String? _loadedMessId;
  int _loadedDataVersion = -1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = context.watch<MessController>();
    if (_future == null ||
        _loadedMessId != controller.selectedMessId ||
        _loadedDataVersion != controller.dataVersion) {
      _loadedMessId = controller.selectedMessId;
      _loadedDataVersion = controller.dataVersion;
      _reload();
    }
  }

  void _reload() {
    final controller = context.read<MessController>();
    final prefs = context.read<PreferencesService>();
    final tz = controller.selectedMess?.timezone ?? prefs.defaultTimezone;
    final service = AnalyticsService(context.read<AppDatabase>());

    late final int startUtc;
    late final int endUtc;
    late final int prevStartUtc;
    late final int prevEndUtc;
    var refYear = _selectedMonth.year;
    var refMonth = _selectedMonth.month;

    switch (_mode) {
      case AnalyticsPeriodMode.monthly:
        startUtc =
            TimezoneHelper.startOfMonthUtcMs(_selectedMonth.year, _selectedMonth.month, tz);
        endUtc =
            TimezoneHelper.endOfMonthUtcMs(_selectedMonth.year, _selectedMonth.month, tz);
        final prevDt = DateTime(_selectedMonth.year, _selectedMonth.month - 1);
        prevStartUtc = TimezoneHelper.startOfMonthUtcMs(prevDt.year, prevDt.month, tz);
        prevEndUtc = TimezoneHelper.endOfMonthUtcMs(prevDt.year, prevDt.month, tz);
      case AnalyticsPeriodMode.yearly:
        startUtc = TimezoneHelper.startOfMonthUtcMs(_selectedYear, 1, tz);
        endUtc = TimezoneHelper.endOfMonthUtcMs(_selectedYear, 12, tz);
        prevStartUtc = TimezoneHelper.startOfMonthUtcMs(_selectedYear - 1, 1, tz);
        prevEndUtc = TimezoneHelper.endOfMonthUtcMs(_selectedYear - 1, 12, tz);
        refYear = _selectedYear;
        refMonth = 12;
      case AnalyticsPeriodMode.custom:
        startUtc = TimezoneHelper.startOfDayUtcMs(
          _customRange.start.toUtc().millisecondsSinceEpoch,
          tz,
        );
        endUtc = TimezoneHelper.endOfDayUtcMs(
          _customRange.end.toUtc().millisecondsSinceEpoch,
          tz,
        );
        final spanDays = _customRange.end.difference(_customRange.start).inDays + 1;
        final prevEnd = _customRange.start.subtract(const Duration(days: 1));
        final prevStart = prevEnd.subtract(Duration(days: spanDays - 1));
        prevStartUtc =
            TimezoneHelper.startOfDayUtcMs(prevStart.toUtc().millisecondsSinceEpoch, tz);
        prevEndUtc =
            TimezoneHelper.endOfDayUtcMs(prevEnd.toUtc().millisecondsSinceEpoch, tz);
        refYear = _customRange.end.year;
        refMonth = _customRange.end.month;
    }

    setState(() {
      _future = service.generateReport(
        messId: controller.selectedMessId,
        startUtcMs: startUtc,
        endUtcMs: endUtc,
        prevStartUtcMs: prevStartUtc,
        prevEndUtcMs: prevEndUtc,
        timezone: tz,
        referenceYear: refYear,
        referenceMonth: refMonth,
      );
    });
  }

  String _periodLabel() {
    return switch (_mode) {
      AnalyticsPeriodMode.monthly => DateFormat('MMMM yyyy').format(_selectedMonth),
      AnalyticsPeriodMode.yearly => 'Year $_selectedYear',
      AnalyticsPeriodMode.custom =>
        '${DateFormat('dd MMM yyyy').format(_customRange.start)} – ${DateFormat('dd MMM yyyy').format(_customRange.end)}',
    };
  }

  void _stepPeriod(int delta) {
    setState(() {
      if (_mode == AnalyticsPeriodMode.monthly) {
        _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month + delta);
      } else if (_mode == AnalyticsPeriodMode.yearly) {
        _selectedYear += delta;
      }
    });
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final prefs = context.watch<PreferencesService>();
    final currencyCode = controller.selectedMess?.currencyCode ?? prefs.defaultCurrency;

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: controller.activeMesses.isEmpty
          ? EmptyState(
              icon: Icons.bar_chart_outlined,
              title: 'No Analytics Yet',
              message: 'Create a mess and record consumption to inspect spending trends.',
              actionLabel: 'Create Mess',
              onAction: () => showMessFormDialog(context),
            )
          : Column(
              children: [
                MessSwitcherBar(
                  onAddMess: () => showMessFormDialog(context),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                  child: Column(
                    children: [
                      SegmentedButton<AnalyticsPeriodMode>(
                        segments: const [
                          ButtonSegment(
                            value: AnalyticsPeriodMode.monthly,
                            label: Text('Monthly'),
                          ),
                          ButtonSegment(
                            value: AnalyticsPeriodMode.yearly,
                            label: Text('Yearly'),
                          ),
                          ButtonSegment(
                            value: AnalyticsPeriodMode.custom,
                            label: Text('Custom'),
                          ),
                        ],
                        selected: {_mode},
                        onSelectionChanged: (s) async {
                          final next = s.first;
                          if (next == AnalyticsPeriodMode.custom) {
                            final picked = await showDateRangePicker(
                              context: context,
                              firstDate: DateTime(2020),
                              lastDate: DateTime.now().add(const Duration(days: 1)),
                              initialDateRange: _customRange,
                            );
                            if (picked != null) {
                              setState(() {
                                _mode = next;
                                _customRange = picked;
                              });
                              _reload();
                            }
                          } else {
                            setState(() => _mode = next);
                            _reload();
                          }
                        },
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (_mode != AnalyticsPeriodMode.custom)
                            IconButton(
                              onPressed: () => _stepPeriod(-1),
                              icon: const Icon(Icons.chevron_left),
                            ),
                          Text(
                            _periodLabel(),
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          if (_mode != AnalyticsPeriodMode.custom)
                            IconButton(
                              onPressed: () => _stepPeriod(1),
                              icon: const Icon(Icons.chevron_right),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: FutureBuilder<AnalyticsReport>(
                    future: _future,
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final r = snapshot.data!;
                      return ListView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                        children: [
                          _SummaryOverviewCard(report: r, currencyCode: currencyCode),
                          const SizedBox(height: 16),
                          _DailyTrendCard(report: r, currencyCode: currencyCode),
                          const SizedBox(height: 16),
                          _MonthlyComparisonCard(report: r, currencyCode: currencyCode),
                          const SizedBox(height: 16),
                          _CategoryBreakdownCard(report: r, currencyCode: currencyCode),
                          const SizedBox(height: 16),
                          _PackageAnalyticsCard(report: r, currencyCode: currencyCode),
                          const SizedBox(height: 16),
                          _ItemBreakdownCard(report: r, currencyCode: currencyCode),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

class _SummaryOverviewCard extends StatelessWidget {
  const _SummaryOverviewCard({
    required this.report,
    required this.currencyCode,
  });

  final AnalyticsReport report;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pct = report.changePercent;
    final cmpLabel = pct == null
        ? 'No previous period records'
        : '${pct >= 0 ? '+' : ''}$pct% vs previous (${CurrencyFormatter.formatPaise(report.previousPeriodTotalPaise, currencyCode: currencyCode)})';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total Expenditure', style: theme.textTheme.labelLarge),
            const SizedBox(height: 4),
            CurrencyText(
              report.totalPaise,
              currencyCode: currencyCode,
              style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              '${report.entryCount} transactions • $cmpLabel',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const Divider(height: 22),
            Row(
              children: [
                Expanded(
                  child: _MiniStat(
                    label: 'Avg / Recorded Day',
                    value: CurrencyFormatter.formatPaise(
                      report.averagePerRecordedDayPaise,
                      currencyCode: currencyCode,
                    ),
                  ),
                ),
                Expanded(
                  child: _MiniStat(
                    label: 'Highest Day',
                    value: report.highestDayKey == null
                        ? '—'
                        : '${CurrencyFormatter.formatPaise(report.highestDayPaise, currencyCode: currencyCode)} (${report.highestDayKey})',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _MiniStat(
                    label: 'Lowest Recorded Day',
                    value: report.lowestDayKey == null
                        ? '—'
                        : '${CurrencyFormatter.formatPaise(report.lowestDayPaise, currencyCode: currencyCode)} (${report.lowestDayKey})',
                  ),
                ),
                Expanded(
                  child: _MiniStat(
                    label: 'Recording Coverage',
                    value:
                        '${report.recordedDayCount} days recorded • ${report.daysWithoutRecords} days no data (${report.daysWithZeroExpenditure} zero-spend)',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(value, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _DailyTrendCard extends StatelessWidget {
  const _DailyTrendCard({required this.report, required this.currencyCode});
  final AnalyticsReport report;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final recordedSpots = report.dailyTrend
        .where((p) => p.hasRecords)
        .map((p) => FlSpot(p.dayNumber.toDouble(), p.totalPaise / 100.0))
        .toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily Expenditure Trend',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              'Points reflect days with recorded entries; unrecorded days are omitted.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: recordedSpots.isEmpty
                  ? const Center(child: Text('No recorded daily data in this period.'))
                  : LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: true, drawVerticalLine: false),
                        borderData: FlBorderData(show: false),
                        titlesData: FlTitlesData(
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 5,
                              getTitlesWidget: (val, _) => Text(
                                '${val.toInt()}',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ),
                          ),
                        ),
                        lineBarsData: [
                          LineChartBarData(
                            spots: recordedSpots,
                            isCurved: false,
                            color: Theme.of(context).colorScheme.primary,
                            barWidth: 2.5,
                            dotData: const FlDotData(show: true),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthlyComparisonCard extends StatelessWidget {
  const _MonthlyComparisonCard({required this.report, required this.currencyCode});
  final AnalyticsReport report;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final points = report.monthlyComparison;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '6-Month Comparison',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: true, drawVerticalLine: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (val, _) {
                          final idx = val.toInt();
                          if (idx < 0 || idx >= points.length) {
                            return const SizedBox.shrink();
                          }
                          return Text(
                            points[idx].label,
                            style: Theme.of(context).textTheme.labelSmall,
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: [
                    for (var i = 0; i < points.length; i++)
                      BarChartGroupData(
                        x: i,
                        barRods: [
                          BarChartRodData(
                            toY: points[i].totalPaise / 100.0,
                            width: 18,
                            borderRadius: BorderRadius.circular(4),
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryBreakdownCard extends StatelessWidget {
  const _CategoryBreakdownCard({required this.report, required this.currencyCode});
  final AnalyticsReport report;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Category Breakdown',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            if (report.categoryRows.isEmpty)
              const Text('No categorized entries in this period.')
            else
              ...report.categoryRows.map((row) {
                final pct = MoneyMath.percentOf(
                  numerator: row.totalPaise,
                  denominator: report.totalPaise,
                );
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${row.categoryName} (${row.entryCount})'),
                          Text(
                            '${CurrencyFormatter.formatPaise(row.totalPaise, currencyCode: currencyCode)} ($pct%)',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: (pct / 100).clamp(0.0, 1.0),
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _PackageAnalyticsCard extends StatelessWidget {
  const _PackageAnalyticsCard({required this.report, required this.currencyCode});
  final AnalyticsReport report;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final mostFreq = report.packageRows.isEmpty ? null : report.packageRows.first;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Meal Package vs Individual Items',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: const Text('Meal Packages Consumed'),
              subtitle: mostFreq == null
                  ? const Text('No packages recorded in this period')
                  : Text('Most frequent: ${mostFreq.packageName} (${mostFreq.entryCount}×)'),
              trailing: CurrencyText(
                report.packageExpenditurePaise,
                currencyCode: currencyCode,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: const Text('Individual / Extra Items'),
              trailing: CurrencyText(
                report.individualExpenditurePaise,
                currencyCode: currencyCode,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemBreakdownCard extends StatelessWidget {
  const _ItemBreakdownCard({required this.report, required this.currencyCode});
  final AnalyticsReport report;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Item-Wise Breakdown',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            if (report.itemRows.isEmpty)
              const Text('No items recorded in this period.')
            else
              ...report.itemRows.map(
                (item) => ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(item.itemName),
                  subtitle: Text(
                    '${MoneyMath.formatQuantityMilli(item.totalQuantityMilli)} ${item.unit} • ${item.entryCount} entries • Avg ${CurrencyFormatter.formatPaise(item.averageUnitPricePaise, currencyCode: currencyCode)}/${item.unit}',
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CurrencyText(
                        item.totalPaise,
                        currencyCode: currencyCode,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '${item.sharePercent}%',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
