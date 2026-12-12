import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/reconciliation_dao.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/core/widgets/currency_text.dart';
import 'package:mess_ledger/core/widgets/empty_state.dart';
import 'package:mess_ledger/core/widgets/mess_switcher_bar.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_form_dialog.dart';
import 'package:provider/provider.dart';

class ReconciliationScreen extends StatefulWidget {
  const ReconciliationScreen({super.key});

  @override
  State<ReconciliationScreen> createState() => _ReconciliationScreenState();
}

class _ReconciliationScreenState extends State<ReconciliationScreen> {
  Future<_ReconSnapshot>? _future;
  String? _loadedMessId;
  int _loadedDataVersion = -1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = context.watch<MessController>();
    final mess = controller.selectedMess ?? controller.activeMesses.firstOrNull;
    if (mess != null &&
        (_future == null ||
            _loadedMessId != mess.id ||
            _loadedDataVersion != controller.dataVersion)) {
      _loadedMessId = mess.id;
      _loadedDataVersion = controller.dataVersion;
      _future = _load(mess.id);
    }
  }

  Future<_ReconSnapshot> _load(String messId) async {
    final db = context.read<AppDatabase>();
    final items = await db.reconciliationDao.getReconciliationsForMess(messId);
    final unlinked = await db.reconciliationDao.getUnlinkedPayments(messId);
    return _ReconSnapshot(reconciliations: items, unlinkedPayments: unlinked);
  }

  void _refresh() {
    context.read<MessController>().notifyDataChanged();
  }

  Future<void> _addBillDialog(Mess mess) async {
    final formKey = GlobalKey<FormState>();
    final amountCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    final now = DateTime.now();
    var periodRange = DateTimeRange(
      start: DateTime(now.year, now.month, 1),
      end: DateTime(now.year, now.month + 1, 0),
    );
    var billDate = now;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: () {
          amountCtrl.dispose();
          notesCtrl.dispose();
        },
        child: StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: Text('Add Mess Bill (${mess.name})'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Billing Period'),
                    subtitle: Text(
                      '${TimezoneHelper.formatDate(periodRange.start.toUtc().millisecondsSinceEpoch, mess.timezone)} – ${TimezoneHelper.formatDate(periodRange.end.toUtc().millisecondsSinceEpoch, mess.timezone)}',
                    ),
                    trailing: TextButton(
                      onPressed: () async {
                        final picked = await showDateRangePicker(
                          context: ctx,
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now().add(const Duration(days: 30)),
                          initialDateRange: periodRange,
                        );
                        if (picked != null) setState(() => periodRange = picked);
                      },
                      child: const Text('Change'),
                    ),
                  ),
                  TextFormField(
                    controller: amountCtrl,
                    decoration: InputDecoration(
                      labelText: 'Mess-Demanded Bill Amount (${mess.currencyCode}) *',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    validator: (v) {
                      try {
                        MoneyMath.parseMoneyToPaise(v ?? '');
                        return null;
                      } catch (e) {
                        return e.toString();
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Bill Date'),
                    subtitle: Text(
                      TimezoneHelper.formatDate(
                        billDate.toUtc().millisecondsSinceEpoch,
                        mess.timezone,
                      ),
                    ),
                    trailing: TextButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: billDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now().add(const Duration(days: 30)),
                        );
                        if (picked != null) setState(() => billDate = picked);
                      },
                      child: const Text('Change'),
                    ),
                  ),
                  TextFormField(
                    controller: notesCtrl,
                    decoration: const InputDecoration(labelText: 'Notes (optional)'),
                    maxLines: 2,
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
                final db = context.read<AppDatabase>();
                await db.reconciliationDao.createReconciliation(
                  messId: mess.id,
                  billingPeriodStartUtc: TimezoneHelper.startOfDayUtcMs(
                    periodRange.start.toUtc().millisecondsSinceEpoch,
                    mess.timezone,
                  ),
                  billingPeriodEndUtc: TimezoneHelper.endOfDayUtcMs(
                    periodRange.end.toUtc().millisecondsSinceEpoch,
                    mess.timezone,
                  ),
                  reportedAmountPaise: MoneyMath.parseMoneyToPaise(amountCtrl.text),
                  billDateUtc: billDate.toUtc().millisecondsSinceEpoch,
                  notes: notesCtrl.text,
                );
                if (ctx.mounted) Navigator.of(ctx).pop(true);
              },
              child: const Text('Save Bill'),
            ),
          ],
        ),
        ),
      ),
    );
    if (saved == true) {
      _refresh();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Mess bill saved and reconciled.')),
        );
      }
    }
  }

  Future<void> _recordPaymentDialog(Mess mess, {BillReconciliation? bill}) async {
    final formKey = GlobalKey<FormState>();
    final amountCtrl = TextEditingController();
    final refCtrl = TextEditingController();
    var method = 'UPI';
    var paidDate = DateTime.now();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: () {
          amountCtrl.dispose();
          refCtrl.dispose();
        },
        child: StatefulBuilder(
          builder: (ctx, setState) => AlertDialog(
            title: const Text('Record Mess Payment'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Payments settle mess bills and are tracked separately from meal expenditure.',
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: amountCtrl,
                    decoration: InputDecoration(
                      labelText: 'Amount Paid (${mess.currencyCode}) *',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    validator: (v) {
                      try {
                        final p = MoneyMath.parseMoneyToPaise(v ?? '');
                        return p <= 0 ? 'Must be greater than 0' : null;
                      } catch (e) {
                        return e.toString();
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: method,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Payment Method'),
                    items: const ['UPI', 'Cash', 'Bank Transfer', 'Card', 'Other']
                        .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => method = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Payment Date'),
                    subtitle: Text(
                      TimezoneHelper.formatDate(
                        paidDate.toUtc().millisecondsSinceEpoch,
                        mess.timezone,
                      ),
                    ),
                    trailing: TextButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: paidDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now().add(const Duration(days: 7)),
                        );
                        if (picked != null) setState(() => paidDate = picked);
                      },
                      child: const Text('Change'),
                    ),
                  ),
                  TextFormField(
                    controller: refCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Receipt / Reference Note',
                    ),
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
                await context.read<AppDatabase>().reconciliationDao.recordPayment(
                      messId: mess.id,
                      reconciliationId: bill?.id,
                      amountPaise: MoneyMath.parseMoneyToPaise(amountCtrl.text),
                      paidAtUtc: paidDate.toUtc().millisecondsSinceEpoch,
                      paymentMethod: method,
                      referenceNote: refCtrl.text,
                    );
                if (ctx.mounted) Navigator.of(ctx).pop(true);
              },
              child: const Text('Save Payment'),
            ),
          ],
        ),
        ),
      ),
    );
    if (saved == true) {
      _refresh();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Payment recorded.')),
        );
      }
    }
  }

  Future<void> _showUnderlyingTransactions(Mess mess, BillReconciliation recon) async {
    final txs = await context.read<AppDatabase>().consumptionDao.getActiveTransactionsForPeriod(
          messId: mess.id,
          startUtcMs: recon.billingPeriodStartUtc,
          endUtcMs: recon.billingPeriodEndUtc,
        );
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.65,
        builder: (ctx, scrollCtrl) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Period Entries (${txs.length})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CurrencyText(
                    txs.fold<int>(0, (s, t) => s + t.totalPricePaise),
                    currencyCode: mess.currencyCode,
                    style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: txs.isEmpty
                  ? const Center(child: Text('No recorded consumption entries in this period.'))
                  : ListView.separated(
                      controller: scrollCtrl,
                      itemCount: txs.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (ctx, index) {
                        final tx = txs[index];
                        return ListTile(
                          title: Text(
                            '${tx.itemNameSnapshot} × ${MoneyMath.formatQuantityMilli(tx.quantityMilli)}',
                          ),
                          subtitle: Text(
                            TimezoneHelper.formatDateTime(tx.consumedAtUtc, tx.localTimezone),
                          ),
                          trailing: CurrencyText(
                            tx.totalPricePaise,
                            currencyCode: mess.currencyCode,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final mess = controller.selectedMess ?? controller.activeMesses.firstOrNull;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bill Reconciliation'),
        actions: [
          if (mess != null)
            IconButton(
              tooltip: 'Record Standalone Payment',
              icon: const Icon(Icons.payments_outlined),
              onPressed: () => _recordPaymentDialog(mess),
            ),
        ],
      ),
      floatingActionButton: mess == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _addBillDialog(mess),
              icon: const Icon(Icons.add),
              label: const Text('Add Mess Bill'),
            ),
      body: mess == null
          ? EmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'No Mess Selected',
              message: 'Create a mess first to reconcile bills against recorded consumption.',
              actionLabel: 'Create Mess',
              onAction: () => showMessFormDialog(context),
            )
          : Column(
              children: [
                MessSwitcherBar(
                  includeAllOption: false,
                  onAddMess: () => showMessFormDialog(context),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                  child: Card(
                    color: Theme.of(context)
                        .colorScheme
                        .secondaryContainer
                        .withValues(alpha: 0.35),
                    child: const Padding(
                      padding: EdgeInsets.all(12),
                      child: Text(
                        'Verification accuracy depends on keeping menu prices updated and recording your actual consumption. Differences may reflect unrecorded meals, guest entries, or mess surcharges.',
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: FutureBuilder<_ReconSnapshot>(
                    future: _future,
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final data = snapshot.data!;
                      if (data.reconciliations.isEmpty && data.unlinkedPayments.isEmpty) {
                        return EmptyState(
                          icon: Icons.fact_check_outlined,
                          title: 'No Mess Bills Recorded',
                          message:
                              'Enter the monthly bill demanded by ${mess.name} to compare it against your recorded consumption.',
                          actionLabel: 'Add Mess Bill',
                          onAction: () => _addBillDialog(mess),
                        );
                      }
                      return ListView(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                        children: [
                          ...data.reconciliations.map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _ReconciliationCard(
                                mess: mess,
                                item: item,
                                onInspectEntries: () =>
                                    _showUnderlyingTransactions(mess, item.reconciliation),
                                onAddPayment: () => _recordPaymentDialog(
                                  mess,
                                  bill: item.reconciliation,
                                ),
                                onRefreshConsumption: () async {
                                  await context
                                      .read<AppDatabase>()
                                      .reconciliationDao
                                      .refreshRecordedAmount(item.reconciliation.id);
                                  _refresh();
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Recalculated from current ledger.'),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          ),
                          if (data.unlinkedPayments.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              'Unlinked Payments',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            Card(
                              child: Column(
                                children: [
                                  for (var i = 0; i < data.unlinkedPayments.length; i++) ...[
                                    if (i > 0) const Divider(height: 1),
                                    ListTile(
                                      title: CurrencyText(
                                        data.unlinkedPayments[i].amountPaise,
                                        currencyCode: mess.currencyCode,
                                      ),
                                      subtitle: Text(
                                        '${data.unlinkedPayments[i].paymentMethod} • ${TimezoneHelper.formatDate(data.unlinkedPayments[i].paidAtUtc, mess.timezone)}',
                                      ),
                                      trailing: Text(data.unlinkedPayments[i].referenceNote),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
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

class _ReconciliationCard extends StatelessWidget {
  const _ReconciliationCard({
    required this.mess,
    required this.item,
    required this.onInspectEntries,
    required this.onAddPayment,
    required this.onRefreshConsumption,
  });

  final Mess mess;
  final ReconciliationWithPayments item;
  final VoidCallback onInspectEntries;
  final VoidCallback onAddPayment;
  final VoidCallback onRefreshConsumption;

  @override
  Widget build(BuildContext context) {
    final recon = item.reconciliation;
    final theme = Theme.of(context);
    final period =
        '${TimezoneHelper.formatDate(recon.billingPeriodStartUtc, mess.timezone)} – ${TimezoneHelper.formatDate(recon.billingPeriodEndUtc, mess.timezone)}';
    final diff = recon.differencePaise;
    final diffDescription = diff == 0
        ? 'Matches recorded consumption'
        : (diff > 0
            ? 'Amount above recorded consumption'
            : 'Amount below recorded consumption');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    period,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  tooltip: 'Recalculate from current ledger',
                  icon: const Icon(Icons.refresh, size: 18),
                  onPressed: onRefreshConsumption,
                ),
              ],
            ),
            const SizedBox(height: 8),
            _AmountLine(
              label: 'Mess-reported bill',
              paise: recon.reportedAmountPaise,
              currencyCode: mess.currencyCode,
            ),
            _AmountLine(
              label: 'Personal recorded consumption',
              paise: recon.recordedConsumptionAmountPaise,
              currencyCode: mess.currencyCode,
            ),
            const Divider(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    diffDescription,
                    style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                CurrencyText(
                  diff.abs(),
                  currencyCode: mess.currencyCode,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: diff == 0
                        ? theme.colorScheme.primary
                        : theme.colorScheme.secondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _AmountLine(
              label: 'Total paid',
              paise: item.totalPaidPaise,
              currencyCode: mess.currencyCode,
            ),
            _AmountLine(
              label: 'Outstanding bill balance',
              paise: item.outstandingPaise,
              currencyCode: mess.currencyCode,
            ),
            if (recon.notes.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(recon.notes, style: theme.textTheme.bodySmall),
            ],
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: onInspectEntries,
                  icon: const Icon(Icons.list_alt, size: 18),
                  label: const Text('Inspect Entries'),
                ),
                FilledButton.tonalIcon(
                  onPressed: onAddPayment,
                  icon: const Icon(Icons.payments_outlined, size: 18),
                  label: const Text('Record Payment'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountLine extends StatelessWidget {
  const _AmountLine({
    required this.label,
    required this.paise,
    required this.currencyCode,
  });

  final String label;
  final int paise;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          CurrencyText(
            paise,
            currencyCode: currencyCode,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _ReconSnapshot {
  const _ReconSnapshot({
    required this.reconciliations,
    required this.unlinkedPayments,
  });

  final List<ReconciliationWithPayments> reconciliations;
  final List<BillPayment> unlinkedPayments;
}
