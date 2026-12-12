import 'package:drift/drift.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/tables.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';

part 'meal_package_dao.g.dart';

class PackageComponentInput {
  const PackageComponentInput({
    required this.menuItemId,
    required this.defaultQuantityMilli,
    required this.unitSnapshot,
  });

  final String menuItemId;
  final int defaultQuantityMilli;
  final String unitSnapshot;
}

class PackageComponentDetail {
  const PackageComponentDetail({
    required this.component,
    required this.menuItem,
  });

  final MealPackageComponent component;
  final MenuItem menuItem;
}

class MealPackageWithDetails {
  const MealPackageWithDetails({
    required this.package,
    required this.components,
    required this.currentPrice,
  });

  final MealPackage package;
  final List<PackageComponentDetail> components;
  final MealPackagePriceHistoryData? currentPrice;
}

@DriftAccessor(tables: [
  Messes,
  MenuItems,
  MealPackages,
  MealPackageComponents,
  MealPackagePriceHistory,
])
class MealPackageDao extends DatabaseAccessor<AppDatabase> with _$MealPackageDaoMixin {
  MealPackageDao(super.db);

  Future<List<MealPackageWithDetails>> getPackagesWithDetails(
    String messId, {
    int? atUtcMs,
    bool includeArchived = false,
  }) async {
    final targetTime = atUtcMs ?? DateTime.now().toUtc().millisecondsSinceEpoch;
    final query = select(mealPackages)..where((t) => t.messId.equals(messId));
    if (!includeArchived) {
      query.where((t) => t.isActive.equals(true));
    }
    query.orderBy([(t) => OrderingTerm(expression: t.packageName, mode: OrderingMode.asc)]);
    final packages = await query.get();
    final allItems = await db.menuDao.getItems(messId, includeArchived: true);
    final itemMap = {for (final item in allItems) item.id: item};

    final result = <MealPackageWithDetails>[];
    for (final pkg in packages) {
      final comps = await (select(mealPackageComponents)
            ..where((t) => t.packageId.equals(pkg.id)))
          .get();
      final details = <PackageComponentDetail>[];
      for (final comp in comps) {
        final item = itemMap[comp.menuItemId];
        if (item != null) {
          details.add(PackageComponentDetail(component: comp, menuItem: item));
        }
      }
      final price = await getApplicablePackagePrice(pkg.id, targetTime);
      result.add(
        MealPackageWithDetails(
          package: pkg,
          components: details,
          currentPrice: price,
        ),
      );
    }
    return result;
  }

