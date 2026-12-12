import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:mess_ledger/core/backup/backup_service.dart';
import 'package:mess_ledger/core/backup/export_service.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key});

  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  bool _busy = false;
  DateTime _pdfMonth = DateTime(DateTime.now().year, DateTime.now().month);

  BackupService _backupService() => BackupService(
        context.read<AppDatabase>(),
        context.read<PreferencesService>(),
      );

  ExportService _exportService() => ExportService(context.read<AppDatabase>());

  Future<void> _exportFullBackup({required bool viaSharesheet}) async {
    String? password;
    final encrypt = await _askBackupPasswordDialog();
    if (encrypt == null) return; // cancelled
    password = encrypt.isEmpty ? null : encrypt;

    setState(() => _busy = true);
    try {
      final bytes = await _backupService().exportCompleteBackupBytes(password: password);
      final stamp = DateFormat('yyyyMMdd_HHmm').format(DateTime.now());
      final fileName = 'mess_ledger_backup_$stamp.messledger';
      await _deliverBytes(bytes, fileName, viaSharesheet: viaSharesheet);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<String?> _askBackupPasswordDialog() async {
    var usePassword = false;
    final passCtrl = TextEditingController();
    final confirmCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final res = await showDialog<String?>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: () {
          passCtrl.dispose();
          confirmCtrl.dispose();
        },
        child: StatefulBuilder(
          builder: (ctx, setModalState) => AlertDialog(
            title: const Text('Local Backup Options'),
            content: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Encrypt with password (AES-256-GCM)'),
                    value: usePassword,
                    onChanged: (v) => setModalState(() => usePassword = v),
                  ),
                  if (usePassword) ...[
                    const Text(
                      'Important: Lost backup passwords cannot be recovered by Mess Ledger.',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: passCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Backup Password *'),
                      validator: (v) => (v == null || v.length < 6)
                          ? 'Use at least 6 characters'
                          : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: confirmCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Confirm Password *'),
                      validator: (v) =>
                          v != passCtrl.text ? 'Passwords do not match' : null,
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(null),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () {
                  if (usePassword && !formKey.currentState!.validate()) return;
                  Navigator.of(ctx).pop(usePassword ? passCtrl.text : '');
                },
                child: const Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
    return res;
  }

  Future<void> _restoreBackupFlow() async {
    setState(() => _busy = true);
    try {
      final file = await FilePicker.pickFile(type: FileType.any);
      if (file == null) return;
      final bytes = await file.readAsBytes();

      final service = _backupService();
      final inspected = await service.inspectBackupBytes(bytes);
      if (!mounted) return;

      final m = inspected.manifest;
      final createdStr = TimezoneHelper.formatDateTime(m.createdAtUtc, m.defaultTimezone);
      final passCtrl = TextEditingController();
      final formKey = GlobalKey<FormState>();

      final enteredPassword = await showDialog<String>(
        context: context,
        builder: (ctx) => ManagedDialogScope(
          onDispose: passCtrl.dispose,
          child: AlertDialog(
            title: const Text('Restore Local Backup'),
            content: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Created: $createdStr'),
                    Text('Backup v${m.backupVersion} • Schema v${m.dbSchemaVersion}'),
                    Text('Encrypted: ${m.encrypted ? 'Yes (AES-256-GCM)' : 'No'}'),
                    const SizedBox(height: 8),
                    Text(
                      'Messes: ${m.counts['messes'] ?? 0} • Items: ${m.counts['menu_items'] ?? 0} • Transactions: ${m.counts['consumption_transactions'] ?? 0} • Bills: ${m.counts['bill_reconciliations'] ?? 0}',
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'An automatic local safety backup of your current data will be saved before restoring.',
                    ),
                    if (m.encrypted) ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: passCtrl,
                        obscureText: true,
                        decoration: const InputDecoration(labelText: 'Backup Password *'),
                        validator: (v) =>
                            (v == null || v.isEmpty) ? 'Password required' : null,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(null),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.of(ctx).pop(passCtrl.text);
                  }
                },
                child: const Text('Restore Now'),
              ),
            ],
          ),
        ),
      );

      if (enteredPassword == null || !mounted) return;

      final safetyPath = await service.restoreBackup(
        inspected,
        password: m.encrypted ? enteredPassword : null,
      );
      if (!mounted) return;
      await context.read<MessController>().refreshNow();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            safetyPath == null
                ? 'Backup restored cleanly.'
                : 'Backup restored. Safety backup saved locally.',
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportCsv(Future<String> Function() generator, String fileName) async {
    setState(() => _busy = true);
    try {
      final csv = await generator();
      await _deliverBytes(
        ExportService.utf8WithBom(csv),
        fileName,
        viaSharesheet: false,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportMonthlyPdf({required bool viaSharesheet}) async {
    setState(() => _busy = true);
    try {
      final controller = context.read<MessController>();
      final prefs = context.read<PreferencesService>();
      final mess = controller.selectedMess;
      final bytes = await _exportService().exportMonthlyPdfReport(
        messId: mess?.id,
        year: _pdfMonth.year,
        month: _pdfMonth.month,
        timezone: mess?.timezone ?? prefs.defaultTimezone,
        currencyCode: mess?.currencyCode ?? prefs.defaultCurrency,
      );
      final ym = DateFormat('yyyy_MM').format(_pdfMonth);
      await _deliverBytes(
        bytes,
        'mess_ledger_report_$ym.pdf',
        viaSharesheet: viaSharesheet,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deliverBytes(
    Uint8List bytes,
    String fileName, {
    required bool viaSharesheet,
  }) async {
    if (viaSharesheet) {
      final tempDir = await getTemporaryDirectory();
      final path = p.join(tempDir.path, fileName);
      await File(path).writeAsBytes(bytes, flush: true);
      await SharePlus.instance.share(
        ShareParams(files: [XFile(path)], subject: fileName),
      );
    } else {
      final savedPath = await FilePicker.saveFile(
        dialogTitle: 'Save $fileName',
        fileName: fileName,
        bytes: bytes,
      );
      if (savedPath != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Saved to $savedPath')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final selectedMess = controller.selectedMess ?? controller.activeMesses.firstOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Local Backup & Exports')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.35),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'All backups stay strictly on your device or user-selected local storage via Android Storage Access Framework. Mess Ledger never uploads data to any cloud or server.',
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Complete Database Backup (.messledger)',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton.icon(
                    onPressed: _busy ? null : () => _exportFullBackup(viaSharesheet: false),
                    icon: const Icon(Icons.save_alt),
                    label: const Text('Save Complete Backup (.messledger)'),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed:
                              _busy ? null : () => _exportFullBackup(viaSharesheet: true),
                          icon: const Icon(Icons.share_outlined),
                          label: const Text('Share Backup'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _busy ? null : _restoreBackupFlow,
                          icon: const Icon(Icons.restore),
                          label: const Text('Restore Backup'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Monthly PDF Report',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () => setState(
                          () => _pdfMonth = DateTime(_pdfMonth.year, _pdfMonth.month - 1),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          '${DateFormat('MMMM yyyy').format(_pdfMonth)} (${controller.selectedMess?.name ?? 'All Messes'})',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: () => setState(
                          () => _pdfMonth = DateTime(_pdfMonth.year, _pdfMonth.month + 1),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed:
                              _busy ? null : () => _exportMonthlyPdf(viaSharesheet: false),
                          icon: const Icon(Icons.picture_as_pdf_outlined),
                          label: const Text('Save PDF'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed:
                              _busy ? null : () => _exportMonthlyPdf(viaSharesheet: true),
                          icon: const Icon(Icons.share_outlined),
                          label: const Text('Share PDF'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'CSV Exports',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.table_chart_outlined),
                  title: const Text('Export Transactions CSV'),
                  subtitle: Text(
                    controller.selectedMess?.name ?? 'All Messes',
                  ),
                  onTap: _busy
                      ? null
                      : () => _exportCsv(
                            () => _exportService().exportTransactionsCsv(
                              messId: controller.selectedMessId,
                            ),
                            'mess_ledger_transactions.csv',
                          ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.restaurant_menu_outlined),
                  title: const Text('Export Menu CSV'),
                  subtitle: Text(selectedMess?.name ?? 'Select a mess first'),
                  enabled: selectedMess != null,
                  onTap: _busy || selectedMess == null
                      ? null
                      : () => _exportCsv(
                            () => _exportService().exportMenuCsv(selectedMess.id),
                            'mess_ledger_menu.csv',
                          ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.history_toggle_off),
                  title: const Text('Export Price History CSV'),
                  subtitle: Text(selectedMess?.name ?? 'Select a mess first'),
                  enabled: selectedMess != null,
                  onTap: _busy || selectedMess == null
                      ? null
                      : () => _exportCsv(
                            () => _exportService().exportPriceHistoryCsv(selectedMess.id),
                            'mess_ledger_price_history.csv',
                          ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
