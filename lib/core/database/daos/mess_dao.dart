import 'package:drift/drift.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/tables.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';

part 'mess_dao.g.dart';

@DriftAccessor(tables: [Messes, ConsumptionTransactions, BillReconciliations])
class MessDao extends DatabaseAccessor<AppDatabase> with _$MessDaoMixin {
  MessDao(super.db);

  Stream<List<Mess>> watchMesses({bool includeArchived = false}) {
    final query = select(messes);
    if (!includeArchived) {
      query.where((t) => t.isArchived.equals(false));
    }
    query.orderBy([
      (t) => OrderingTerm(expression: t.isArchived, mode: OrderingMode.asc),
      (t) => OrderingTerm(expression: t.createdAtUtc, mode: OrderingMode.asc),
    ]);
    return query.watch();
  }

  Future<List<Mess>> getAllMesses({bool includeArchived = false}) {
    final query = select(messes);
    if (!includeArchived) {
      query.where((t) => t.isArchived.equals(false));
    }
    query.orderBy([
      (t) => OrderingTerm(expression: t.isArchived, mode: OrderingMode.asc),
      (t) => OrderingTerm(expression: t.createdAtUtc, mode: OrderingMode.asc),
    ]);
    return query.get();
  }

  Future<Mess?> getMessById(String id) {
    return (select(messes)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<Mess?> findByOriginMessId(String originMessId) {
    return (select(messes)..where((t) => t.originMessId.equals(originMessId)))
        .getSingleOrNull();
  }

  Future<Mess> createMess({
    required String name,
    String description = '',
    String location = '',
    String currencyCode = 'INR',
    String timezone = TimezoneHelper.defaultTimezone,
    String notes = '',
    String? creatorLabel,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw const ValidationException('Mess name is required.');
    }
    if (!TimezoneHelper.isValidTimezone(timezone)) {
      throw const ValidationException('Invalid timezone selected.');
    }

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = IdGenerator.newId();
    return transaction(() async {
      await into(messes).insert(
        MessesCompanion.insert(
          id: id,
          name: trimmedName,
          description: Value(description.trim()),
          location: Value(location.trim()),
          currencyCode: Value(currencyCode.trim().toUpperCase()),
          timezone: Value(timezone),
          originMessId: Value(id),
          sourceRevision: const Value(1),
          isImported: const Value(false),
          isArchived: const Value(false),
          creatorLabel: Value(creatorLabel?.trim().isEmpty == true ? null : creatorLabel?.trim()),
          notes: Value(notes.trim()),
          createdAtUtc: now,
          updatedAtUtc: now,
        ),
      );
      await db.auditDao.recordEvent(
        entityType: 'mess',
        entityId: id,
        actionType: 'CREATE',
        newValue: {
          'name': trimmedName,
          'currency_code': currencyCode.trim().toUpperCase(),
          'timezone': timezone,
        },
        performedAtUtc: now,
      );
      return (await getMessById(id))!;
    });
  }

  Future<void> updateMess({
    required String id,
    required String name,
    String description = '',
    String location = '',
    String currencyCode = 'INR',
    String timezone = TimezoneHelper.defaultTimezone,
    String notes = '',
    String? creatorLabel,
    bool confirmCurrencyChange = false,
  }) async {
    final existing = await getMessById(id);
    if (existing == null) {
      throw const ValidationException('Mess not found.');
    }
    if (existing.isImported) {
      throw const ValidationException(
        'Imported menus are read-only. Clone as your own mess to edit.',
      );
    }
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw const ValidationException('Mess name is required.');
    }
    if (!TimezoneHelper.isValidTimezone(timezone)) {
      throw const ValidationException('Invalid timezone selected.');
    }

    final nextCurrency = currencyCode.trim().toUpperCase();
    if (existing.currencyCode != nextCurrency) {
      final hasTx = await hasFinancialRecords(id);
      if (hasTx && !confirmCurrencyChange) {
        throw const ValidationException(
          'This mess already has financial records. Confirm currency change explicitly; existing minor-unit figures will not be converted.',
        );
      }
    }

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await transaction(() async {
      await (update(messes)..where((t) => t.id.equals(id))).write(
        MessesCompanion(
          name: Value(trimmedName),
          description: Value(description.trim()),
          location: Value(location.trim()),
          currencyCode: Value(nextCurrency),
          timezone: Value(timezone),
          creatorLabel: Value(creatorLabel?.trim().isEmpty == true ? null : creatorLabel?.trim()),
          notes: Value(notes.trim()),
          updatedAtUtc: Value(now),
        ),
      );
      await db.auditDao.recordEvent(
        entityType: 'mess',
        entityId: id,
        actionType: 'UPDATE',
        oldValue: {
          'name': existing.name,
          'currency_code': existing.currencyCode,
          'timezone': existing.timezone,
        },
        newValue: {
          'name': trimmedName,
          'currency_code': nextCurrency,
          'timezone': timezone,
        },
        performedAtUtc: now,
      );
    });
  }

  Future<bool> hasFinancialRecords(String messId) async {
    final txCount = await (selectOnly(consumptionTransactions)
          ..addColumns([consumptionTransactions.id.count()])
          ..where(consumptionTransactions.messId.equals(messId)))
        .map((row) => row.read(consumptionTransactions.id.count()) ?? 0)
        .getSingle();
    if (txCount > 0) return true;
    final reconCount = await (selectOnly(billReconciliations)
          ..addColumns([billReconciliations.id.count()])
          ..where(billReconciliations.messId.equals(messId)))
        .map((row) => row.read(billReconciliations.id.count()) ?? 0)
        .getSingle();
    return reconCount > 0;
  }

  Future<void> setArchived(String id, bool archived) async {
    final existing = await getMessById(id);
    if (existing == null) return;
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await transaction(() async {
      await (update(messes)..where((t) => t.id.equals(id))).write(
        MessesCompanion(
          isArchived: Value(archived),
          updatedAtUtc: Value(now),
        ),
      );
      await db.auditDao.recordEvent(
        entityType: 'mess',
        entityId: id,
        actionType: archived ? 'ARCHIVE' : 'RESTORE',
        oldValue: {'is_archived': existing.isArchived},
        newValue: {'is_archived': archived},
        performedAtUtc: now,
      );
    });
  }

  /// Safely deletes a mess ONLY if it has zero consumption or reconciliation records.
  /// Messes with financial history must be archived rather than silently destroyed.
  Future<void> deleteMessLocallyIfEmpty(String id) async {
    final existing = await getMessById(id);
    if (existing == null) return;
    if (await hasFinancialRecords(id)) {
      throw const ValidationException(
        'Cannot delete a mess with existing financial or reconciliation history. Archive it or export a backup first.',
      );
    }
    await transaction(() async {
      // Remove any menu definitions belonging solely to this empty mess.
      await customStatement('DELETE FROM meal_package_price_history WHERE mess_id = ?', [id]);
      await customStatement(
        'DELETE FROM meal_package_components WHERE package_id IN (SELECT id FROM meal_packages WHERE mess_id = ?)',
        [id],
      );
      await customStatement('DELETE FROM meal_packages WHERE mess_id = ?', [id]);
      await customStatement('DELETE FROM menu_item_price_history WHERE mess_id = ?', [id]);
      await customStatement('DELETE FROM menu_items WHERE mess_id = ?', [id]);
      await customStatement('DELETE FROM menu_categories WHERE mess_id = ?', [id]);
      await customStatement('DELETE FROM budgets WHERE mess_id = ?', [id]);
      await customStatement('DELETE FROM menu_import_records WHERE mess_id = ?', [id]);
      await (delete(messes)..where((t) => t.id.equals(id))).go();
      await db.auditDao.recordEvent(
        entityType: 'mess',
        entityId: id,
        actionType: 'DELETE_EMPTY_MESS',
        oldValue: {'name': existing.name},
      );
    });
  }

  Future<void> bumpRevision(String messId, int nowUtc) async {
    await customStatement(
      'UPDATE messes SET source_revision = source_revision + 1, updated_at_utc = ? WHERE id = ?',
      [nowUtc, messId],
    );
  }
}
