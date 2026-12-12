import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/core/widgets/currency_text.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

Future<void> showTransactionDetailSheet(
  BuildContext context, {
  required ConsumptionTransaction transaction,
  required String messName,
  required String currencyCode,
  required VoidCallback onChanged,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _TransactionDetailSheet(
      tx: transaction,
      messName: messName,
      currencyCode: currencyCode,
      onChanged: onChanged,
    ),
  );
}

class _TransactionDetailSheet extends StatelessWidget {
  const _TransactionDetailSheet({
    required this.tx,
    required this.messName,
    required this.currencyCode,
    required this.onChanged,
  });

  final ConsumptionTransaction tx;
  final String messName;
  final String currencyCode;
  final VoidCallback onChanged;

  Future<void> _voidEntry(BuildContext context) async {
    final reasonCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: reasonCtrl.dispose,
        child: AlertDialog(
          title: const Text('Void Transaction'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Voiding preserves the historical record in the audit trail while excluding it from expenditure totals.',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: reasonCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Reason *',
                    hintText: 'e.g. Duplicate entry or wrong day',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Reason required' : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (formKey.currentState!.validate()) Navigator.of(ctx).pop(true);
              },
              child: const Text('Void Entry'),
            ),
          ],
        ),
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<AppDatabase>().consumptionDao.voidTransaction(
            transactionId: tx.id,
            reason: reasonCtrl.text,
          );
      if (context.mounted) {
        Navigator.of(context).pop();
        context.read<MessController>().notifyDataChanged();
        onChanged();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Transaction voided.')),
        );
      }
    }
  }

  Future<void> _correctEntry(BuildContext context) async {
    final db = context.read<AppDatabase>();
    final sessions = await db.consumptionDao.getMealSessions();
    if (!context.mounted) return;

    final qtyCtrl = TextEditingController(
      text: MoneyMath.formatQuantityMilli(tx.quantityMilli),
    );
    final priceCtrl = TextEditingController(
      text: MoneyMath.formatEditablePaise(tx.unitPricePaise),
    );
    final notesCtrl = TextEditingController(text: tx.notes);
    final reasonCtrl = TextEditingController();
    var selectedSessionId = tx.mealSessionId;
    var selectedDate =
        DateTime.fromMillisecondsSinceEpoch(tx.consumedAtUtc, isUtc: true).toLocal();
    final formKey = GlobalKey<FormState>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: () {
          qtyCtrl.dispose();
          priceCtrl.dispose();
          notesCtrl.dispose();
          reasonCtrl.dispose();
        },
        child: StatefulBuilder(
          builder: (ctx, setState) {
            return AlertDialog(
              title: const Text('Correct Transaction'),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Creates a new replacement entry and marks this original entry as Corrected in the audit log.',
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: qtyCtrl,
                        decoration: InputDecoration(
                          labelText: 'Quantity (${tx.unitSnapshot}) *',
                        ),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        validator: (v) {
                          try {
                            MoneyMath.parseQuantityToMilli(v ?? '');
                            return null;
                          } catch (e) {
                            return e.toString();
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: priceCtrl,
                        decoration: InputDecoration(
                          labelText: 'Unit Price ($currencyCode) *',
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
                        title: const Text('Consumed Date & Time'),
                        subtitle: Text(
                          TimezoneHelper.formatDateTime(
                            selectedDate.toUtc().millisecondsSinceEpoch,
                            tx.localTimezone,
                          ),
                        ),
                        trailing: TextButton(
                          onPressed: () async {
                            final d = await showDatePicker(
                              context: ctx,
                              initialDate: selectedDate,
                              firstDate: DateTime(2020),
                              lastDate: DateTime.now().add(const Duration(days: 1)),
                            );
                            if (d == null || !ctx.mounted) return;
                            final t = await showTimePicker(
                              context: ctx,
                              initialTime: TimeOfDay.fromDateTime(selectedDate),
                            );
                            if (t == null) return;
                            setState(() {
                              selectedDate = DateTime(d.year, d.month, d.day, t.hour, t.minute);
                            });
                          },
                          child: const Text('Edit'),
                        ),
                      ),
                      DropdownButtonFormField<String?>(
                        initialValue: selectedSessionId,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Meal Session'),
                        items: [
                          const DropdownMenuItem<String?>(
                            value: null,
                            child: Text('None'),
                          ),
                          ...sessions.map(
                            (s) => DropdownMenuItem<String?>(
                              value: s.id,
                              child: Text(s.name),
                            ),
                          ),
                        ],
                        onChanged: (v) => setState(() => selectedSessionId = v),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: notesCtrl,
                        decoration: const InputDecoration(labelText: 'Notes'),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: reasonCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Correction Reason *',
                          hintText: 'e.g. Adjusted chapati count',
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Reason required' : null,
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
                  onPressed: () {
                    if (formKey.currentState!.validate()) Navigator.of(ctx).pop(true);
                  },
                  child: const Text('Save Correction'),
                ),
              ],
            );
          },
        ),
      ),
    );

    if (confirmed == true && context.mounted) {
      await db.consumptionDao.correctTransaction(
        originalTransactionId: tx.id,
        newQuantityMilli: MoneyMath.parseQuantityToMilli(qtyCtrl.text),
        newUnitPricePaise: MoneyMath.parseMoneyToPaise(priceCtrl.text),
        newConsumedAtUtc: selectedDate.toUtc().millisecondsSinceEpoch,
        newMealSessionId: selectedSessionId,
        newNotes: notesCtrl.text.trim(),
        reason: reasonCtrl.text,
      );
      if (context.mounted) {
        Navigator.of(context).pop();
        context.read<MessController>().notifyDataChanged();
        onChanged();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Correction saved to ledger.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();
    final prefs = context.watch<PreferencesService>();
    final status = TransactionStatus.fromDb(tx.transactionStatus);
    final priceSource = PriceSource.fromDb(tx.priceSource);
    final theme = Theme.of(context);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.65,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) => ListView(
        controller: scrollController,
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  tx.itemNameSnapshot,
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Chip(label: Text(status.label)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '$messName • ${tx.categoryNameSnapshot}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('Total'),
                  trailing: CurrencyText(
                    tx.totalPricePaise,
                    currencyCode: currencyCode,
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Quantity & Unit Price'),
                  trailing: Text(
                    '${MoneyMath.formatQuantityMilli(tx.quantityMilli)} ${tx.unitSnapshot}',
                  ),
                  subtitle: CurrencyText(
                    tx.unitPricePaise,
                    currencyCode: currencyCode,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Consumed At'),
                  trailing: Text(
                    TimezoneHelper.formatDateTime(
                      tx.consumedAtUtc,
                      tx.localTimezone,
                      datePattern: prefs.dateFormat,
                      use24Hour: prefs.use24Hour,
                    ),
                  ),
                ),
                if (tx.mealSessionNameSnapshot != null) ...[
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Meal Session'),
                    trailing: Text(tx.mealSessionNameSnapshot!),
                  ),
                ],
                const Divider(height: 1),
                ListTile(
                  title: const Text('Price Source'),
                  subtitle: Text('${priceSource.label} (Rev ${tx.priceRevision})'),
                ),
                if (tx.notes.isNotEmpty) ...[
                  const Divider(height: 1),
                  ListTile(title: const Text('Notes'), subtitle: Text(tx.notes)),
                ],
                if (tx.correctionReason != null && tx.correctionReason!.isNotEmpty) ...[
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Correction / Void Reason'),
                    subtitle: Text(tx.correctionReason!),
                  ),
                ],
              ],
            ),
          ),
          if (tx.transactionType == TransactionType.mealPackage.dbValue) ...[
            const SizedBox(height: 16),
            Text(
              'Included Package Items (Snapshot)',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            FutureBuilder<List<PackageConsumptionComponent>>(
              future: db.consumptionDao.getPackageComponentsForTransaction(tx.id),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const SizedBox.shrink();
                final comps = snapshot.data!;
                return Card(
                  child: Column(
                    children: [
                      for (var i = 0; i < comps.length; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        ListTile(
                          dense: true,
                          title: Text(comps[i].itemNameSnapshot),
                          trailing: Text(
                            '${MoneyMath.formatQuantityMilli(comps[i].quantityMilli)} ${comps[i].unitSnapshot}',
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ],
          if (status == TransactionStatus.active) ...[
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _correctEntry(context),
                    icon: const Icon(Icons.edit_note),
                    label: const Text('Correct Entry'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                    ),
                    onPressed: () => _voidEntry(context),
                    icon: const Icon(Icons.block),
                    label: const Text('Void Entry'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
