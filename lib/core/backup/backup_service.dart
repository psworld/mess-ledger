import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:cryptography/cryptography.dart';
import 'package:drift/drift.dart' as drift;
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/security/hash_utils.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class BackupManifest {
  const BackupManifest({
    required this.formatName,
    required this.backupVersion,
    required this.dbSchemaVersion,
    required this.appVersion,
    required this.createdAtUtc,
    required this.defaultCurrency,
    required this.defaultTimezone,
    required this.encrypted,
    required this.payloadChecksum,
    required this.counts,
  });

  final String formatName;
  final int backupVersion;
  final int dbSchemaVersion;
  final String appVersion;
  final int createdAtUtc;
  final String defaultCurrency;
  final String defaultTimezone;
  final bool encrypted;
  final String payloadChecksum;
  final Map<String, int> counts;

  Map<String, Object?> toJson() => {
        'format_name': formatName,
        'backup_version': backupVersion,
        'db_schema_version': dbSchemaVersion,
        'app_version': appVersion,
        'created_at_utc': createdAtUtc,
        'default_currency': defaultCurrency,
        'default_timezone': defaultTimezone,
        'encrypted': encrypted,
        'payload_checksum': payloadChecksum,
        'counts': counts,
      };
}

class InspectedBackup {
  const InspectedBackup({
    required this.manifest,
    required this.rawEntries,
  });

  final BackupManifest manifest;
  final Map<String, Uint8List> rawEntries;
}

class BackupService {
  BackupService(this._db, this._prefs);

  final AppDatabase _db;
  final PreferencesService _prefs;

  static const String formatName = 'mess_ledger_backup';
  static const int currentBackupVersion = 1;
  static const String appVersionString = '1.0.0+1';
  static const int pbkdf2Iterations = 100000;
  static const int maxBackupSizeBytes = 50 * 1024 * 1024;
  static const int maxUncompressedBytes = 100 * 1024 * 1024;

