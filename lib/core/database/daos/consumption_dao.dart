import 'package:drift/drift.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/database/tables.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';

part 'consumption_dao.g.dart';

class IndividualConsumptionInput {
  const IndividualConsumptionInput({
    required this.menuItemId,
    required this.quantityMilli,
    this.manualUnitPricePaise,
    this.explicitPriceSource,
    this.notes = '',
  });

  final String menuItemId;
  final int quantityMilli;
  final int? manualUnitPricePaise;
  final PriceSource? explicitPriceSource;
  final String notes;
}

class PackageConsumptionInput {
  const PackageConsumptionInput({
    required this.packageId,
    required this.quantityMilli,
    this.manualUnitPricePaise,
    this.explicitPriceSource,
    this.notes = '',
  });

  final String packageId;
  final int quantityMilli;
  final int? manualUnitPricePaise;
  final PriceSource? explicitPriceSource;
  final String notes;
}

enum HistorySortOrder {
  newestFirst,
  oldestFirst,
  highestExpenditure,
  lowestExpenditure,
  alphabetical,
}

class HistoryFilter {
  const HistoryFilter({
    this.messId,
    this.startUtcMs,
    this.endUtcMs,
    this.categoryName,
    this.menuItemId,
    this.mealPackageId,
    this.mealSessionId,
    this.minTotalPaise,
    this.maxTotalPaise,
    this.transactionType,
    this.transactionStatus,
    this.searchQuery,
    this.sortOrder = HistorySortOrder.newestFirst,
  });

  final String? messId;
  final int? startUtcMs;
  final int? endUtcMs;
  final String? categoryName;
  final String? menuItemId;
  final String? mealPackageId;
  final String? mealSessionId;
  final int? minTotalPaise;
  final int? maxTotalPaise;
  final TransactionType? transactionType;
  final TransactionStatus? transactionStatus;
  final String? searchQuery;
  final HistorySortOrder sortOrder;
}

class MessSummaryMetrics {
  const MessSummaryMetrics({
    required this.totalPaise,
    required this.entryCount,
  });

  final int totalPaise;
  final int entryCount;
}

class ItemBreakdownRow {
  const ItemBreakdownRow({
    required this.itemName,
    required this.unit,
    required this.totalQuantityMilli,
    required this.totalPaise,
    required this.entryCount,
  });

  final String itemName;
  final String unit;
  final int totalQuantityMilli;
  final int totalPaise;
  final int entryCount;
}

class CategoryBreakdownRow {
  const CategoryBreakdownRow({
    required this.categoryName,
    required this.totalPaise,
    required this.entryCount,
  });

  final String categoryName;
  final int totalPaise;
  final int entryCount;
}

class PackageBreakdownRow {
  const PackageBreakdownRow({
    required this.packageName,
    required this.totalQuantityMilli,
    required this.totalPaise,
    required this.entryCount,
  });

  final String packageName;
  final int totalQuantityMilli;
  final int totalPaise;
  final int entryCount;
}

@DriftAccessor(tables: [
  Messes,
  MenuCategories,
  MenuItems,
  MealPackages,
  MealPackageComponents,
  MealSessions,
  ConsumptionTransactions,
  PackageConsumptionComponents,
])
class ConsumptionDao extends DatabaseAccessor<AppDatabase> with _$ConsumptionDaoMixin {
  ConsumptionDao(super.db);

  static const List<String> _defaultSessionNames = [
    'Breakfast',
    'Mid-morning',
    'Lunch',
    'Evening snacks',
    'Dinner',
    'Late-night',
  ];

  Future<void> seedDefaultMealSessions() async {
    final existing = await select(mealSessions).get();
    if (existing.isNotEmpty) return;
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    for (var i = 0; i < _defaultSessionNames.length; i++) {
      await into(mealSessions).insert(
        MealSessionsCompanion.insert(
          id: IdGenerator.newId(),
          name: _defaultSessionNames[i],
          displayOrder: Value(i),
          isDefault: const Value(true),
          isArchived: const Value(false),
          createdAtUtc: now,
        ),
      );
    }
  }

  Stream<List<MealSession>> watchMealSessions({bool includeArchived = false}) {
    final query = select(mealSessions);
    if (!includeArchived) {
      query.where((t) => t.isArchived.equals(false));
    }
    query.orderBy([
      (t) => OrderingTerm(expression: t.displayOrder, mode: OrderingMode.asc),
      (t) => OrderingTerm(expression: t.name, mode: OrderingMode.asc),
    ]);
    return query.watch();
  }

