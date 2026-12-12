import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/security/signing_service.dart';
import 'package:mess_ledger/core/sharing/menu_sharing_service.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/sharing/presentation/qr_scanner_screen.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

class SharingScreen extends StatefulWidget {
  const SharingScreen({super.key, this.initialMessId});

  final String? initialMessId;

  @override
  State<SharingScreen> createState() => _SharingScreenState();
}

class _SharingScreenState extends State<SharingScreen> {
  String? _selectedMessId;
  bool _signExports = true;
  bool _busy = false;
  String? _fingerprint;

  @override
  void initState() {
    super.initState();
    _loadFingerprint();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = context.read<MessController>();
    _selectedMessId ??= widget.initialMessId ??
        controller.selectedMessId ??
        controller.activeMesses.firstOrNull?.id;
  }

  Future<void> _loadFingerprint() async {
    final fp = await context.read<SigningService>().getCreatorFingerprint();
    if (mounted) setState(() => _fingerprint = fp);
  }

  MenuSharingService _service() => MenuSharingService(
        context.read<AppDatabase>(),
        context.read<SigningService>(),
      );

  String _safeFileName(String messName, int rev) {
    final slug = messName
        .trim()
        .replaceAll(RegExp(r'[^a-zA-Z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return '${slug.isEmpty ? 'Mess_Menu' : slug}_rev$rev.messmenu';
  }

  Future<void> _shareViaSharesheet(Mess mess) async {
    setState(() => _busy = true);
    try {
      final bytes = await _service().exportMessMenuBytes(
        mess.id,
        signWithCreatorKey: _signExports,
      );
      final tempDir = await getTemporaryDirectory();
      final filePath = p.join(
        tempDir.path,
        _safeFileName(mess.name, mess.sourceRevision),
      );
      await File(filePath).writeAsBytes(bytes, flush: true);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(filePath, mimeType: 'application/octet-stream')],
          subject: '${mess.name} Menu (Revision ${mess.sourceRevision})',
          text:
              'Offline Mess Ledger menu package (${mess.name}, Rev ${mess.sourceRevision}). Open Mess Ledger -> Share / Import -> Import File.',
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

  Future<void> _saveToDevice(Mess mess) async {
    setState(() => _busy = true);
    try {
      final bytes = await _service().exportMessMenuBytes(
        mess.id,
        signWithCreatorKey: _signExports,
      );
      final savedPath = await FilePicker.saveFile(
        dialogTitle: 'Save .messmenu file',
        fileName: _safeFileName(mess.name, mess.sourceRevision),
        bytes: bytes,
      );
      if (savedPath != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Saved menu package to $savedPath')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _showQrDialog(Mess mess) async {
    setState(() => _busy = true);
    try {
      final qrData = await _service().tryExportQrPayload(mess.id);
      if (!mounted) return;
      if (qrData == null) {
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Menu Too Large for QR Code'),
            content: const Text(
              'This menu contains too many items/prices to fit reliably in a single offline QR code. Use "Share .messmenu" or "Save .messmenu File" instead.',
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        return;
      }

      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('${mess.name} (Rev ${mess.sourceRevision})'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(12),
                  child: QrImageView(
                    data: qrData,
                    version: QrVersions.auto,
                    size: 240,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Contains actual offline menu data only (no personal consumption records). Recipients scan via Import -> Scan Menu QR Code.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importFromFile() async {
    setState(() => _busy = true);
    try {
      final file = await FilePicker.pickFile(type: FileType.any);
      if (file == null) return;
      final bytes = await file.readAsBytes();
      final parsed = await _service().parseUntrustedInputBytes(bytes);
      await _previewAndCommitImport(parsed);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importFromQr() async {
    final scanned = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const QrScannerScreen()),
    );
    if (scanned == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final parsed = await _service().parseQrString(scanned);
      await _previewAndCommitImport(parsed);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importFromJsonPaste() async {
    final ctrl = TextEditingController();
    final raw = await showDialog<String>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: ctrl.dispose,
        child: AlertDialog(
          title: const Text('Paste Menu JSON / QR Payload'),
          content: TextField(
            controller: ctrl,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: 'Paste JSON bundle or MLM1:... string',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(ctrl.text),
              child: const Text('Preview'),
            ),
          ],
        ),
      ),
    );
    if (raw == null || raw.trim().isEmpty || !mounted) return;
    setState(() => _busy = true);
    try {
      final trimmed = raw.trim();
      final parsed = trimmed.startsWith(MenuSharingService.qrPrefix)
          ? await _service().parseQrString(trimmed)
          : await _service().parseUntrustedInputBytes(utf8.encode(trimmed));
      await _previewAndCommitImport(parsed);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _previewAndCommitImport(ParsedMenuPackage parsed) async {
    final preview = await _service().buildImportPreview(parsed);
    if (!mounted) return;
    final m = parsed.manifest;
    final exportedStr = TimezoneHelper.formatDateTime(m.exportedAtUtc, m.timezone);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(preview.isUpdate ? 'Review Menu Update' : 'Import Shared Menu'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  m.messName,
                  style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text('Revision: ${m.menuRevision} • Currency: ${m.currencyCode}'),
                Text('Timezone: ${m.timezone}'),
                Text('Exported: $exportedStr'),
                if (m.creatorLabel != null && m.creatorLabel!.isNotEmpty)
                  Text('Creator Label: ${m.creatorLabel}'),
                const SizedBox(height: 6),
                Text(
                  'Categories: ${m.categoryCount} • Items: ${m.itemCount} • Prices: ${m.priceCount} • Packages: ${m.packageCount}',
                ),
                const SizedBox(height: 8),
                Text(
                  parsed.signatureStatus == SignatureVerificationStatus.verified
                      ? 'Ed25519 Signature Verified (${parsed.creatorFingerprint})'
                      : 'SHA-256 Integrity Verified (Unsigned)',
                  style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                        color: Theme.of(ctx).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                if (!preview.canImport && preview.blockingReason != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Theme.of(ctx).colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(preview.blockingReason!),
                  ),
                ],
                if (preview.canImport && preview.isUpdate) ...[
                  const Divider(height: 20),
                  Text(
                    'Changes from Revision ${preview.existingMess!.sourceRevision} → ${m.menuRevision}',
                    style: Theme.of(ctx).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  ...preview.priceChanges.map(
                    (c) => Text(
                      '• ${MenuSharingService.formatPriceDiff(c, m.currencyCode)}',
                    ),
                  ),
                  ...preview.newItemNames.map((n) => Text('• New item: $n')),
                  ...preview.archivedItemNames.map((n) => Text('• Archived item: $n')),
                  ...preview.newPackageNames.map((n) => Text('• New package: $n')),
                  ...preview.archivedPackageNames.map((n) => Text('• Archived package: $n')),
                  if (preview.unchangedItemCount > 0)
                    Text('• ${preview.unchangedItemCount} items unchanged'),
                  const SizedBox(height: 8),
                  const Text(
                    'Existing consumption transactions and historical prices remain unchanged.',
                  ),
                ],
                if (preview.canImport && !preview.isUpdate) ...[
                  const SizedBox(height: 10),
                  const Text(
                    'Imported menus are read-only by default. You can use "Clone as My Own Mess" later if you want to customize prices independently.',
                  ),
                ],
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          if (preview.canImport)
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(preview.isUpdate ? 'Apply Update' : 'Import Menu'),
            ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final messController = context.read<MessController>();
      final imported = await _service().commitImport(parsed);
      await messController.selectMess(imported.id);
      await messController.refreshNow();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Imported "${imported.name}" (Revision ${imported.sourceRevision}).'),
        ),
      );
      context.go('/menu');
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final messes = controller.activeMesses;
    final selectedMess = messes.where((m) => m.id == _selectedMessId).firstOrNull ??
        messes.firstOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Offline Menu Sharing')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.35),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Server-Free Manual Menu Sharing',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Mess Ledger never uses servers or automatic cloud sync. When menu prices change, the menu creator exports a new .messmenu revision and shares it via Sharesheet, Bluetooth, nearby transfer, or QR code. Recipients explicitly import the new file. Personal consumption records are never included.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Import Menu Created by Another Student',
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
                    onPressed: _busy ? null : _importFromFile,
                    icon: const Icon(Icons.file_open_outlined),
                    label: const Text('Import .messmenu / JSON File'),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _busy ? null : _importFromQr,
                          icon: const Icon(Icons.qr_code_scanner),
                          label: const Text('Scan Menu QR'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _busy ? null : _importFromJsonPaste,
                          icon: const Icon(Icons.content_paste),
                          label: const Text('Paste Payload'),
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
            'Export / Share a Menu',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          if (selectedMess == null)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('Create a mess first to export its menu.'),
              ),
            )
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: selectedMess.id,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Select Mess to Export'),
                      items: messes
                          .map(
                            (m) => DropdownMenuItem(
                              value: m.id,
                              child: Text(
                                '${m.name} (Rev ${m.sourceRevision})',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedMessId = v),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Sign with local Ed25519 creator key'),
                      subtitle: Text(
                        _fingerprint == null
                            ? 'Generates local creator fingerprint'
                            : 'Fingerprint: $_fingerprint',
                      ),
                      value: _signExports,
                      onChanged: (v) => setState(() => _signExports = v),
                    ),
                    const SizedBox(height: 8),
                    FilledButton.icon(
                      onPressed: _busy ? null : () => _shareViaSharesheet(selectedMess),
                      icon: const Icon(Icons.share_outlined),
                      label: const Text('Share .messmenu (Sharesheet / Bluetooth)'),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _busy ? null : () => _saveToDevice(selectedMess),
                            icon: const Icon(Icons.save_alt),
                            label: const Text('Save File'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _busy ? null : () => _showQrDialog(selectedMess),
                            icon: const Icon(Icons.qr_code_2),
                            label: const Text('Show QR'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
