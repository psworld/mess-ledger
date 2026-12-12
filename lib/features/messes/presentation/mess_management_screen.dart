import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/sample_menu_seeder.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/core/widgets/empty_state.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_form_dialog.dart';
import 'package:provider/provider.dart';

class MessManagementScreen extends StatelessWidget {
  const MessManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final active = controller.activeMesses;
    final archived = controller.archivedMesses;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Manage Messes'),
          actions: [
            PopupMenuButton<String>(
              onSelected: (action) async {
                if (action == 'seed_sample') {
                  final db = context.read<AppDatabase>();
                  final messCtrl = context.read<MessController>();
                  final mess = await SampleMenuSeeder.seedPyarChandMess(db);
                  await messCtrl.selectMess(mess.id);
                  await messCtrl.refreshNow();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Added Pyar Chand Mess sample menu.'),
                      ),
                    );
                  }
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'seed_sample',
                  child: Text('Load Sample: Pyar Chand Mess'),
                ),
              ],
            ),
          ],
          bottom: TabBar(
            tabs: [
              Tab(text: 'Active (${active.length})'),
              Tab(text: 'Archived (${archived.length})'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => showMessFormDialog(context),
          icon: const Icon(Icons.add),
          label: const Text('New Mess'),
        ),
        body: TabBarView(
          children: [
            _MessList(messes: active, isArchivedList: false),
            _MessList(messes: archived, isArchivedList: true),
          ],
        ),
      ),
    );
  }
}

class _MessList extends StatelessWidget {
  const _MessList({
    required this.messes,
    required this.isArchivedList,
  });

  final List<Mess> messes;
  final bool isArchivedList;

  @override
  Widget build(BuildContext context) {
    if (messes.isEmpty) {
      return EmptyState(
        icon: isArchivedList ? Icons.archive_outlined : Icons.storefront_outlined,
        title: isArchivedList ? 'No archived messes' : 'No messes created yet',
        message: isArchivedList
            ? 'Archived messes preserve their full transaction and bill history.'
            : 'Create your first mess or import a shared .messmenu file from a fellow student.',
        actionLabel: isArchivedList ? null : 'Create Mess',
        onAction: isArchivedList ? null : () => showMessFormDialog(context),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      itemCount: messes.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _MessCard(mess: messes[index]),
    );
  }
}

class _MessCard extends StatelessWidget {
  const _MessCard({required this.mess});

  final Mess mess;

  Future<void> _cloneMess(BuildContext context) async {
    final nameCtrl = TextEditingController(text: '${mess.name} (My Copy)');
    final clonedName = await showDialog<String>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: nameCtrl.dispose,
        child: AlertDialog(
          title: const Text('Clone as My Own Mess'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Creates an independent editable local mess with its own identity. Your original imported mess remains untouched.',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'New Mess Name'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(null),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(nameCtrl.text),
              child: const Text('Clone Mess'),
            ),
          ],
        ),
      ),
    );
    if (clonedName != null && context.mounted) {
      try {
        await context.read<MessController>().cloneImportedMess(mess.id, clonedName);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Cloned "${clonedName.trim()}" as editable mess.')),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$e')),
          );
        }
      }
    }
  }

  Future<void> _handleDelete(BuildContext context) async {
    final db = context.read<AppDatabase>();
    final hasRecords = await db.messDao.hasFinancialRecords(mess.id);
    if (!context.mounted) return;
    if (hasRecords) {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Historical Records Protected'),
          content: const Text(
            'This mess has existing consumption or bill reconciliation records. To prevent silent destruction of financial history, please export a local backup or archive the mess instead.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                context.push('/backup');
              },
              child: const Text('Export Backup'),
            ),
            if (!mess.isArchived)
              FilledButton(
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  await context.read<MessController>().setArchived(mess.id, true);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Archived "${mess.name}".')),
                    );
                  }
                },
                child: const Text('Archive Mess'),
              ),
          ],
        ),
      );
      return;
    }

    final ok = await showConfirmDialog(
      context,
      title: 'Delete Empty Mess?',
      message: 'Delete "${mess.name}" and its local menu definitions? This cannot be undone.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (ok && context.mounted) {
      await context.read<MessController>().deleteMessIfEmpty(mess.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Deleted "${mess.name}".')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final isSelected = controller.selectedMessId == mess.id;
    final theme = Theme.of(context);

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
                    mess.name,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                if (mess.isImported)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Chip(
                      label: Text('Imported Rev ${mess.sourceRevision}'),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                if (isSelected && !mess.isArchived)
                  Chip(
                    label: const Text('Active'),
                    backgroundColor: theme.colorScheme.primaryContainer,
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            if (mess.location.isNotEmpty || mess.description.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                [mess.location, mess.description].where((s) => s.isNotEmpty).join(' • '),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              'Currency: ${mess.currencyCode} • Timezone: ${mess.timezone} • Rev ${mess.sourceRevision}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (!mess.isArchived && !isSelected)
                  OutlinedButton.icon(
                    onPressed: () {
                      controller.selectMess(mess.id);
                      context.go('/menu');
                    },
                    icon: const Icon(Icons.restaurant_menu, size: 18),
                    label: const Text('Open Menu'),
                  ),
                if (!mess.isImported)
                  OutlinedButton.icon(
                    onPressed: () => showMessFormDialog(context, existing: mess),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Edit'),
                  ),
                if (mess.isImported)
                  OutlinedButton.icon(
                    onPressed: () => _cloneMess(context),
                    icon: const Icon(Icons.copy_outlined, size: 18),
                    label: const Text('Clone as My Own Mess'),
                  ),
                OutlinedButton.icon(
                  onPressed: () async {
                    final nextArchived = !mess.isArchived;
                    await controller.setArchived(mess.id, nextArchived);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            nextArchived
                                ? 'Archived "${mess.name}".'
                                : 'Restored "${mess.name}".',
                          ),
                        ),
                      );
                    }
                  },
                  icon: Icon(
                    mess.isArchived ? Icons.unarchive_outlined : Icons.archive_outlined,
                    size: 18,
                  ),
                  label: Text(mess.isArchived ? 'Restore' : 'Archive'),
                ),
                TextButton.icon(
                  onPressed: () => _handleDelete(context),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
