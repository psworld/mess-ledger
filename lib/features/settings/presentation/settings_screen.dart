import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/formatters/currency_formatter.dart';
import 'package:mess_ledger/core/security/app_lock_service.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:mess_ledger/features/settings/presentation/audit_log_screen.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Future<void> _editCreatorLabel(PreferencesService prefs) async {
    final ctrl = TextEditingController(text: prefs.creatorLabel);
    final newLabel = await showDialog<String>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: ctrl.dispose,
        child: AlertDialog(
          title: const Text('Default Creator Label'),
          content: TextField(
            controller: ctrl,
            decoration: const InputDecoration(
              labelText: 'Label shown on menus you export',
              hintText: 'e.g. Hostel Secretary / Room 204',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(null),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(ctrl.text),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (newLabel != null) {
      await prefs.setCreatorLabel(newLabel);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Creator label saved.')),
        );
      }
    }
  }

  Future<void> _manageMealSessions() async {
    final db = context.read<AppDatabase>();
    final addCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: addCtrl.dispose,
        child: StatefulBuilder(
          builder: (ctx, setModalState) => AlertDialog(
            title: const Text('Meal Sessions'),
            content: SizedBox(
              width: 380,
              child: FutureBuilder<List<MealSession>>(
                future: db.consumptionDao.getMealSessions(includeArchived: true),
                builder: (ctx, snapshot) {
                  if (!snapshot.hasData) {
                    return const SizedBox(
                      height: 100,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  final sessions = snapshot.data!;
                  return SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: addCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'New Custom Session',
                                  isDense: true,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            FilledButton(
                              onPressed: () async {
                                if (addCtrl.text.trim().isEmpty) return;
                                await db.consumptionDao.createMealSession(addCtrl.text);
                                addCtrl.clear();
                                setModalState(() {});
                              },
                              child: const Text('Add'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ...sessions.map(
                          (s) => SwitchListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(s.name),
                            value: !s.isArchived,
                            onChanged: (enabled) async {
                              await db.consumptionDao
                                  .setMealSessionArchived(s.id, !enabled);
                              setModalState(() {});
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('Done'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<PreferencesService>();
    final messController = context.watch<MessController>();
    final db = context.read<AppDatabase>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          _SectionHeader('Appearance & Formats'),
          ListTile(
            title: const Text('Theme'),
            subtitle: Text(prefs.themeMode.name.toUpperCase()),
            trailing: SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.system, label: Text('Auto')),
                ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
              ],
              selected: {prefs.themeMode},
              onSelectionChanged: (s) => prefs.setThemeMode(s.first),
            ),
          ),
          ListTile(
            title: const Text('Default Currency'),
            subtitle: Text(prefs.defaultCurrency),
            trailing: DropdownButton<String>(
              value: prefs.defaultCurrency,
              underline: const SizedBox.shrink(),
              items: CurrencyFormatter.supportedCurrencies.keys
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v != null) prefs.setDefaultCurrency(v);
              },
            ),
          ),
          ListTile(
            title: const Text('Default Timezone'),
            subtitle: Text(prefs.defaultTimezone),
            trailing: DropdownButton<String>(
              value: TimezoneHelper.commonTimezones().contains(prefs.defaultTimezone)
                  ? prefs.defaultTimezone
                  : TimezoneHelper.defaultTimezone,
              underline: const SizedBox.shrink(),
              items: TimezoneHelper.commonTimezones()
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) {
                if (v != null) prefs.setDefaultTimezone(v);
              },
            ),
          ),
          ListTile(
            title: const Text('Date Format'),
            subtitle: Text(prefs.dateFormat),
            trailing: DropdownButton<String>(
              value: const ['dd MMM yyyy', 'dd/MM/yyyy', 'yyyy-MM-dd']
                      .contains(prefs.dateFormat)
                  ? prefs.dateFormat
                  : 'dd MMM yyyy',
              underline: const SizedBox.shrink(),
              items: const [
                DropdownMenuItem(value: 'dd MMM yyyy', child: Text('12 Dec 2026')),
                DropdownMenuItem(value: 'dd/MM/yyyy', child: Text('12/12/2026')),
                DropdownMenuItem(value: 'yyyy-MM-dd', child: Text('2026-12-12')),
              ],
              onChanged: (v) {
                if (v != null) prefs.setDateFormat(v);
              },
            ),
          ),
          SwitchListTile(
            title: const Text('Use 24-Hour Time'),
            value: prefs.use24Hour,
            onChanged: prefs.setUse24Hour,
          ),
          const Divider(),
          _SectionHeader('Ledger Defaults'),
          ListTile(
            title: const Text('Default Mess'),
            subtitle: Text(
              messController.activeMesses
                      .where((m) => m.id == prefs.defaultMessId)
                      .firstOrNull
                      ?.name ??
                  'All / Last Selected',
            ),
            trailing: DropdownButton<String?>(
              value: messController.activeMesses.any((m) => m.id == prefs.defaultMessId)
                  ? prefs.defaultMessId
                  : null,
              underline: const SizedBox.shrink(),
              items: [
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text('Last Selected'),
                ),
                ...messController.activeMesses.map(
                  (m) => DropdownMenuItem<String?>(
                    value: m.id,
                    child: Text(m.name),
                  ),
                ),
              ],
              onChanged: prefs.setDefaultMessId,
            ),
          ),
          ListTile(
            title: const Text('Default Menu Layout'),
            trailing: DropdownButton<MenuLayoutMode>(
              value: prefs.menuLayout,
              underline: const SizedBox.shrink(),
              items: const [
                DropdownMenuItem(
                  value: MenuLayoutMode.comfortable,
                  child: Text('Comfortable'),
                ),
                DropdownMenuItem(
                  value: MenuLayoutMode.compact,
                  child: Text('Compact'),
                ),
              ],
              onChanged: (v) {
                if (v != null) prefs.setMenuLayout(v);
              },
            ),
          ),
          ListTile(
            title: const Text('Default History Sort'),
            trailing: DropdownButton<HistorySortOrder>(
              value: prefs.defaultHistorySort,
              underline: const SizedBox.shrink(),
              items: const [
                DropdownMenuItem(
                  value: HistorySortOrder.newestFirst,
                  child: Text('Newest'),
                ),
                DropdownMenuItem(
                  value: HistorySortOrder.oldestFirst,
                  child: Text('Oldest'),
                ),
                DropdownMenuItem(
                  value: HistorySortOrder.highestExpenditure,
                  child: Text('Highest'),
                ),
                DropdownMenuItem(
                  value: HistorySortOrder.lowestExpenditure,
                  child: Text('Lowest'),
                ),
                DropdownMenuItem(
                  value: HistorySortOrder.alphabetical,
                  child: Text('A–Z'),
                ),
              ],
              onChanged: (v) {
                if (v != null) prefs.setDefaultHistorySort(v);
              },
            ),
          ),
          FutureBuilder<List<MealSession>>(
            future: db.consumptionDao.getMealSessions(),
            builder: (context, snapshot) {
              final sessions = snapshot.data ?? [];
              final currentVal = sessions.any((s) => s.id == prefs.defaultMealSessionId)
                  ? prefs.defaultMealSessionId
                  : null;
              return ListTile(
                title: const Text('Default Meal Session'),
                trailing: DropdownButton<String?>(
                  value: currentVal,
                  underline: const SizedBox.shrink(),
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
                  onChanged: prefs.setDefaultMealSessionId,
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.schedule_outlined),
            title: const Text('Configure Meal Sessions'),
            onTap: _manageMealSessions,
          ),
          ListTile(
            leading: const Icon(Icons.savings_outlined),
            title: const Text('Manage Monthly Budgets'),
            onTap: () => context.push('/budgets'),
          ),
          SwitchListTile(
            title: const Text('Local Budget Threshold Notifications'),
            subtitle: const Text('Alert locally when monthly budget threshold is reached'),
            value: prefs.budgetNotificationsEnabled,
            onChanged: prefs.setBudgetNotificationsEnabled,
          ),
          const Divider(),
          _SectionHeader('Sharing, Security & Data'),
          ListTile(
            leading: const Icon(Icons.badge_outlined),
            title: const Text('Menu Creator Label'),
            subtitle: Text(
              prefs.creatorLabel.isEmpty ? 'Not set' : prefs.creatorLabel,
            ),
            onTap: () => _editCreatorLabel(prefs),
          ),
          SwitchListTile(
            title: const Text('Biometric / Device Screen Lock'),
            subtitle: const Text('Require device authentication when opening Mess Ledger'),
            value: prefs.appLockEnabled,
            onChanged: (enabled) async {
              if (enabled) {
                final available = await AppLockService.isDeviceAuthAvailable();
                if (!available && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Set up a device PIN, pattern, or biometric lock in Android settings first.',
                      ),
                    ),
                  );
                  return;
                }
                final verified = await AppLockService.authenticate(
                  reason: 'Verify device lock to enable Mess Ledger protection',
                );
                if (!verified) return;
              }
              await prefs.setAppLockEnabled(enabled);
            },
          ),
          ListTile(
            leading: const Icon(Icons.backup_outlined),
            title: const Text('Local Backup, Restore & CSV/PDF Exports'),
            onTap: () => context.push('/backup'),
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long_outlined),
            title: const Text('Bill Reconciliation & Payments'),
            onTap: () => context.push('/reconciliation'),
          ),
          ListTile(
            leading: const Icon(Icons.storefront_outlined),
            title: const Text('Manage Messes'),
            onTap: () => context.push('/messes'),
          ),
          ListTile(
            leading: const Icon(Icons.policy_outlined),
            title: const Text('Local Audit Log & Chain Verification'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AuditLogScreen()),
            ),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.offline_bolt_outlined),
            title: Text('100% Offline Guarantee'),
            subtitle: Text(
              'Mess Ledger stores all personal consumption and financial records locally on this device in SQLite. No servers, cloud accounts, or internet permissions are used.',
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