  static final AesGcm _aesGcm = AesGcm.with256bits();
  static final Pbkdf2 _pbkdf2 = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: pbkdf2Iterations,
    bits: 256,
  );

  Future<Uint8List> exportCompleteBackupBytes({String? password}) async {
    final payload = await _collectFullDatabasePayload();
    final payloadJson = HashUtils.canonicalJson(payload);
    final payloadBytes = utf8.encode(payloadJson);
    final checksum = HashUtils.sha256Bytes(payloadBytes);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;

    final counts = <String, int>{
      for (final entry in (payload['tables']! as Map<String, Object?>).entries)
        entry.key: (entry.value as List).length,
    };

    final useEncryption = password != null && password.isNotEmpty;
    final manifest = BackupManifest(
      formatName: formatName,
      backupVersion: currentBackupVersion,
      dbSchemaVersion: _db.schemaVersion,
      appVersion: appVersionString,
      createdAtUtc: now,
      defaultCurrency: _prefs.defaultCurrency,
      defaultTimezone: _prefs.defaultTimezone,
      encrypted: useEncryption,
      payloadChecksum: checksum,
      counts: counts,
    );

    final archive = Archive();
    final manifestBytes = utf8.encode(HashUtils.canonicalJson(manifest.toJson()));
    archive.addFile(
      ArchiveFile('backup_manifest.json', manifestBytes.length, manifestBytes),
    );

    if (useEncryption) {
      final encryptedEnvelope = await _encryptBytes(payloadBytes, password);
      final encBytes = utf8.encode(jsonEncode(encryptedEnvelope));
      archive.addFile(ArchiveFile('payload.enc', encBytes.length, encBytes));
    } else {
      archive.addFile(
        ArchiveFile('payload.json', payloadBytes.length, payloadBytes),
      );
    }

    return Uint8List.fromList(ZipEncoder().encode(archive));
  }

  Future<InspectedBackup> inspectBackupBytes(Uint8List bytes) async {
    if (bytes.isEmpty) {
      throw const BackupException('Selected backup file is empty.');
    }
    if (bytes.length > maxBackupSizeBytes) {
      throw const BackupException('Backup file exceeds 50 MB limit.');
    }

    late final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes, verify: true);
    } catch (e) {
      throw BackupException('Invalid or corrupt .messledger archive.', cause: e);
    }

    const allowed = {'backup_manifest.json', 'payload.json', 'payload.enc'};
    final rawEntries = <String, Uint8List>{};
    var totalUncompressed = 0;

    for (final file in archive.files) {
      if (!file.isFile || file.isSymbolicLink) {
        throw const BackupException('Disallowed archive entry type.');
      }
      if (file.name.contains('..') ||
          file.name.startsWith('/') ||
          file.name.startsWith('\\') ||
          !allowed.contains(file.name)) {
        throw BackupException('Unexpected entry "${file.name}" in backup.');
      }
      totalUncompressed += file.size;
      if (totalUncompressed > maxUncompressedBytes) {
        throw const BackupException('Backup uncompressed size exceeds limit.');
      }
      rawEntries[file.name] = Uint8List.fromList(file.content);
    }

    final manifestBytes = rawEntries['backup_manifest.json'];
    if (manifestBytes == null) {
      throw const BackupException('Missing backup_manifest.json.');
    }
    final decoded = jsonDecode(utf8.decode(manifestBytes));
    if (decoded is! Map) {
      throw const BackupException('Malformed backup_manifest.json.');
    }
    final m = decoded.map((k, v) => MapEntry(k.toString(), v));
    if (m['format_name'] != formatName) {
      throw BackupException('Unsupported backup format "${m['format_name']}".');
    }
    final backupVersion = m['backup_version'];
    if (backupVersion is! int || backupVersion > currentBackupVersion || backupVersion < 1) {
      throw BackupException('Unsupported backup version "$backupVersion".');
    }
    final schemaVersion = m['db_schema_version'];
    if (schemaVersion is! int || schemaVersion > _db.schemaVersion || schemaVersion < 1) {
      throw BackupException(
        'Backup schema version ($schemaVersion) is incompatible with this app (${_db.schemaVersion}).',
      );
    }

    final encrypted = m['encrypted'] == true;
    if (encrypted && !rawEntries.containsKey('payload.enc')) {
      throw const BackupException('Encrypted backup is missing payload.enc.');
    }
    if (!encrypted && !rawEntries.containsKey('payload.json')) {
      throw const BackupException('Backup is missing payload.json.');
    }

    final countsRaw = m['counts'];
    final counts = <String, int>{};
    if (countsRaw is Map) {
      for (final entry in countsRaw.entries) {
        if (entry.value is int) {
          counts[entry.key.toString()] = entry.value as int;
        }
      }
    }

    final manifest = BackupManifest(
      formatName: m['format_name']! as String,
      backupVersion: backupVersion,
      dbSchemaVersion: schemaVersion,
      appVersion: (m['app_version'] as String?) ?? 'unknown',
      createdAtUtc: (m['created_at_utc'] as int?) ?? 0,
      defaultCurrency: (m['default_currency'] as String?) ?? 'INR',
      defaultTimezone: (m['default_timezone'] as String?) ?? 'Asia/Kolkata',
      encrypted: encrypted,
      payloadChecksum: (m['payload_checksum'] as String?) ?? '',
      counts: counts,
    );

    return InspectedBackup(manifest: manifest, rawEntries: rawEntries);
  }

  /// Validates checksum/password, creates a local automatic safety backup (unless
  /// [createSafetyBackupFile] is false in unit tests), and restores atomically.
  Future<String?> restoreBackup(
    InspectedBackup inspected, {
    String? password,
    bool createSafetyBackupFile = true,
  }) async {
    late final Uint8List payloadBytes;
    if (inspected.manifest.encrypted) {
      if (password == null || password.isEmpty) {
        throw const BackupException('Password is required to decrypt this backup.');
      }
      final encMap = jsonDecode(utf8.decode(inspected.rawEntries['payload.enc']!));
      if (encMap is! Map) {
        throw const BackupException('Corrupt encrypted backup envelope.');
      }
      payloadBytes = await _decryptBytes(
        encMap.map((k, v) => MapEntry(k.toString(), v)),
        password,
      );
    } else {
      payloadBytes = inspected.rawEntries['payload.json']!;
    }

    final actualChecksum = HashUtils.sha256Bytes(payloadBytes);
    if (actualChecksum != inspected.manifest.payloadChecksum) {
      throw const BackupException(
        'Integrity checksum verification failed. Backup data is corrupted.',
      );
    }

    final decodedPayload = jsonDecode(utf8.decode(payloadBytes));
    if (decodedPayload is! Map) {
      throw const BackupException('Malformed backup payload JSON.');
    }
    final payloadMap = decodedPayload.map((k, v) => MapEntry(k.toString(), v));
    final tablesRaw = payloadMap['tables'];
    if (tablesRaw is! Map) {
      throw const BackupException('Backup payload missing tables section.');
    }
    final tables = tablesRaw.map((k, v) => MapEntry(k.toString(), v));

    String? safetyBackupPath;
    if (createSafetyBackupFile) {
      final safetyBytes = await exportCompleteBackupBytes();
      final docsDir = await getApplicationDocumentsDirectory();
      final safetyDir = Directory(p.join(docsDir.path, 'safety_backups'));
      if (!await safetyDir.exists()) {
        await safetyDir.create(recursive: true);
      }
      final ts = DateTime.now().toUtc().millisecondsSinceEpoch;
      safetyBackupPath = p.join(safetyDir.path, 'pre_restore_$ts.messledger');
      await File(safetyBackupPath).writeAsBytes(safetyBytes, flush: true);
    }

    // Restore atomically inside SQLite transaction and verify foreign keys afterward.
    await _db.transaction(() async {
      const clearOrder = [
        'menu_import_records',
        'budgets',
        'bill_payments',
        'bill_reconciliations',
        'audit_logs',
        'package_consumption_components',
        'consumption_transactions',
        'meal_sessions',
        'meal_package_price_history',
        'meal_package_components',
        'meal_packages',
        'menu_item_price_history',
        'menu_items',
        'menu_categories',
        'messes',
      ];
      for (final table in clearOrder) {
        await _db.customStatement('DELETE FROM $table');
      }

      List<Map<String, Object?>> rowsFor(String table) {
        final list = tables[table];
        if (list is! List) return const [];
        return list
            .whereType<Map>()
            .map((m) => m.map((k, v) => MapEntry(k.toString(), v)))
            .toList();
      }

      for (final r in rowsFor('messes')) {
        await _db.into(_db.messes).insert(
              MessesCompanion.insert(
                id: r['id']! as String,
                name: r['name']! as String,
                description: drift.Value((r['description'] as String?) ?? ''),
                location: drift.Value((r['location'] as String?) ?? ''),
                currencyCode: drift.Value((r['currency_code'] as String?) ?? 'INR'),
                timezone: drift.Value((r['timezone'] as String?) ?? 'Asia/Kolkata'),
                originMessId: drift.Value(r['origin_mess_id'] as String?),
                sourceRevision: drift.Value((r['source_revision'] as int?) ?? 1),
                isImported: drift.Value((r['is_imported'] as bool?) ?? false),
                isArchived: drift.Value((r['is_archived'] as bool?) ?? false),
                creatorLabel: drift.Value(r['creator_label'] as String?),
                notes: drift.Value((r['notes'] as String?) ?? ''),
                createdAtUtc: r['created_at_utc']! as int,
                updatedAtUtc: r['updated_at_utc']! as int,
                lastImportedAtUtc: drift.Value(r['last_imported_at_utc'] as int?),
              ),
            );
      }

      for (final r in rowsFor('menu_categories')) {
        await _db.into(_db.menuCategories).insert(
              MenuCategoriesCompanion.insert(
                id: r['id']! as String,
                messId: r['mess_id']! as String,
                name: r['name']! as String,
                description: drift.Value((r['description'] as String?) ?? ''),
                displayOrder: drift.Value((r['display_order'] as int?) ?? 0),
                isArchived: drift.Value((r['is_archived'] as bool?) ?? false),
                createdAtUtc: r['created_at_utc']! as int,
                updatedAtUtc: r['updated_at_utc']! as int,
              ),
            );
      }

      for (final r in rowsFor('menu_items')) {
        await _db.into(_db.menuItems).insert(
              MenuItemsCompanion.insert(
                id: r['id']! as String,
                messId: r['mess_id']! as String,
                categoryId: r['category_id']! as String,
                itemName: r['item_name']! as String,
                description: drift.Value((r['description'] as String?) ?? ''),
                defaultUnit: drift.Value((r['default_unit'] as String?) ?? 'plate'),
                displayOrder: drift.Value((r['display_order'] as int?) ?? 0),
                isActive: drift.Value((r['is_active'] as bool?) ?? true),
                createdAtUtc: r['created_at_utc']! as int,
                updatedAtUtc: r['updated_at_utc']! as int,
                archivedAtUtc: drift.Value(r['archived_at_utc'] as int?),
              ),
            );
      }

      for (final r in rowsFor('menu_item_price_history')) {
        await _db.into(_db.menuItemPriceHistory).insert(
              MenuItemPriceHistoryCompanion.insert(
                id: r['id']! as String,
                messId: r['mess_id']! as String,
                menuItemId: r['menu_item_id']! as String,
                priceInPaise: r['price_in_paise']! as int,
                effectiveFromUtc: r['effective_from_utc']! as int,
                effectiveUntilUtc: drift.Value(r['effective_until_utc'] as int?),
                priceRevision: drift.Value((r['price_revision'] as int?) ?? 1),
                createdAtUtc: r['created_at_utc']! as int,
              ),
            );
      }

      for (final r in rowsFor('meal_packages')) {
        await _db.into(_db.mealPackages).insert(
              MealPackagesCompanion.insert(
                id: r['id']! as String,
                messId: r['mess_id']! as String,
                packageName: r['package_name']! as String,
                description: drift.Value((r['description'] as String?) ?? ''),
                isActive: drift.Value((r['is_active'] as bool?) ?? true),
                createdAtUtc: r['created_at_utc']! as int,
                updatedAtUtc: r['updated_at_utc']! as int,
                archivedAtUtc: drift.Value(r['archived_at_utc'] as int?),
              ),
            );
      }

      for (final r in rowsFor('meal_package_components')) {
        await _db.into(_db.mealPackageComponents).insert(
              MealPackageComponentsCompanion.insert(
                id: r['id']! as String,
                packageId: r['package_id']! as String,
                menuItemId: r['menu_item_id']! as String,
                defaultQuantityMilli: r['default_quantity_milli']! as int,
                unitSnapshot: r['unit_snapshot']! as String,
              ),
            );
      }

      for (final r in rowsFor('meal_package_price_history')) {
        await _db.into(_db.mealPackagePriceHistory).insert(
              MealPackagePriceHistoryCompanion.insert(
                id: r['id']! as String,
                messId: r['mess_id']! as String,
                packageId: r['package_id']! as String,
                priceInPaise: r['price_in_paise']! as int,
                effectiveFromUtc: r['effective_from_utc']! as int,
                effectiveUntilUtc: drift.Value(r['effective_until_utc'] as int?),
                priceRevision: drift.Value((r['price_revision'] as int?) ?? 1),
                createdAtUtc: r['created_at_utc']! as int,
              ),
            );
      }

      for (final r in rowsFor('meal_sessions')) {
        await _db.into(_db.mealSessions).insert(
              MealSessionsCompanion.insert(
                id: r['id']! as String,
                name: r['name']! as String,
                displayOrder: drift.Value((r['display_order'] as int?) ?? 0),
                isDefault: drift.Value((r['is_default'] as bool?) ?? false),
                isArchived: drift.Value((r['is_archived'] as bool?) ?? false),
                createdAtUtc: r['created_at_utc']! as int,
              ),
            );
      }

      for (final r in rowsFor('consumption_transactions')) {
        await _db.into(_db.consumptionTransactions).insert(
              ConsumptionTransactionsCompanion.insert(
                id: r['id']! as String,
                messId: r['mess_id']! as String,
                transactionType: r['transaction_type']! as String,
                menuItemId: drift.Value(r['menu_item_id'] as String?),
                mealPackageId: drift.Value(r['meal_package_id'] as String?),
                mealSessionId: drift.Value(r['meal_session_id'] as String?),
                mealSessionNameSnapshot:
                    drift.Value(r['meal_session_name_snapshot'] as String?),
                itemNameSnapshot: r['item_name_snapshot']! as String,
                categoryNameSnapshot:
                    drift.Value((r['category_name_snapshot'] as String?) ?? ''),
                packageNameSnapshot:
                    drift.Value(r['package_name_snapshot'] as String?),
                quantityMilli: r['quantity_milli']! as int,
                unitSnapshot: r['unit_snapshot']! as String,
                unitPricePaise: r['unit_price_paise']! as int,
                totalPricePaise: r['total_price_paise']! as int,
                priceSource: r['price_source']! as String,
                priceRevision: drift.Value((r['price_revision'] as int?) ?? 1),
                consumedAtUtc: r['consumed_at_utc']! as int,
                localTimezone:
                    drift.Value((r['local_timezone'] as String?) ?? 'Asia/Kolkata'),
                notes: drift.Value((r['notes'] as String?) ?? ''),
                transactionStatus:
                    drift.Value((r['transaction_status'] as String?) ?? 'ACTIVE'),
                supersededByTransactionId:
                    drift.Value(r['superseded_by_transaction_id'] as String?),
                correctionReason: drift.Value(r['correction_reason'] as String?),
                importStatus: const drift.Value('RESTORED'),
                idempotencyKey: r['idempotency_key']! as String,
                createdAtUtc: r['created_at_utc']! as int,
                updatedAtUtc: r['updated_at_utc']! as int,
              ),
            );
      }

      for (final r in rowsFor('package_consumption_components')) {
        await _db.into(_db.packageConsumptionComponents).insert(
              PackageConsumptionComponentsCompanion.insert(
                id: r['id']! as String,
                packageTransactionId: r['package_transaction_id']! as String,
                menuItemOriginId: drift.Value(r['menu_item_origin_id'] as String?),
                itemNameSnapshot: r['item_name_snapshot']! as String,
                quantityMilli: r['quantity_milli']! as int,
                unitSnapshot: r['unit_snapshot']! as String,
              ),
            );
      }

      for (final r in rowsFor('audit_logs')) {
        await _db.into(_db.auditLogs).insert(
              AuditLogsCompanion.insert(
                id: r['id']! as String,
                entityType: r['entity_type']! as String,
                entityId: r['entity_id']! as String,
                actionType: r['action_type']! as String,
                oldValueJson: drift.Value(r['old_value_json'] as String?),
                newValueJson: drift.Value(r['new_value_json'] as String?),
                reason: drift.Value(r['reason'] as String?),
                previousEntryHash: drift.Value(r['previous_entry_hash'] as String?),
                entryHash: r['entry_hash']! as String,
                performedAtUtc: r['performed_at_utc']! as int,
              ),
            );
      }

      for (final r in rowsFor('bill_reconciliations')) {
        await _db.into(_db.billReconciliations).insert(
              BillReconciliationsCompanion.insert(
                id: r['id']! as String,
                messId: r['mess_id']! as String,
                billingPeriodStartUtc: r['billing_period_start_utc']! as int,
                billingPeriodEndUtc: r['billing_period_end_utc']! as int,
                reportedAmountPaise: r['reported_amount_paise']! as int,
                recordedConsumptionAmountPaise:
                    r['recorded_consumption_amount_paise']! as int,
                differencePaise: r['difference_paise']! as int,
                notes: drift.Value((r['notes'] as String?) ?? ''),
                billDateUtc: r['bill_date_utc']! as int,
                createdAtUtc: r['created_at_utc']! as int,
                updatedAtUtc: r['updated_at_utc']! as int,
              ),
            );
      }

      for (final r in rowsFor('bill_payments')) {
        await _db.into(_db.billPayments).insert(
              BillPaymentsCompanion.insert(
                id: r['id']! as String,
                messId: r['mess_id']! as String,
                reconciliationId: drift.Value(r['reconciliation_id'] as String?),
                amountPaise: r['amount_paise']! as int,
                paidAtUtc: r['paid_at_utc']! as int,
                paymentMethod: drift.Value((r['payment_method'] as String?) ?? 'Cash'),
                referenceNote: drift.Value((r['reference_note'] as String?) ?? ''),
                createdAtUtc: r['created_at_utc']! as int,
              ),
            );
      }

      for (final r in rowsFor('budgets')) {
        await _db.into(_db.budgets).insert(
              BudgetsCompanion.insert(
                id: r['id']! as String,
                scopeType: r['scope_type']! as String,
                messId: drift.Value(r['mess_id'] as String?),
                categoryId: drift.Value(r['category_id'] as String?),
                monthlyLimitPaise: r['monthly_limit_paise']! as int,
                warningThresholdPercent:
                    drift.Value((r['warning_threshold_percent'] as int?) ?? 80),
                isActive: drift.Value((r['is_active'] as bool?) ?? true),
                createdAtUtc: r['created_at_utc']! as int,
                updatedAtUtc: r['updated_at_utc']! as int,
              ),
            );
      }

      for (final r in rowsFor('menu_import_records')) {
        await _db.into(_db.menuImportRecords).insert(
              MenuImportRecordsCompanion.insert(
                id: r['id']! as String,
                messId: r['mess_id']! as String,
                originMessId: r['origin_mess_id']! as String,
                importedRevision: r['imported_revision']! as int,
                payloadChecksum: r['payload_checksum']! as String,
                creatorLabel: drift.Value(r['creator_label'] as String?),
                creatorFingerprint: drift.Value(r['creator_fingerprint'] as String?),
                signatureStatus:
                    drift.Value((r['signature_status'] as String?) ?? 'UNSIGNED'),
                importedAtUtc: r['imported_at_utc']! as int,
              ),
            );
      }

      await _db.consumptionDao.seedDefaultMealSessions();
      final fkOk = await _db.checkForeignKeysValid();
      if (!fkOk) {
        throw const IntegrityException(
          'Restored backup failed SQLite foreign key integrity verification.',
        );
      }

      await _db.auditDao.recordEvent(
        entityType: 'backup',
        entityId: 'local_restore',
        actionType: 'RESTORE',
        newValue: {
          'backup_created_at_utc': inspected.manifest.createdAtUtc,
          'checksum': actualChecksum,
        },
      );
    });

    final prefsRaw = payloadMap['preferences'];
    if (prefsRaw is Map) {
      await _prefs.restoreFromMap(
        prefsRaw.map((k, v) => MapEntry(k.toString(), v)),
      );
    }

    return safetyBackupPath;
  }

  Future<Map<String, Object?>> _collectFullDatabasePayload() async {
    final messes = await _db.select(_db.messes).get();
    final categories = await _db.select(_db.menuCategories).get();
    final items = await _db.select(_db.menuItems).get();
    final itemPrices = await _db.select(_db.menuItemPriceHistory).get();
    final packages = await _db.select(_db.mealPackages).get();
    final pkgComps = await _db.select(_db.mealPackageComponents).get();
    final pkgPrices = await _db.select(_db.mealPackagePriceHistory).get();
    final sessions = await _db.select(_db.mealSessions).get();
    final txs = await _db.select(_db.consumptionTransactions).get();
    final txComps = await _db.select(_db.packageConsumptionComponents).get();
    final audits = await _db.select(_db.auditLogs).get();
    final recons = await _db.select(_db.billReconciliations).get();
    final payments = await _db.select(_db.billPayments).get();
    final budgets = await _db.select(_db.budgets).get();
    final imports = await _db.select(_db.menuImportRecords).get();

    return {
      'preferences': _prefs.exportToMap(),
      'tables': {
        'messes': messes
            .map((m) => {
                  'id': m.id,
                  'name': m.name,
                  'description': m.description,
                  'location': m.location,
                  'currency_code': m.currencyCode,
                  'timezone': m.timezone,
                  'origin_mess_id': m.originMessId,
                  'source_revision': m.sourceRevision,
                  'is_imported': m.isImported,
                  'is_archived': m.isArchived,
                  'creator_label': m.creatorLabel,
                  'notes': m.notes,
                  'created_at_utc': m.createdAtUtc,
                  'updated_at_utc': m.updatedAtUtc,
                  'last_imported_at_utc': m.lastImportedAtUtc,
                })
            .toList(),
        'menu_categories': categories
            .map((c) => {
                  'id': c.id,
                  'mess_id': c.messId,
                  'name': c.name,
                  'description': c.description,
                  'display_order': c.displayOrder,
                  'is_archived': c.isArchived,
                  'created_at_utc': c.createdAtUtc,
                  'updated_at_utc': c.updatedAtUtc,
                })
            .toList(),
        'menu_items': items
            .map((i) => {
                  'id': i.id,
                  'mess_id': i.messId,
                  'category_id': i.categoryId,
                  'item_name': i.itemName,
                  'description': i.description,
                  'default_unit': i.defaultUnit,
                  'display_order': i.displayOrder,
                  'is_active': i.isActive,
                  'created_at_utc': i.createdAtUtc,
                  'updated_at_utc': i.updatedAtUtc,
                  'archived_at_utc': i.archivedAtUtc,
                })
            .toList(),
        'menu_item_price_history': itemPrices
            .map((p) => {
                  'id': p.id,
                  'mess_id': p.messId,
                  'menu_item_id': p.menuItemId,
                  'price_in_paise': p.priceInPaise,
                  'effective_from_utc': p.effectiveFromUtc,
                  'effective_until_utc': p.effectiveUntilUtc,
                  'price_revision': p.priceRevision,
                  'created_at_utc': p.createdAtUtc,
                })
            .toList(),
        'meal_packages': packages
            .map((p) => {
                  'id': p.id,
                  'mess_id': p.messId,
                  'package_name': p.packageName,
                  'description': p.description,
                  'is_active': p.isActive,
                  'created_at_utc': p.createdAtUtc,
                  'updated_at_utc': p.updatedAtUtc,
                  'archived_at_utc': p.archivedAtUtc,
                })
            .toList(),
        'meal_package_components': pkgComps
            .map((c) => {
                  'id': c.id,
                  'package_id': c.packageId,
                  'menu_item_id': c.menuItemId,
                  'default_quantity_milli': c.defaultQuantityMilli,
                  'unit_snapshot': c.unitSnapshot,
                })
            .toList(),
        'meal_package_price_history': pkgPrices
            .map((p) => {
                  'id': p.id,
                  'mess_id': p.messId,
                  'package_id': p.packageId,
                  'price_in_paise': p.priceInPaise,
                  'effective_from_utc': p.effectiveFromUtc,
                  'effective_until_utc': p.effectiveUntilUtc,
                  'price_revision': p.priceRevision,
                  'created_at_utc': p.createdAtUtc,
                })
            .toList(),
        'meal_sessions': sessions
            .map((s) => {
                  'id': s.id,
                  'name': s.name,
                  'display_order': s.displayOrder,
                  'is_default': s.isDefault,
                  'is_archived': s.isArchived,
                  'created_at_utc': s.createdAtUtc,
                })
            .toList(),
        'consumption_transactions': txs
            .map((t) => {
                  'id': t.id,
                  'mess_id': t.messId,
                  'transaction_type': t.transactionType,
                  'menu_item_id': t.menuItemId,
                  'meal_package_id': t.mealPackageId,
                  'meal_session_id': t.mealSessionId,
                  'meal_session_name_snapshot': t.mealSessionNameSnapshot,
                  'item_name_snapshot': t.itemNameSnapshot,
                  'category_name_snapshot': t.categoryNameSnapshot,
                  'package_name_snapshot': t.packageNameSnapshot,
                  'quantity_milli': t.quantityMilli,
                  'unit_snapshot': t.unitSnapshot,
                  'unit_price_paise': t.unitPricePaise,
                  'total_price_paise': t.totalPricePaise,
                  'price_source': t.priceSource,
                  'price_revision': t.priceRevision,
                  'consumed_at_utc': t.consumedAtUtc,
                  'local_timezone': t.localTimezone,
                  'notes': t.notes,
                  'transaction_status': t.transactionStatus,
                  'superseded_by_transaction_id': t.supersededByTransactionId,
                  'correction_reason': t.correctionReason,
                  'import_status': t.importStatus,
                  'idempotency_key': t.idempotencyKey,
                  'created_at_utc': t.createdAtUtc,
                  'updated_at_utc': t.updatedAtUtc,
                })
            .toList(),
        'package_consumption_components': txComps
            .map((c) => {
                  'id': c.id,
                  'package_transaction_id': c.packageTransactionId,
                  'menu_item_origin_id': c.menuItemOriginId,
                  'item_name_snapshot': c.itemNameSnapshot,
                  'quantity_milli': c.quantityMilli,
                  'unit_snapshot': c.unitSnapshot,
                })
            .toList(),
        'audit_logs': audits
            .map((a) => {
                  'id': a.id,
                  'entity_type': a.entityType,
                  'entity_id': a.entityId,
                  'action_type': a.actionType,
                  'old_value_json': a.oldValueJson,
                  'new_value_json': a.newValueJson,
                  'reason': a.reason,
                  'previous_entry_hash': a.previousEntryHash,
                  'entry_hash': a.entryHash,
                  'performed_at_utc': a.performedAtUtc,
                })
            .toList(),
        'bill_reconciliations': recons
            .map((r) => {
                  'id': r.id,
                  'mess_id': r.messId,
                  'billing_period_start_utc': r.billingPeriodStartUtc,
                  'billing_period_end_utc': r.billingPeriodEndUtc,
                  'reported_amount_paise': r.reportedAmountPaise,
                  'recorded_consumption_amount_paise': r.recordedConsumptionAmountPaise,
                  'difference_paise': r.differencePaise,
                  'notes': r.notes,
                  'bill_date_utc': r.billDateUtc,
                  'created_at_utc': r.createdAtUtc,
                  'updated_at_utc': r.updatedAtUtc,
                })
            .toList(),
        'bill_payments': payments
            .map((p) => {
                  'id': p.id,
                  'mess_id': p.messId,
                  'reconciliation_id': p.reconciliationId,
                  'amount_paise': p.amountPaise,
                  'paid_at_utc': p.paidAtUtc,
                  'payment_method': p.paymentMethod,
                  'reference_note': p.referenceNote,
                  'created_at_utc': p.createdAtUtc,
                })
            .toList(),
        'budgets': budgets
            .map((b) => {
                  'id': b.id,
                  'scope_type': b.scopeType,
                  'mess_id': b.messId,
                  'category_id': b.categoryId,
                  'monthly_limit_paise': b.monthlyLimitPaise,
                  'warning_threshold_percent': b.warningThresholdPercent,
                  'is_active': b.isActive,
                  'created_at_utc': b.createdAtUtc,
                  'updated_at_utc': b.updatedAtUtc,
                })
            .toList(),
        'menu_import_records': imports
            .map((r) => {
                  'id': r.id,
                  'mess_id': r.messId,
                  'origin_mess_id': r.originMessId,
                  'imported_revision': r.importedRevision,
                  'payload_checksum': r.payloadChecksum,
                  'creator_label': r.creatorLabel,
                  'creator_fingerprint': r.creatorFingerprint,
                  'signature_status': r.signatureStatus,
                  'imported_at_utc': r.importedAtUtc,
                })
            .toList(),
      },
    };
  }

  Future<Map<String, Object?>> _encryptBytes(List<int> plaintext, String password) async {
    final rng = Random.secure();
    final salt = List<int>.generate(16, (_) => rng.nextInt(256));
    final nonce = List<int>.generate(12, (_) => rng.nextInt(256));
    final secretKey = await _pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: salt,
    );
    final box = await _aesGcm.encrypt(
      plaintext,
      secretKey: secretKey,
      nonce: nonce,
    );
    return {
      'kdf': 'PBKDF2-HMAC-SHA256',
      'iterations': pbkdf2Iterations,
      'cipher': 'AES-256-GCM',
      'salt': base64Encode(salt),
      'nonce': base64Encode(box.nonce),
      'mac': base64Encode(box.mac.bytes),
      'ciphertext': base64Encode(box.cipherText),
    };
  }

  Future<Uint8List> _decryptBytes(Map<String, Object?> env, String password) async {
    try {
      final salt = base64Decode(env['salt']! as String);
      final nonce = base64Decode(env['nonce']! as String);
      final macBytes = base64Decode(env['mac']! as String);
      final cipherText = base64Decode(env['ciphertext']! as String);
      final secretKey = await _pbkdf2.deriveKey(
        secretKey: SecretKey(utf8.encode(password)),
        nonce: salt,
      );
      final plain = await _aesGcm.decrypt(
        SecretBox(cipherText, nonce: nonce, mac: Mac(macBytes)),
        secretKey: secretKey,
      );
      return Uint8List.fromList(plain);
    } catch (e) {
      throw BackupException(
        'Incorrect backup password or corrupted encrypted backup.',
        cause: e,
      );
    }
  }
}
