import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/audit_dao.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

class AuditLogScreen extends StatefulWidget {
  const AuditLogScreen({super.key});

  @override
  State<AuditLogScreen> createState() => _AuditLogScreenState();
}

class _AuditLogScreenState extends State<AuditLogScreen> {
  Future<List<AuditLog>>? _logsFuture;
  AuditChainVerificationResult? _verification;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    final db = context.read<AppDatabase>();
    setState(() {
      _logsFuture = db.auditDao.getLogs(limit: 200);
    });
  }

  Future<void> _verifyChain() async {
    final res = await context.read<AppDatabase>().auditDao.verifyChain();
    if (!mounted) return;
    setState(() => _verification = res);
  }

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<PreferencesService>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Audit Log'),
        actions: [
          TextButton.icon(
            onPressed: _verifyChain,
            icon: const Icon(Icons.verified_user_outlined, size: 18),
            label: const Text('Verify Chain'),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_verification != null)
            Container(
              width: double.infinity,
              color: _verification!.isValid
                  ? theme.colorScheme.primaryContainer
                  : theme.colorScheme.errorContainer,
              padding: const EdgeInsets.all(12),
              child: Text(
                _verification!.isValid
                    ? 'Hash chain verified across ${_verification!.entriesChecked} local audit entries (for accidental-modification detection; local device storage is not tamper-proof legal evidence).'
                    : 'Integrity check failed at entry ${_verification!.brokenEntryId} (${_verification!.entriesChecked} entries checked).',
              ),
            ),
          Expanded(
            child: FutureBuilder<List<AuditLog>>(
              future: _logsFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final logs = snapshot.data!;
                if (logs.isEmpty) {
                  return const Center(child: Text('No audit entries recorded yet.'));
                }
                return ListView.separated(
                  itemCount: logs.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final log = logs[index];
                    final when = TimezoneHelper.formatDateTime(
                      log.performedAtUtc,
                      prefs.defaultTimezone,
                      datePattern: prefs.dateFormat,
                      use24Hour: prefs.use24Hour,
                    );
                    return ListTile(
                      title: Text('${log.entityType} • ${log.actionType}'),
                      subtitle: Text(
                        [
                          when,
                          if (log.reason != null && log.reason!.isNotEmpty)
                            'Reason: ${log.reason}',
                          if (log.newValueJson != null) log.newValueJson!,
                        ].join('\n'),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