  Future<MealPackagePriceHistoryData?> getApplicablePackagePrice(
    String packageId,
    int atUtcMs,
  ) {
    return (select(mealPackagePriceHistory)
          ..where((t) =>
              t.packageId.equals(packageId) &
              t.effectiveFromUtc.isSmallerOrEqualValue(atUtcMs) &
              (t.effectiveUntilUtc.isNull() |
                  t.effectiveUntilUtc.isBiggerOrEqualValue(atUtcMs)))
          ..orderBy([
            (t) => OrderingTerm(expression: t.effectiveFromUtc, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.priceRevision, mode: OrderingMode.desc),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<List<MealPackagePriceHistoryData>> getPackagePriceHistory(String packageId) {
    return (select(mealPackagePriceHistory)
          ..where((t) => t.packageId.equals(packageId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.effectiveFromUtc, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.priceRevision, mode: OrderingMode.desc),
          ]))
        .get();
  }

  Future<MealPackage> createPackage({
    required String messId,
    required String packageName,
    required int priceInPaise,
    required List<PackageComponentInput> components,
    String description = '',
    int? effectiveFromUtc,
  }) async {
    await _ensureEditableMess(messId);
    final trimmed = packageName.trim();
    if (trimmed.isEmpty) {
      throw const ValidationException('Package name is required.');
    }
    if (priceInPaise < 0) {
      throw const ValidationException('Package price cannot be negative.');
    }
    if (components.isEmpty) {
      throw const ValidationException('Select at least one menu item for the package.');
    }

    for (final c in components) {
      if (c.defaultQuantityMilli <= 0) {
        throw const ValidationException('Component quantities must be greater than zero.');
      }
      final item = await (select(menuItems)
            ..where((t) => t.id.equals(c.menuItemId) & t.messId.equals(messId)))
          .getSingleOrNull();
      if (item == null) {
        throw const ValidationException('Package component must belong to the same mess.');
      }
    }

    final mess = await db.messDao.getMessById(messId);
    if (mess == null || mess.isImported) {
      throw const ValidationException('Mess cannot be edited.');
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final effectiveFrom =
        effectiveFromUtc ?? TimezoneHelper.startOfDayUtcMs(now, mess.timezone);
    final pkgId = IdGenerator.newId();
    final priceId = IdGenerator.newId();

    return transaction(() async {
      await into(mealPackages).insert(
        MealPackagesCompanion.insert(
          id: pkgId,
          messId: messId,
          packageName: trimmed,
          description: Value(description.trim()),
          isActive: const Value(true),
          createdAtUtc: now,
          updatedAtUtc: now,
        ),
      );
      for (final comp in components) {
        await into(mealPackageComponents).insert(
          MealPackageComponentsCompanion.insert(
            id: IdGenerator.newId(),
            packageId: pkgId,
            menuItemId: comp.menuItemId,
            defaultQuantityMilli: comp.defaultQuantityMilli,
            unitSnapshot: comp.unitSnapshot,
          ),
        );
      }
      await into(mealPackagePriceHistory).insert(
        MealPackagePriceHistoryCompanion.insert(
          id: priceId,
          messId: messId,
          packageId: pkgId,
          priceInPaise: priceInPaise,
          effectiveFromUtc: effectiveFrom,
          priceRevision: const Value(1),
          createdAtUtc: now,
        ),
      );
      await db.messDao.bumpRevision(messId, now);
      await db.auditDao.recordEvent(
        entityType: 'meal_package',
        entityId: pkgId,
        actionType: 'CREATE',
        newValue: {
          'mess_id': messId,
          'package_name': trimmed,
          'price_in_paise': priceInPaise,
          'component_count': components.length,
        },
        performedAtUtc: now,
      );
      return (select(mealPackages)..where((t) => t.id.equals(pkgId))).getSingle();
    });
  }

  Future<void> updatePackageDetails({
    required String packageId,
    required String packageName,
    required List<PackageComponentInput> components,
    String description = '',
  }) async {
    final existing =
        await (select(mealPackages)..where((t) => t.id.equals(packageId))).getSingleOrNull();
    if (existing == null) throw const ValidationException('Package not found.');
    await _ensureEditableMess(existing.messId);
    final trimmed = packageName.trim();
    if (trimmed.isEmpty) throw const ValidationException('Package name is required.');
    if (components.isEmpty) {
      throw const ValidationException('Select at least one component.');
    }

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await transaction(() async {
      await (update(mealPackages)..where((t) => t.id.equals(packageId))).write(
        MealPackagesCompanion(
          packageName: Value(trimmed),
          description: Value(description.trim()),
          updatedAtUtc: Value(now),
        ),
      );
      await (delete(mealPackageComponents)..where((t) => t.packageId.equals(packageId))).go();
      for (final comp in components) {
        await into(mealPackageComponents).insert(
          MealPackageComponentsCompanion.insert(
            id: IdGenerator.newId(),
            packageId: packageId,
            menuItemId: comp.menuItemId,
            defaultQuantityMilli: comp.defaultQuantityMilli,
            unitSnapshot: comp.unitSnapshot,
          ),
        );
      }
      await db.messDao.bumpRevision(existing.messId, now);
      await db.auditDao.recordEvent(
        entityType: 'meal_package',
        entityId: packageId,
        actionType: 'UPDATE',
        oldValue: {'package_name': existing.packageName},
        newValue: {'package_name': trimmed, 'component_count': components.length},
        performedAtUtc: now,
      );
    });
  }

  Future<void> updatePackagePrice({
    required String packageId,
    required int newPriceInPaise,
    int? effectiveFromUtc,
    String? reason,
  }) async {
    if (newPriceInPaise < 0) {
      throw const ValidationException('Package price cannot be negative.');
    }
    final pkg =
        await (select(mealPackages)..where((t) => t.id.equals(packageId))).getSingleOrNull();
    if (pkg == null) throw const ValidationException('Package not found.');
    await _ensureEditableMess(pkg.messId);

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final effectiveFrom = effectiveFromUtc ?? now;

    await transaction(() async {
      final history = await getPackagePriceHistory(packageId);
      final latestRev = history.isEmpty
          ? 0
          : history.map((e) => e.priceRevision).reduce((a, b) => a > b ? a : b);

      for (final row in history) {
        if (row.effectiveFromUtc >= effectiveFrom) {
          throw const ValidationException(
            'A package price already exists at or after the chosen effective timestamp.',
          );
        }
      }

      MealPackagePriceHistoryData? previousRow;
      for (final row in history) {
        if (row.effectiveFromUtc < effectiveFrom &&
            (row.effectiveUntilUtc == null || row.effectiveUntilUtc! >= effectiveFrom)) {
          previousRow = row;
          await (update(mealPackagePriceHistory)..where((t) => t.id.equals(row.id))).write(
            MealPackagePriceHistoryCompanion(effectiveUntilUtc: Value(effectiveFrom - 1)),
          );
        }
      }

      await into(mealPackagePriceHistory).insert(
        MealPackagePriceHistoryCompanion.insert(
          id: IdGenerator.newId(),
          messId: pkg.messId,
          packageId: packageId,
          priceInPaise: newPriceInPaise,
          effectiveFromUtc: effectiveFrom,
          priceRevision: Value(latestRev + 1),
          createdAtUtc: now,
        ),
      );
      await (update(mealPackages)..where((t) => t.id.equals(packageId))).write(
        MealPackagesCompanion(updatedAtUtc: Value(now)),
      );
      await db.messDao.bumpRevision(pkg.messId, now);
      await db.auditDao.recordEvent(
        entityType: 'meal_package_price',
        entityId: packageId,
        actionType: 'PRICE_CHANGE',
        oldValue: previousRow == null ? null : {'price_in_paise': previousRow.priceInPaise},
        newValue: {
          'price_in_paise': newPriceInPaise,
          'price_revision': latestRev + 1,
          'effective_from_utc': effectiveFrom,
        },
        reason: reason,
        performedAtUtc: now,
      );
    });
  }

  Future<void> setPackageActive(String packageId, bool isActive) async {
    final existing =
        await (select(mealPackages)..where((t) => t.id.equals(packageId))).getSingleOrNull();
    if (existing == null) return;
    await _ensureEditableMess(existing.messId);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await transaction(() async {
      await (update(mealPackages)..where((t) => t.id.equals(packageId))).write(
        MealPackagesCompanion(
          isActive: Value(isActive),
          updatedAtUtc: Value(now),
          archivedAtUtc: Value(isActive ? null : now),
        ),
      );
      await db.messDao.bumpRevision(existing.messId, now);
      await db.auditDao.recordEvent(
        entityType: 'meal_package',
        entityId: packageId,
        actionType: isActive ? 'RESTORE' : 'ARCHIVE',
        oldValue: {'is_active': existing.isActive},
        newValue: {'is_active': isActive},
        performedAtUtc: now,
      );
    });
  }

  Future<void> _ensureEditableMess(String messId) async {
    final mess = await db.messDao.getMessById(messId);
    if (mess == null) throw const ValidationException('Mess not found.');
    if (mess.isImported) {
      throw const ValidationException(
        'Imported shared menus are read-only. Clone as your own mess to customize.',
      );
    }
  }
}
