import 'dart:convert';
import 'package:crypto/crypto.dart';

/// Deterministic SHA-256 hashing helpers for audit log chaining and payload integrity.
abstract final class HashUtils {
  static String sha256String(String input) => sha256Bytes(utf8.encode(input));

  static String sha256Bytes(List<int> bytes) => sha256.convert(bytes).toString();

  /// Recursively sorts map keys so JSON serialization is deterministic across runs.
  static Object? canonicalize(Object? value) {
    if (value is Map) {
      final sortedKeys = value.keys.map((k) => k.toString()).toList()..sort();
      return {
        for (final key in sortedKeys) key: canonicalize(value[key]),
      };
    }
    if (value is List) {
      return value.map(canonicalize).toList();
    }
    return value;
  }

  static String canonicalJson(Object? value) => jsonEncode(canonicalize(value));

  static String computeAuditEntryHash({
    required String id,
    required String entityType,
    required String entityId,
    required String actionType,
    required String? oldValueJson,
    required String? newValueJson,
    required String? reason,
    required int performedAtUtc,
    required String? previousEntryHash,
  }) {
    final payload = canonicalJson({
      'id': id,
      'entity_type': entityType,
      'entity_id': entityId,
      'action_type': actionType,
      'old_value_json': oldValueJson,
      'new_value_json': newValueJson,
      'reason': reason,
      'performed_at_utc': performedAtUtc,
      'previous_entry_hash': previousEntryHash ?? 'GENESIS',
    });
    return sha256String(payload);
  }
}
