import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/tables.dart';
import 'package:mess_ledger/core/security/hash_utils.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';

part 'audit_dao.g.dart';

class AuditChainVerificationResult {
  const AuditChainVerificationResult({
    required this.isValid,
    required this.entriesChecked,
    this.brokenEntryId,
  });

  final bool isValid;
  final int entriesChecked;
  final String? brokenEntryId;
}

@DriftAccessor(tables: [AuditLogs])
class AuditDao extends DatabaseAccessor<AppDatabase> with _$AuditDaoMixin {
  AuditDao(super.db);

  Future<void> recordEvent({
    required String entityType,
    required String entityId,
    required String actionType,
    Map<String, Object?>? oldValue,
    Map<String, Object?>? newValue,
    String? reason,
    int? performedAtUtc,
  }) async {
    final timestamp = performedAtUtc ?? DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = IdGenerator.newId();
    final oldJson = oldValue == null ? null : jsonEncode(HashUtils.canonicalize(oldValue));
    final newJson = newValue == null ? null : jsonEncode(HashUtils.canonicalize(newValue));

    final lastEntry = await (select(auditLogs)
          ..orderBy([
            (t) => OrderingTerm(expression: t.performedAtUtc, mode: OrderingMode.desc),
            (t) => OrderingTerm(
                  expression: const CustomExpression<int>('rowid'),
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(1))
        .getSingleOrNull();

    final prevHash = lastEntry?.entryHash;
    final entryHash = HashUtils.computeAuditEntryHash(
      id: id,
      entityType: entityType,
      entityId: entityId,
      actionType: actionType,
      oldValueJson: oldJson,
      newValueJson: newJson,
      reason: reason,
      performedAtUtc: timestamp,
      previousEntryHash: prevHash,
    );

    await into(auditLogs).insert(
      AuditLogsCompanion.insert(
        id: id,
        entityType: entityType,
        entityId: entityId,
        actionType: actionType,
        oldValueJson: Value(oldJson),
        newValueJson: Value(newJson),
        reason: Value(reason),
        previousEntryHash: Value(prevHash),
        entryHash: entryHash,
        performedAtUtc: timestamp,
      ),
    );
  }

  Future<List<AuditLog>> getLogs({
    String? entityType,
    String? entityId,
    int limit = 100,
    int offset = 0,
  }) {
    final query = select(auditLogs);
    if (entityType != null) {
      query.where((t) => t.entityType.equals(entityType));
    }
    if (entityId != null) {
      query.where((t) => t.entityId.equals(entityId));
    }
    query
      ..orderBy([
        (t) => OrderingTerm(expression: t.performedAtUtc, mode: OrderingMode.desc),
        (t) => OrderingTerm(
              expression: const CustomExpression<int>('rowid'),
              mode: OrderingMode.desc,
            ),
      ])
      ..limit(limit, offset: offset);
    return query.get();
  }

  Future<AuditChainVerificationResult> verifyChain() async {
    final entries = await (select(auditLogs)
          ..orderBy([
            (t) => OrderingTerm(expression: t.performedAtUtc, mode: OrderingMode.asc),
            (t) => OrderingTerm(
                  expression: const CustomExpression<int>('rowid'),
                  mode: OrderingMode.asc,
                ),
          ]))
        .get();

    String? expectedPreviousHash;
    for (final entry in entries) {
      if (entry.previousEntryHash != expectedPreviousHash) {
        return AuditChainVerificationResult(
          isValid: false,
          entriesChecked: entries.length,
          brokenEntryId: entry.id,
        );
      }
      final recomputed = HashUtils.computeAuditEntryHash(
        id: entry.id,
        entityType: entry.entityType,
        entityId: entry.entityId,
        actionType: entry.actionType,
        oldValueJson: entry.oldValueJson,
        newValueJson: entry.newValueJson,
        reason: entry.reason,
        performedAtUtc: entry.performedAtUtc,
        previousEntryHash: entry.previousEntryHash,
      );
      if (recomputed != entry.entryHash) {
        return AuditChainVerificationResult(
          isValid: false,
          entriesChecked: entries.length,
          brokenEntryId: entry.id,
        );
      }
      expectedPreviousHash = entry.entryHash;
    }
    return AuditChainVerificationResult(
      isValid: true,
      entriesChecked: entries.length,
    );
  }
}