  Future<List<MealSession>> getMealSessions({bool includeArchived = false}) {
    final query = select(mealSessions);
    if (!includeArchived) {
      query.where((t) => t.isArchived.equals(false));
    }
    query.orderBy([
      (t) => OrderingTerm(expression: t.displayOrder, mode: OrderingMode.asc),
      (t) => OrderingTerm(expression: t.name, mode: OrderingMode.asc),
    ]);
    return query.get();
  }

  Future<MealSession> createMealSession(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw const ValidationException('Meal session name is required.');
    }
    final existing = await getMealSessions(includeArchived: true);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = IdGenerator.newId();
    await into(mealSessions).insert(
      MealSessionsCompanion.insert(
        id: id,
        name: trimmed,
        displayOrder: Value(existing.length),
        isDefault: const Value(false),
        isArchived: const Value(false),
        createdAtUtc: now,
      ),
    );
    return (select(mealSessions)..where((t) => t.id.equals(id))).getSingle();
  }

  Future<void> setMealSessionArchived(String id, bool archived) async {
    await (update(mealSessions)..where((t) => t.id.equals(id))).write(
      MealSessionsCompanion(isArchived: Value(archived)),
    );
  }

  /// Atomically records one or more individual items and/or meal packages for a single mess.
  /// Prevents duplicate submission via [batchIdempotencyKey], snapshots item/package names
  /// and prices, and stores package component snapshots without double-charging them.
  Future<List<ConsumptionTransaction>> recordBatchConsumption({
    required String messId,
    required int consumedAtUtc,
    required String batchIdempotencyKey,
    String? mealSessionId,
    String batchNotes = '',
    List<IndividualConsumptionInput> items = const [],
    List<PackageConsumptionInput> packages = const [],
  }) async {
    if (items.isEmpty && packages.isEmpty) {
      throw const ValidationException('Select at least one item or meal package.');
    }
    final mess = await db.messDao.getMessById(messId);
    if (mess == null) {
      throw const ValidationException('Selected mess does not exist.');
    }

    MealSession? session;
    if (mealSessionId != null) {
      session = await (select(mealSessions)..where((t) => t.id.equals(mealSessionId)))
          .getSingleOrNull();
    }

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final saved = <ConsumptionTransaction>[];

    return transaction(() async {
      // Check batch duplicate prefix
      final existingKey = await (select(consumptionTransactions)
            ..where((t) => t.idempotencyKey.like('$batchIdempotencyKey:%'))
            ..limit(1))
          .getSingleOrNull();
      if (existingKey != null) {
        throw const DuplicateSubmissionException('This consumption entry was already saved.');
      }

      var index = 0;

      for (final input in items) {
        if (input.quantityMilli <= 0) {
          throw const ValidationException('Quantity must be greater than zero.');
        }
        final item = await (select(menuItems)..where((t) => t.id.equals(input.menuItemId)))
            .getSingleOrNull();
        if (item == null || item.messId != messId) {
          throw const ValidationException(
            'Menu item not found or belongs to a different mess.',
          );
        }
        final category = await (select(menuCategories)
              ..where((t) => t.id.equals(item.categoryId)))
            .getSingleOrNull();

        final applicable = await db.menuDao.getApplicablePrice(item.id, consumedAtUtc);
        final int unitPricePaise;
        final int priceRevision;
        final PriceSource source;

        if (input.manualUnitPricePaise != null) {
          if (input.manualUnitPricePaise! < 0) {
            throw const ValidationException('Price cannot be negative.');
          }
          unitPricePaise = input.manualUnitPricePaise!;
          priceRevision = applicable?.priceRevision ?? mess.sourceRevision;
          source = input.explicitPriceSource ?? PriceSource.manualOverride;
        } else if (applicable != null) {
          unitPricePaise = applicable.priceInPaise;
          priceRevision = applicable.priceRevision;
          if (input.explicitPriceSource != null) {
            source = input.explicitPriceSource!;
          } else if (mess.isImported) {
            source = PriceSource.importedShared;
          } else if (applicable.effectiveUntilUtc != null) {
            source = PriceSource.historicalSelected;
          } else {
            source = PriceSource.currentLocal;
          }
        } else {
          throw ValidationException(
            'No price found for "${item.itemName}" at the selected date/time. Enter a manual price or configure its menu price.',
          );
        }

        final totalPaise = MoneyMath.calculateTotalPaise(
          unitPricePaise: unitPricePaise,
          quantityMilli: input.quantityMilli,
        );
        final txId = IdGenerator.newId();
        final noteText = input.notes.trim().isNotEmpty ? input.notes.trim() : batchNotes.trim();

        await into(consumptionTransactions).insert(
          ConsumptionTransactionsCompanion.insert(
            id: txId,
            messId: messId,
            transactionType: TransactionType.individualItem.dbValue,
            menuItemId: Value(item.id),
            mealPackageId: const Value(null),
            mealSessionId: Value(session?.id),
            mealSessionNameSnapshot: Value(session?.name),
            itemNameSnapshot: item.itemName,
            categoryNameSnapshot: Value(category?.name ?? ''),
            packageNameSnapshot: const Value(null),
            quantityMilli: input.quantityMilli,
            unitSnapshot: item.defaultUnit,
            unitPricePaise: unitPricePaise,
            totalPricePaise: totalPaise,
            priceSource: source.dbValue,
            priceRevision: Value(priceRevision),
            consumedAtUtc: consumedAtUtc,
            localTimezone: Value(mess.timezone),
            notes: Value(noteText),
            transactionStatus: Value(TransactionStatus.active.dbValue),
            importStatus: Value(RecordImportStatus.local.dbValue),
            idempotencyKey: '$batchIdempotencyKey:${index++}',
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );

        await db.auditDao.recordEvent(
          entityType: 'consumption_transaction',
          entityId: txId,
          actionType: 'CREATE',
          newValue: {
            'mess_id': messId,
            'type': TransactionType.individualItem.dbValue,
            'item_name': item.itemName,
            'quantity_milli': input.quantityMilli,
            'unit_price_paise': unitPricePaise,
            'total_price_paise': totalPaise,
            'consumed_at_utc': consumedAtUtc,
          },
          performedAtUtc: now,
        );

        final inserted = await (select(consumptionTransactions)
              ..where((t) => t.id.equals(txId)))
            .getSingle();
        saved.add(inserted);
      }

      for (final pkgInput in packages) {
        if (pkgInput.quantityMilli <= 0) {
          throw const ValidationException('Package quantity must be greater than zero.');
        }
        final pkg = await (select(mealPackages)
              ..where((t) => t.id.equals(pkgInput.packageId)))
            .getSingleOrNull();
        if (pkg == null || pkg.messId != messId) {
          throw const ValidationException(
            'Meal package not found or belongs to a different mess.',
          );
        }

        final applicable =
            await db.mealPackageDao.getApplicablePackagePrice(pkg.id, consumedAtUtc);
        final int unitPricePaise;
        final int priceRevision;
        final PriceSource source;

        if (pkgInput.manualUnitPricePaise != null) {
          if (pkgInput.manualUnitPricePaise! < 0) {
            throw const ValidationException('Price cannot be negative.');
          }
          unitPricePaise = pkgInput.manualUnitPricePaise!;
          priceRevision = applicable?.priceRevision ?? mess.sourceRevision;
          source = pkgInput.explicitPriceSource ?? PriceSource.manualOverride;
        } else if (applicable != null) {
          unitPricePaise = applicable.priceInPaise;
          priceRevision = applicable.priceRevision;
          if (pkgInput.explicitPriceSource != null) {
            source = pkgInput.explicitPriceSource!;
          } else if (mess.isImported) {
            source = PriceSource.importedShared;
          } else if (applicable.effectiveUntilUtc != null) {
            source = PriceSource.historicalSelected;
          } else {
            source = PriceSource.currentLocal;
          }
        } else {
          throw ValidationException(
            'No price found for package "${pkg.packageName}" at the selected date/time.',
          );
        }

        final totalPaise = MoneyMath.calculateTotalPaise(
          unitPricePaise: unitPricePaise,
          quantityMilli: pkgInput.quantityMilli,
        );
        final txId = IdGenerator.newId();
        final noteText =
            pkgInput.notes.trim().isNotEmpty ? pkgInput.notes.trim() : batchNotes.trim();

        await into(consumptionTransactions).insert(
          ConsumptionTransactionsCompanion.insert(
            id: txId,
            messId: messId,
            transactionType: TransactionType.mealPackage.dbValue,
            menuItemId: const Value(null),
            mealPackageId: Value(pkg.id),
            mealSessionId: Value(session?.id),
            mealSessionNameSnapshot: Value(session?.name),
            itemNameSnapshot: pkg.packageName,
            categoryNameSnapshot: const Value('Meal Package'),
            packageNameSnapshot: Value(pkg.packageName),
            quantityMilli: pkgInput.quantityMilli,
            unitSnapshot: 'package',
            unitPricePaise: unitPricePaise,
            totalPricePaise: totalPaise,
            priceSource: source.dbValue,
            priceRevision: Value(priceRevision),
            consumedAtUtc: consumedAtUtc,
            localTimezone: Value(mess.timezone),
            notes: Value(noteText),
            transactionStatus: Value(TransactionStatus.active.dbValue),
            importStatus: Value(RecordImportStatus.local.dbValue),
            idempotencyKey: '$batchIdempotencyKey:${index++}',
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );

        // Snapshot included package components without double-charging them.
        final comps = await (select(mealPackageComponents)
              ..where((t) => t.packageId.equals(pkg.id)))
            .get();
        for (final comp in comps) {
          final item = await (select(menuItems)
                ..where((t) => t.id.equals(comp.menuItemId)))
              .getSingleOrNull();
          await into(packageConsumptionComponents).insert(
            PackageConsumptionComponentsCompanion.insert(
              id: IdGenerator.newId(),
              packageTransactionId: txId,
              menuItemOriginId: Value(comp.menuItemId),
              itemNameSnapshot: item?.itemName ?? 'Menu item',
              quantityMilli: comp.defaultQuantityMilli,
              unitSnapshot: comp.unitSnapshot,
            ),
          );
        }

        await db.auditDao.recordEvent(
          entityType: 'consumption_transaction',
          entityId: txId,
          actionType: 'CREATE',
          newValue: {
            'mess_id': messId,
            'type': TransactionType.mealPackage.dbValue,
            'package_name': pkg.packageName,
            'quantity_milli': pkgInput.quantityMilli,
            'unit_price_paise': unitPricePaise,
            'total_price_paise': totalPaise,
            'consumed_at_utc': consumedAtUtc,
          },
          performedAtUtc: now,
        );

        final inserted = await (select(consumptionTransactions)
              ..where((t) => t.id.equals(txId)))
            .getSingle();
        saved.add(inserted);
      }

      return saved;
    });
  }

  /// Soft-voids an active transaction without removing historical financial records.
  Future<void> voidTransaction({
    required String transactionId,
    required String reason,
  }) async {
    final trimmedReason = reason.trim();
    if (trimmedReason.isEmpty) {
      throw const ValidationException('Please provide a reason for voiding this entry.');
    }
    final existing = await (select(consumptionTransactions)
          ..where((t) => t.id.equals(transactionId)))
        .getSingleOrNull();
    if (existing == null) {
      throw const ValidationException('Transaction not found.');
    }
    if (existing.transactionStatus != TransactionStatus.active.dbValue) {
      throw const ValidationException('Only active transactions can be voided.');
    }

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await transaction(() async {
      await (update(consumptionTransactions)..where((t) => t.id.equals(transactionId))).write(
        ConsumptionTransactionsCompanion(
          transactionStatus: Value(TransactionStatus.voided.dbValue),
          correctionReason: Value(trimmedReason),
          updatedAtUtc: Value(now),
        ),
      );
      await db.auditDao.recordEvent(
        entityType: 'consumption_transaction',
        entityId: transactionId,
        actionType: 'VOID',
        oldValue: {
          'status': existing.transactionStatus,
          'total_price_paise': existing.totalPricePaise,
        },
        newValue: {
          'status': TransactionStatus.voided.dbValue,
        },
        reason: trimmedReason,
        performedAtUtc: now,
      );
    });
  }

  /// Corrects an active transaction by marking it CORRECTED and creating a new ACTIVE replacement.
  Future<ConsumptionTransaction> correctTransaction({
    required String originalTransactionId,
    required int newQuantityMilli,
    required int newUnitPricePaise,
    required int newConsumedAtUtc,
    String? newMealSessionId,
    String? newNotes,
    required String reason,
  }) async {
    final trimmedReason = reason.trim();
    if (trimmedReason.isEmpty) {
      throw const ValidationException('Please provide a correction reason.');
    }
    if (newQuantityMilli <= 0 || newUnitPricePaise < 0) {
      throw const ValidationException('Quantity must be positive and price non-negative.');
    }
    final existing = await (select(consumptionTransactions)
          ..where((t) => t.id.equals(originalTransactionId)))
        .getSingleOrNull();
    if (existing == null) {
      throw const ValidationException('Transaction not found.');
    }
    if (existing.transactionStatus != TransactionStatus.active.dbValue) {
      throw const ValidationException('Only active transactions can be corrected.');
    }

    MealSession? session;
    if (newMealSessionId != null) {
      session = await (select(mealSessions)..where((t) => t.id.equals(newMealSessionId)))
          .getSingleOrNull();
    }

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final replacementId = IdGenerator.newId();
    final newTotalPaise = MoneyMath.calculateTotalPaise(
      unitPricePaise: newUnitPricePaise,
      quantityMilli: newQuantityMilli,
    );

    return transaction(() async {
      await (update(consumptionTransactions)
            ..where((t) => t.id.equals(originalTransactionId)))
          .write(
        ConsumptionTransactionsCompanion(
          transactionStatus: Value(TransactionStatus.corrected.dbValue),
          supersededByTransactionId: Value(replacementId),
          correctionReason: Value(trimmedReason),
          updatedAtUtc: Value(now),
        ),
      );

      final priceChanged = newUnitPricePaise != existing.unitPricePaise;
      await into(consumptionTransactions).insert(
        ConsumptionTransactionsCompanion.insert(
          id: replacementId,
          messId: existing.messId,
          transactionType: existing.transactionType,
          menuItemId: Value(existing.menuItemId),
          mealPackageId: Value(existing.mealPackageId),
          mealSessionId: Value(newMealSessionId != null ? session?.id : existing.mealSessionId),
          mealSessionNameSnapshot: Value(
            newMealSessionId != null ? session?.name : existing.mealSessionNameSnapshot,
          ),
          itemNameSnapshot: existing.itemNameSnapshot,
          categoryNameSnapshot: Value(existing.categoryNameSnapshot),
          packageNameSnapshot: Value(existing.packageNameSnapshot),
          quantityMilli: newQuantityMilli,
          unitSnapshot: existing.unitSnapshot,
          unitPricePaise: newUnitPricePaise,
          totalPricePaise: newTotalPaise,
          priceSource: priceChanged ? PriceSource.manualOverride.dbValue : existing.priceSource,
          priceRevision: Value(existing.priceRevision),
          consumedAtUtc: newConsumedAtUtc,
          localTimezone: Value(existing.localTimezone),
          notes: Value(newNotes ?? existing.notes),
          transactionStatus: Value(TransactionStatus.active.dbValue),
          correctionReason: Value(trimmedReason),
          importStatus: Value(existing.importStatus),
          idempotencyKey: 'correction:${IdGenerator.newId()}',
          createdAtUtc: now,
          updatedAtUtc: now,
        ),
      );

      // Copy package component snapshots if this was a package transaction.
      final existingComps = await (select(packageConsumptionComponents)
            ..where((t) => t.packageTransactionId.equals(originalTransactionId)))
          .get();
      for (final comp in existingComps) {
        await into(packageConsumptionComponents).insert(
          PackageConsumptionComponentsCompanion.insert(
            id: IdGenerator.newId(),
            packageTransactionId: replacementId,
            menuItemOriginId: Value(comp.menuItemOriginId),
            itemNameSnapshot: comp.itemNameSnapshot,
            quantityMilli: comp.quantityMilli,
            unitSnapshot: comp.unitSnapshot,
          ),
        );
      }

      await db.auditDao.recordEvent(
        entityType: 'consumption_transaction',
        entityId: originalTransactionId,
        actionType: 'CORRECT',
        oldValue: {
          'quantity_milli': existing.quantityMilli,
          'unit_price_paise': existing.unitPricePaise,
          'total_price_paise': existing.totalPricePaise,
          'consumed_at_utc': existing.consumedAtUtc,
        },
        newValue: {
          'replacement_id': replacementId,
          'quantity_milli': newQuantityMilli,
          'unit_price_paise': newUnitPricePaise,
          'total_price_paise': newTotalPaise,
          'consumed_at_utc': newConsumedAtUtc,
        },
        reason: trimmedReason,
        performedAtUtc: now,
      );

      return (select(consumptionTransactions)..where((t) => t.id.equals(replacementId)))
          .getSingle();
    });
  }

  Future<List<PackageConsumptionComponent>> getPackageComponentsForTransaction(
    String transactionId,
  ) {
    return (select(packageConsumptionComponents)
          ..where((t) => t.packageTransactionId.equals(transactionId)))
        .get();
  }

  SimpleSelectStatement<$ConsumptionTransactionsTable, ConsumptionTransaction> _buildFilteredSelect(
    HistoryFilter filter,
  ) {
    final query = select(consumptionTransactions);
    if (filter.messId != null) {
      query.where((t) => t.messId.equals(filter.messId!));
    }
    if (filter.startUtcMs != null) {
      query.where((t) => t.consumedAtUtc.isBiggerOrEqualValue(filter.startUtcMs!));
    }
    if (filter.endUtcMs != null) {
      query.where((t) => t.consumedAtUtc.isSmallerOrEqualValue(filter.endUtcMs!));
    }
    if (filter.categoryName != null && filter.categoryName!.isNotEmpty) {
      query.where((t) => t.categoryNameSnapshot.equals(filter.categoryName!));
    }
    if (filter.menuItemId != null) {
      query.where((t) => t.menuItemId.equals(filter.menuItemId!));
    }
    if (filter.mealPackageId != null) {
      query.where((t) => t.mealPackageId.equals(filter.mealPackageId!));
    }
    if (filter.mealSessionId != null) {
      query.where((t) => t.mealSessionId.equals(filter.mealSessionId!));
    }
    if (filter.minTotalPaise != null) {
      query.where((t) => t.totalPricePaise.isBiggerOrEqualValue(filter.minTotalPaise!));
    }
    if (filter.maxTotalPaise != null) {
      query.where((t) => t.totalPricePaise.isSmallerOrEqualValue(filter.maxTotalPaise!));
    }
    if (filter.transactionType != null) {
      query.where((t) => t.transactionType.equals(filter.transactionType!.dbValue));
    }
    if (filter.transactionStatus != null) {
      query.where((t) => t.transactionStatus.equals(filter.transactionStatus!.dbValue));
    }
    if (filter.searchQuery != null && filter.searchQuery!.trim().isNotEmpty) {
      final q = '%${filter.searchQuery!.trim()}%';
      query.where(
        (t) =>
            t.itemNameSnapshot.like(q) |
            t.categoryNameSnapshot.like(q) |
            t.notes.like(q),
      );
    }

    switch (filter.sortOrder) {
      case HistorySortOrder.newestFirst:
        query.orderBy([
          (t) => OrderingTerm(expression: t.consumedAtUtc, mode: OrderingMode.desc),
          (t) => OrderingTerm(expression: t.createdAtUtc, mode: OrderingMode.desc),
        ]);
      case HistorySortOrder.oldestFirst:
        query.orderBy([
          (t) => OrderingTerm(expression: t.consumedAtUtc, mode: OrderingMode.asc),
          (t) => OrderingTerm(expression: t.createdAtUtc, mode: OrderingMode.asc),
        ]);
      case HistorySortOrder.highestExpenditure:
        query.orderBy([
          (t) => OrderingTerm(expression: t.totalPricePaise, mode: OrderingMode.desc),
          (t) => OrderingTerm(expression: t.consumedAtUtc, mode: OrderingMode.desc),
        ]);
      case HistorySortOrder.lowestExpenditure:
        query.orderBy([
          (t) => OrderingTerm(expression: t.totalPricePaise, mode: OrderingMode.asc),
          (t) => OrderingTerm(expression: t.consumedAtUtc, mode: OrderingMode.desc),
        ]);
      case HistorySortOrder.alphabetical:
        query.orderBy([
          (t) => OrderingTerm(expression: t.itemNameSnapshot, mode: OrderingMode.asc),
          (t) => OrderingTerm(expression: t.consumedAtUtc, mode: OrderingMode.desc),
        ]);
    }
    return query;
  }

  Future<List<ConsumptionTransaction>> queryTransactions(
    HistoryFilter filter, {
    int limit = 50,
    int offset = 0,
  }) {
    final query = _buildFilteredSelect(filter)..limit(limit, offset: offset);
    return query.get();
  }

  Future<MessSummaryMetrics> getFilteredActiveSummary(HistoryFilter filter) async {
    final activeFilter = HistoryFilter(
      messId: filter.messId,
      startUtcMs: filter.startUtcMs,
      endUtcMs: filter.endUtcMs,
      categoryName: filter.categoryName,
      menuItemId: filter.menuItemId,
      mealPackageId: filter.mealPackageId,
      mealSessionId: filter.mealSessionId,
      minTotalPaise: filter.minTotalPaise,
      maxTotalPaise: filter.maxTotalPaise,
      transactionType: filter.transactionType,
      transactionStatus: TransactionStatus.active,
      searchQuery: filter.searchQuery,
    );

    final whereClauses = <String>["transaction_status = 'ACTIVE'"];
    final args = <Variable>[];
    if (activeFilter.messId != null) {
      whereClauses.add('mess_id = ?');
      args.add(Variable.withString(activeFilter.messId!));
    }
    if (activeFilter.startUtcMs != null) {
      whereClauses.add('consumed_at_utc >= ?');
      args.add(Variable.withInt(activeFilter.startUtcMs!));
    }
    if (activeFilter.endUtcMs != null) {
      whereClauses.add('consumed_at_utc <= ?');
      args.add(Variable.withInt(activeFilter.endUtcMs!));
    }
    if (activeFilter.categoryName != null && activeFilter.categoryName!.isNotEmpty) {
      whereClauses.add('category_name_snapshot = ?');
      args.add(Variable.withString(activeFilter.categoryName!));
    }
    if (activeFilter.menuItemId != null) {
      whereClauses.add('menu_item_id = ?');
      args.add(Variable.withString(activeFilter.menuItemId!));
    }
    if (activeFilter.mealPackageId != null) {
      whereClauses.add('meal_package_id = ?');
      args.add(Variable.withString(activeFilter.mealPackageId!));
    }
    if (activeFilter.mealSessionId != null) {
      whereClauses.add('meal_session_id = ?');
      args.add(Variable.withString(activeFilter.mealSessionId!));
    }
    if (activeFilter.minTotalPaise != null) {
      whereClauses.add('total_price_paise >= ?');
      args.add(Variable.withInt(activeFilter.minTotalPaise!));
    }
    if (activeFilter.maxTotalPaise != null) {
      whereClauses.add('total_price_paise <= ?');
      args.add(Variable.withInt(activeFilter.maxTotalPaise!));
    }
    if (activeFilter.transactionType != null) {
      whereClauses.add('transaction_type = ?');
      args.add(Variable.withString(activeFilter.transactionType!.dbValue));
    }
    if (activeFilter.searchQuery != null && activeFilter.searchQuery!.trim().isNotEmpty) {
      whereClauses.add(
        '(item_name_snapshot LIKE ? OR category_name_snapshot LIKE ? OR notes LIKE ?)',
      );
      final q = '%${activeFilter.searchQuery!.trim()}%';
      args.add(Variable.withString(q));
      args.add(Variable.withString(q));
      args.add(Variable.withString(q));
    }

    final sql =
        'SELECT COALESCE(SUM(total_price_paise), 0) AS total_paise, COUNT(*) AS entry_count '
        'FROM consumption_transactions WHERE ${whereClauses.join(' AND ')}';

    final row = await customSelect(
      sql,
      variables: args,
      readsFrom: {consumptionTransactions},
    ).getSingle();

    return MessSummaryMetrics(
      totalPaise: row.read<int>('total_paise'),
      entryCount: row.read<int>('entry_count'),
    );
  }

  Future<MessSummaryMetrics> getActiveSummary({
    String? messId,
    required int startUtcMs,
    required int endUtcMs,
  }) {
    return getFilteredActiveSummary(
      HistoryFilter(
        messId: messId,
        startUtcMs: startUtcMs,
        endUtcMs: endUtcMs,
      ),
    );
  }

  Future<Map<String, MessSummaryMetrics>> getTotalsByMess({
    required int startUtcMs,
    required int endUtcMs,
  }) async {
    final rows = await customSelect(
      '''
      SELECT mess_id, COALESCE(SUM(total_price_paise), 0) AS total_paise, COUNT(*) AS entry_count
      FROM consumption_transactions
      WHERE transaction_status = 'ACTIVE'
        AND consumed_at_utc >= ?
        AND consumed_at_utc <= ?
      GROUP BY mess_id
      ''',
      variables: [Variable.withInt(startUtcMs), Variable.withInt(endUtcMs)],
      readsFrom: {consumptionTransactions},
    ).get();

    return {
      for (final row in rows)
        row.read<String>('mess_id'): MessSummaryMetrics(
          totalPaise: row.read<int>('total_paise'),
          entryCount: row.read<int>('entry_count'),
        ),
    };
  }

  Future<List<ItemBreakdownRow>> getItemBreakdown({
    String? messId,
    required int startUtcMs,
    required int endUtcMs,
  }) async {
    final messClause = messId != null ? 'AND mess_id = ?' : '';
    final vars = <Variable>[
      Variable.withInt(startUtcMs),
      Variable.withInt(endUtcMs),
      if (messId != null) Variable.withString(messId),
    ];
    final rows = await customSelect(
      '''
      SELECT item_name_snapshot, unit_snapshot,
             COALESCE(SUM(quantity_milli), 0) AS total_qty,
             COALESCE(SUM(total_price_paise), 0) AS total_paise,
             COUNT(*) AS entry_count
      FROM consumption_transactions
      WHERE transaction_status = 'ACTIVE'
        AND consumed_at_utc >= ?
        AND consumed_at_utc <= ?
        $messClause
      GROUP BY item_name_snapshot, unit_snapshot
      ORDER BY total_paise DESC, entry_count DESC
      ''',
      variables: vars,
      readsFrom: {consumptionTransactions},
    ).get();

    return rows
        .map(
          (r) => ItemBreakdownRow(
            itemName: r.read<String>('item_name_snapshot'),
            unit: r.read<String>('unit_snapshot'),
            totalQuantityMilli: r.read<int>('total_qty'),
            totalPaise: r.read<int>('total_paise'),
            entryCount: r.read<int>('entry_count'),
          ),
        )
        .toList();
  }

  Future<List<CategoryBreakdownRow>> getCategoryBreakdown({
    String? messId,
    required int startUtcMs,
    required int endUtcMs,
  }) async {
    final messClause = messId != null ? 'AND mess_id = ?' : '';
    final vars = <Variable>[
      Variable.withInt(startUtcMs),
      Variable.withInt(endUtcMs),
      if (messId != null) Variable.withString(messId),
    ];
    final rows = await customSelect(
      '''
      SELECT CASE WHEN category_name_snapshot = '' THEN 'Uncategorized' ELSE category_name_snapshot END AS cat_name,
             COALESCE(SUM(total_price_paise), 0) AS total_paise,
             COUNT(*) AS entry_count
      FROM consumption_transactions
      WHERE transaction_status = 'ACTIVE'
        AND consumed_at_utc >= ?
        AND consumed_at_utc <= ?
        $messClause
      GROUP BY cat_name
      ORDER BY total_paise DESC
      ''',
      variables: vars,
      readsFrom: {consumptionTransactions},
    ).get();

    return rows
        .map(
          (r) => CategoryBreakdownRow(
            categoryName: r.read<String>('cat_name'),
            totalPaise: r.read<int>('total_paise'),
            entryCount: r.read<int>('entry_count'),
          ),
        )
        .toList();
  }

  Future<List<PackageBreakdownRow>> getPackageBreakdown({
    String? messId,
    required int startUtcMs,
    required int endUtcMs,
  }) async {
    final messClause = messId != null ? 'AND mess_id = ?' : '';
    final vars = <Variable>[
      Variable.withInt(startUtcMs),
      Variable.withInt(endUtcMs),
      if (messId != null) Variable.withString(messId),
    ];
    final rows = await customSelect(
      '''
      SELECT COALESCE(package_name_snapshot, item_name_snapshot) AS pkg_name,
             COALESCE(SUM(quantity_milli), 0) AS total_qty,
             COALESCE(SUM(total_price_paise), 0) AS total_paise,
             COUNT(*) AS entry_count
      FROM consumption_transactions
      WHERE transaction_status = 'ACTIVE'
        AND transaction_type = 'MEAL_PACKAGE'
        AND consumed_at_utc >= ?
        AND consumed_at_utc <= ?
        $messClause
      GROUP BY pkg_name
      ORDER BY entry_count DESC, total_paise DESC
      ''',
      variables: vars,
      readsFrom: {consumptionTransactions},
    ).get();

    return rows
        .map(
          (r) => PackageBreakdownRow(
            packageName: r.read<String>('pkg_name'),
            totalQuantityMilli: r.read<int>('total_qty'),
            totalPaise: r.read<int>('total_paise'),
            entryCount: r.read<int>('entry_count'),
          ),
        )
        .toList();
  }

  /// Returns daily totals keyed by YYYY-MM-DD in [timezone] for days that actually have
  /// at least one ACTIVE transaction (never fabricates entries for days without records).
  Future<Map<String, MessSummaryMetrics>> getDailyTotals({
    String? messId,
    required int startUtcMs,
    required int endUtcMs,
    String timezone = TimezoneHelper.defaultTimezone,
  }) async {
    final query = select(consumptionTransactions)
      ..where((t) =>
          t.transactionStatus.equals(TransactionStatus.active.dbValue) &
          t.consumedAtUtc.isBiggerOrEqualValue(startUtcMs) &
          t.consumedAtUtc.isSmallerOrEqualValue(endUtcMs));
    if (messId != null) {
      query.where((t) => t.messId.equals(messId));
    }
    final txs = await query.get();
    final map = <String, MessSummaryMetrics>{};
    for (final tx in txs) {
      final key = TimezoneHelper.dayKey(tx.consumedAtUtc, timezone);
      final prev = map[key];
      map[key] = MessSummaryMetrics(
        totalPaise: (prev?.totalPaise ?? 0) + tx.totalPricePaise,
        entryCount: (prev?.entryCount ?? 0) + 1,
      );
    }
    return map;
  }

  Future<List<ConsumptionTransaction>> getActiveTransactionsForPeriod({
    String? messId,
    required int startUtcMs,
    required int endUtcMs,
  }) {
    final query = select(consumptionTransactions)
      ..where((t) =>
          t.transactionStatus.equals(TransactionStatus.active.dbValue) &
          t.consumedAtUtc.isBiggerOrEqualValue(startUtcMs) &
          t.consumedAtUtc.isSmallerOrEqualValue(endUtcMs));
    if (messId != null) {
      query.where((t) => t.messId.equals(messId));
    }
    query.orderBy([(t) => OrderingTerm(expression: t.consumedAtUtc, mode: OrderingMode.desc)]);
    return query.get();
  }
}
