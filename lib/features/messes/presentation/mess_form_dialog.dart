import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/formatters/currency_formatter.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

Future<Mess?> showMessFormDialog(BuildContext context, {Mess? existing}) {
  return showDialog<Mess>(
    context: context,
    builder: (_) => _MessFormDialog(existing: existing),
  );
}

class _MessFormDialog extends StatefulWidget {
  const _MessFormDialog({this.existing});

  final Mess? existing;

  @override
  State<_MessFormDialog> createState() => _MessFormDialogState();
}

class _MessFormDialogState extends State<_MessFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _creatorCtrl;
  late final TextEditingController _notesCtrl;
  late String _currencyCode;
  late String _timezone;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final prefs = context.read<PreferencesService>();
    final existing = widget.existing;
    _nameCtrl = TextEditingController(text: existing?.name ?? '');
    _descCtrl = TextEditingController(text: existing?.description ?? '');
    _locationCtrl = TextEditingController(text: existing?.location ?? '');
    _creatorCtrl = TextEditingController(
      text: existing?.creatorLabel ?? prefs.creatorLabel,
    );
    _notesCtrl = TextEditingController(text: existing?.notes ?? '');
    _currencyCode = existing?.currencyCode ?? prefs.defaultCurrency;
    _timezone = existing?.timezone ?? prefs.defaultTimezone;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _locationCtrl.dispose();
    _creatorCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final controller = context.read<MessController>();
      final db = context.read<AppDatabase>();
      final existing = widget.existing;
      if (existing == null) {
        final created = await controller.createMess(
          name: _nameCtrl.text,
          description: _descCtrl.text,
          location: _locationCtrl.text,
          currencyCode: _currencyCode,
          timezone: _timezone,
          notes: _notesCtrl.text,
          creatorLabel: _creatorCtrl.text,
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Created mess "${created.name}".')),
          );
          Navigator.of(context).pop(created);
        }
      } else {
        var confirmCurrency = false;
        if (existing.currencyCode != _currencyCode &&
            await db.messDao.hasFinancialRecords(existing.id)) {
          if (!mounted) return;
          confirmCurrency = await showConfirmDialog(
            context,
            title: 'Change Mess Currency?',
            message:
                'Existing transactions will keep their original numeric minor-unit amounts without automatic exchange-rate conversion. Continue?',
            confirmLabel: 'Change Currency',
          );
          if (!confirmCurrency) {
            setState(() => _saving = false);
            return;
          }
        }
        await controller.updateMess(
          id: existing.id,
          name: _nameCtrl.text,
          description: _descCtrl.text,
          location: _locationCtrl.text,
          currencyCode: _currencyCode,
          timezone: _timezone,
          notes: _notesCtrl.text,
          creatorLabel: _creatorCtrl.text,
          confirmCurrencyChange: confirmCurrency,
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Updated mess "${_nameCtrl.text.trim()}".')),
          );
          Navigator.of(context).pop(existing);
        }
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencies = CurrencyFormatter.supportedCurrencies.values.toList();
    final timezones = TimezoneHelper.commonTimezones();
    if (!timezones.contains(_timezone)) {
      timezones.add(_timezone);
    }

    return AlertDialog(
      title: Text(widget.existing == null ? 'Create Mess' : 'Edit Mess'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_error != null) ...[
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                const SizedBox(height: 12),
              ],
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Mess Name *',
                  hintText: 'e.g. Bhabha Hostel Mess',
                ),
                textCapitalization: TextCapitalization.words,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Mess name is required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _locationCtrl,
                decoration: const InputDecoration(
                  labelText: 'Location / Hostel',
                  hintText: 'e.g. North Campus Block B',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 2,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _currencyCode,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Currency'),
                items: currencies
                    .map(
                      (c) => DropdownMenuItem(
                        value: c.code,
                        child: Text('${c.code} (${c.symbol.trim()}) - ${c.name}'),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _currencyCode = v);
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _timezone,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Timezone'),
                items: timezones
                    .map((tz) => DropdownMenuItem(value: tz, child: Text(tz)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _timezone = v);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _creatorCtrl,
                decoration: const InputDecoration(
                  labelText: 'Creator Label (shown on shared menus)',
                  hintText: 'Optional name or hostel wing',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesCtrl,
                decoration: const InputDecoration(labelText: 'Notes'),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: Text(_saving ? 'Saving...' : 'Save'),
        ),
      ],
    );
  }
}
