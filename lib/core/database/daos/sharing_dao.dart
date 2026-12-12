import 'package:drift/drift.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/database/tables.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';

part 'sharing_dao.g.dart';

class SharedCategoryDto {
  const SharedCategoryDto({
    required this.id,
    required this.name,
    required this.description,
    required this.displayOrder,
    required this.isArchived,
  });

  final String id;
  final String name;
  final String description;
  final int displayOrder;
  final bool isArchived;
}

class SharedItemPriceDto {
  const SharedItemPriceDto({
    required this.id,
    required this.menuItemId,
    required this.priceInPaise,
    required this.effectiveFromUtc,
    this.effectiveUntilUtc,
    required this.priceRevision,
  });

  final String id;
  final String menuItemId;
  final int priceInPaise;
  final int effectiveFromUtc;
  final int? effectiveUntilUtc;
  final int priceRevision;
}

class SharedMenuItemDto {
  const SharedMenuItemDto({
    required this.id,
    required this.categoryId,
    required this.itemName,
    required this.description,
    required this.defaultUnit,
    required this.displayOrder,
    required this.isActive,
  });

  final String id;
  final String categoryId;
  final String itemName;
  final String description;
  final String defaultUnit;
  final int displayOrder;
  final bool isActive;
}

class SharedPackageComponentDto {
  const SharedPackageComponentDto({
    required this.id,
    required this.packageId,
    required this.menuItemId,
    required this.defaultQuantityMilli,
    required this.unitSnapshot,
  });

  final String id;
  final String packageId;
  final String menuItemId;
  final int defaultQuantityMilli;
  final String unitSnapshot;
}

class SharedPackagePriceDto {
  const SharedPackagePriceDto({
    required this.id,
    required this.packageId,
    required this.priceInPaise,
    required this.effectiveFromUtc,
    this.effectiveUntilUtc,
    required this.priceRevision,
  });

  final String id;
  final String packageId;
  final int priceInPaise;
  final int effectiveFromUtc;
  final int? effectiveUntilUtc;
  final int priceRevision;
}

class SharedPackageDto {
  const SharedPackageDto({
    required this.id,
    required this.packageName,
    required this.description,
    required this.isActive,
  });

  final String id;
  final String packageName;
  final String description;
  final bool isActive;
}

/// Pure menu export DTO. Never contains consumption transactions, bills, payments, or budgets.
class SharedMenuExportBundle {
  const SharedMenuExportBundle({
    required this.originMessId,
    required this.messName,
    required this.description,
    required this.location,
    required this.currencyCode,
    required this.timezone,
    required this.menuRevision,
    this.creatorLabel,
    required this.categories,
    required this.items,
    required this.itemPrices,
    required this.packages,
    required this.packageComponents,
    required this.packagePrices,
  });

  final String originMessId;
  final String messName;
  final String description;
  final String location;
  final String currencyCode;
  final String timezone;
  final int menuRevision;
  final String? creatorLabel;
  final List<SharedCategoryDto> categories;
  final List<SharedMenuItemDto> items;
  final List<SharedItemPriceDto> itemPrices;
  final List<SharedPackageDto> packages;
  final List<SharedPackageComponentDto> packageComponents;
  final List<SharedPackagePriceDto> packagePrices;
}

@DriftAccessor(tables: [
  Messes,
  MenuCategories,
  MenuItems,
  MenuItemPriceHistory,
  MealPackages,
  MealPackageComponents,
  MealPackagePriceHistory,
  MenuImportRecords,
])
class SharingDao extends DatabaseAccessor<AppDatabase> with _$SharingDaoMixin {
  SharingDao(super.db);

  Future<SharedMenuExportBundle> loadMenuExportBundle(String messId) async {
    final mess = await db.messDao.getMessById(messId);
    if (mess == null) {
      throw const ValidationException('Mess not found.');
    }
    final categories = await (select(menuCategories)
          ..where((t) => t.messId.equals(messId)))
        .get();
    final items =
        await (select(menuItems)..where((t) => t.messId.equals(messId))).get();
    final itemPrices = await (select(menuItemPriceHistory)
          ..where((t) => t.messId.equals(messId)))
        .get();
    final packages =
        await (select(mealPackages)..where((t) => t.messId.equals(messId))).get();
    final packageIds = packages.map((p) => p.id).toSet();
    final packageComponents = packageIds.isEmpty
        ? <MealPackageComponent>[]
        : await (select(mealPackageComponents)
              ..where((t) => t.packageId.isIn(packageIds)))
            .get();
    final packagePrices = await (select(mealPackagePriceHistory)
          ..where((t) => t.messId.equals(messId)))
        .get();

    return SharedMenuExportBundle(
      originMessId: mess.originMessId ?? mess.id,
      messName: mess.name,
      description: mess.description,
      location: mess.location,
      currencyCode: mess.currencyCode,
      timezone: mess.timezone,
      menuRevision: mess.sourceRevision,
      creatorLabel: mess.creatorLabel,
      categories: categories
          .map(
            (c) => SharedCategoryDto(
              id: c.id,
              name: c.name,
              description: c.description,
              displayOrder: c.displayOrder,
              isArchived: c.isArchived,
            ),
          )
          .toList(),
      items: items
          .map(
            (i) => SharedItemPriceDtoMapper.itemFromRow(i),
          )
          .toList(),
      itemPrices: itemPrices
          .map(
            (p) => SharedItemPriceDto(
              id: p.id,
              menuItemId: p.menuItemId,
              priceInPaise: p.priceInPaise,
              effectiveFromUtc: p.effectiveFromUtc,
              effectiveUntilUtc: p.effectiveUntilUtc,
              priceRevision: p.priceRevision,
            ),
          )
          .toList(),
      packages: packages
          .map(
            (p) => SharedPackageDto(
              id: p.id,
              packageName: p.packageName,
              description: p.description,
              isActive: p.isActive,
            ),
          )
          .toList(),
      packageComponents: packageComponents
          .map(
            (c) => SharedPackageComponentDto(
              id: c.id,
              packageId: c.packageId,
              menuItemId: c.menuItemId,
              defaultQuantityMilli: c.defaultQuantityMilli,
              unitSnapshot: c.unitSnapshot,
            ),
          )
          .toList(),
      packagePrices: packagePrices
          .map(
            (p) => SharedPackagePriceDto(
              id: p.id,
              packageId: p.packageId,
              priceInPaise: p.priceInPaise,
              effectiveFromUtc: p.effectiveFromUtc,
              effectiveUntilUtc: p.effectiveUntilUtc,
              priceRevision: p.priceRevision,
            ),
          )
          .toList(),
    );
  }

  /// Applies an imported menu bundle as either a brand new read-only imported mess
  /// or a revision update to an existing imported mess (matching [originMessId]).
  /// Never modifies existing consumption transactions or silently downgrades revisions.
  Future<Mess> applyImportedMenu({
    required SharedMenuExportBundle bundle,
    required String payloadChecksum,
    String? creatorFingerprint,
    required SignatureVerificationStatus signatureStatus,
  }) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;

    return transaction(() async {
      final existing = await (select(messes)
            ..where((t) => t.originMessId.equals(bundle.originMessId)))
          .getSingleOrNull();

      if (existing != null) {
        if (!existing.isImported) {
          throw const ImportValidationException(
            'A locally authored mess already uses this origin ID. Rename or clone instead of overwriting your local authoring copy.',
          );
        }
        if (bundle.menuRevision < existing.sourceRevision) {
          throw ImportValidationException(
            'Imported revision (${bundle.menuRevision}) is older than the installed revision (${existing.sourceRevision}). Downgrades are blocked.',
          );
        }
        if (bundle.menuRevision == existing.sourceRevision) {
          throw ImportValidationException(
            'Revision ${bundle.menuRevision} of "${bundle.messName}" is already imported.',
          );
        }
      }

      final localMessId = existing?.id ?? IdGenerator.newId();
      if (existing == null) {
        await into(messes).insert(
          MessesCompanion.insert(
            id: localMessId,
            name: bundle.messName,
            description: Value(bundle.description),
            location: Value(bundle.location),
            currencyCode: Value(bundle.currencyCode),
            timezone: Value(bundle.timezone),
            originMessId: Value(bundle.originMessId),
            sourceRevision: Value(bundle.menuRevision),
            isImported: const Value(true),
            isArchived: const Value(false),
            creatorLabel: Value(bundle.creatorLabel),
            createdAtUtc: now,
            updatedAtUtc: now,
            lastImportedAtUtc: Value(now),
          ),
        );
      } else {
        await (update(messes)..where((t) => t.id.equals(localMessId))).write(
          MessesCompanion(
            name: Value(bundle.messName),
            description: Value(bundle.description),
            location: Value(bundle.location),
            currencyCode: Value(bundle.currencyCode),
            timezone: Value(bundle.timezone),
            sourceRevision: Value(bundle.menuRevision),
            creatorLabel: Value(bundle.creatorLabel),
            updatedAtUtc: Value(now),
            lastImportedAtUtc: Value(now),
          ),
        );
      }

      // Sync categories by stable UUID; archive missing categories instead of hard deleting.
      final incomingCatIds = bundle.categories.map((c) => c.id).toSet();
      final existingCats = await (select(menuCategories)
            ..where((t) => t.messId.equals(localMessId)))
          .get();
      for (final oldCat in existingCats) {
        if (!incomingCatIds.contains(oldCat.id) && !oldCat.isArchived) {
          await (update(menuCategories)..where((t) => t.id.equals(oldCat.id))).write(
            MenuCategoriesCompanion(
              isArchived: const Value(true),
              updatedAtUtc: Value(now),
            ),
          );
        }
      }
      for (final cat in bundle.categories) {
        await into(menuCategories).insertOnConflictUpdate(
          MenuCategoriesCompanion.insert(
            id: cat.id,
            messId: localMessId,
            name: cat.name,
            description: Value(cat.description),
            displayOrder: Value(cat.displayOrder),
            isArchived: Value(cat.isArchived),
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );
      }

      // Sync menu items by stable UUID; archive removed items rather than deleting history.
      final incomingItemIds = bundle.items.map((i) => i.id).toSet();
      final existingItems = await (select(menuItems)
            ..where((t) => t.messId.equals(localMessId)))
          .get();
      for (final oldItem in existingItems) {
        if (!incomingItemIds.contains(oldItem.id) && oldItem.isActive) {
          await (update(menuItems)..where((t) => t.id.equals(oldItem.id))).write(
            MenuItemsCompanion(
              isActive: const Value(false),
              archivedAtUtc: Value(now),
              updatedAtUtc: Value(now),
            ),
          );
        }
      }
      for (final item in bundle.items) {
        await into(menuItems).insertOnConflictUpdate(
          MenuItemsCompanion.insert(
            id: item.id,
            messId: localMessId,
            categoryId: item.categoryId,
            itemName: item.itemName,
            description: Value(item.description),
            defaultUnit: Value(item.defaultUnit),
            displayOrder: Value(item.displayOrder),
            isActive: Value(item.isActive),
            createdAtUtc: now,
            updatedAtUtc: now,
            archivedAtUtc: Value(item.isActive ? null : now),
          ),
        );
      }

      // Preserve existing local historical prices and upsert imported price records by stable ID.
      for (final price in bundle.itemPrices) {
        await into(menuItemPriceHistory).insertOnConflictUpdate(
          MenuItemPriceHistoryCompanion.insert(
            id: price.id,
            messId: localMessId,
            menuItemId: price.menuItemId,
            priceInPaise: price.priceInPaise,
            effectiveFromUtc: price.effectiveFromUtc,
            effectiveUntilUtc: Value(price.effectiveUntilUtc),
            priceRevision: Value(price.priceRevision),
            createdAtUtc: now,
          ),
        );
      }

      // Sync packages by stable UUID; archive removed packages.
      final incomingPkgIds = bundle.packages.map((p) => p.id).toSet();
      final existingPkgs = await (select(mealPackages)
            ..where((t) => t.messId.equals(localMessId)))
          .get();
      for (final oldPkg in existingPkgs) {
        if (!incomingPkgIds.contains(oldPkg.id) && oldPkg.isActive) {
          await (update(mealPackages)..where((t) => t.id.equals(oldPkg.id))).write(
            MealPackagesCompanion(
              isActive: const Value(false),
              archivedAtUtc: Value(now),
              updatedAtUtc: Value(now),
            ),
          );
        }
      }
      for (final pkg in bundle.packages) {
        await into(mealPackages).insertOnConflictUpdate(
          MealPackagesCompanion.insert(
            id: pkg.id,
            messId: localMessId,
            packageName: pkg.packageName,
            description: Value(pkg.description),
            isActive: Value(pkg.isActive),
            createdAtUtc: now,
            updatedAtUtc: now,
            archivedAtUtc: Value(pkg.isActive ? null : now),
          ),
        );
      }

      for (final pkg in bundle.packages) {
        await (delete(mealPackageComponents)..where((t) => t.packageId.equals(pkg.id)))
            .go();
      }
      for (final comp in bundle.packageComponents) {
        await into(mealPackageComponents).insertOnConflictUpdate(
          MealPackageComponentsCompanion.insert(
            id: comp.id,
            packageId: comp.packageId,
            menuItemId: comp.menuItemId,
            defaultQuantityMilli: comp.defaultQuantityMilli,
            unitSnapshot: comp.unitSnapshot,
          ),
        );
      }
      for (final price in bundle.packagePrices) {
        await into(mealPackagePriceHistory).insertOnConflictUpdate(
          MealPackagePriceHistoryCompanion.insert(
            id: price.id,
            messId: localMessId,
            packageId: price.packageId,
            priceInPaise: price.priceInPaise,
            effectiveFromUtc: price.effectiveFromUtc,
            effectiveUntilUtc: Value(price.effectiveUntilUtc),
            priceRevision: Value(price.priceRevision),
            createdAtUtc: now,
          ),
        );
      }

      await into(menuImportRecords).insert(
        MenuImportRecordsCompanion.insert(
          id: IdGenerator.newId(),
          messId: localMessId,
          originMessId: bundle.originMessId,
          importedRevision: bundle.menuRevision,
          payloadChecksum: payloadChecksum,
          creatorLabel: Value(bundle.creatorLabel),
          creatorFingerprint: Value(creatorFingerprint),
          signatureStatus: Value(signatureStatus.dbValue),
          importedAtUtc: now,
        ),
      );

      await db.auditDao.recordEvent(
        entityType: 'menu_import',
        entityId: localMessId,
        actionType: existing == null ? 'IMPORT_NEW' : 'IMPORT_REVISION',
        oldValue: existing == null ? null : {'source_revision': existing.sourceRevision},
        newValue: {
          'origin_mess_id': bundle.originMessId,
          'imported_revision': bundle.menuRevision,
          'payload_checksum': payloadChecksum,
          'signature_status': signatureStatus.dbValue,
        },
        performedAtUtc: now,
      );

      return (select(messes)..where((t) => t.id.equals(localMessId))).getSingle();
    });
  }

  /// Creates an independent editable local mess copy from an imported (or existing) mess.
  Future<Mess> cloneMessAsOwn({
    required String sourceMessId,
    required String newName,
  }) async {
    final source = await db.messDao.getMessById(sourceMessId);
    if (source == null) {
      throw const ValidationException('Source mess not found.');
    }
    final trimmedName = newName.trim();
    if (trimmedName.isEmpty) {
      throw const ValidationException('New mess name is required.');
    }

    final bundle = await loadMenuExportBundle(sourceMessId);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final newMessId = IdGenerator.newId();
    final catMap = <String, String>{};
    final itemMap = <String, String>{};
    final pkgMap = <String, String>{};

    return transaction(() async {
      await into(messes).insert(
        MessesCompanion.insert(
          id: newMessId,
          name: trimmedName,
          description: Value(source.description),
          location: Value(source.location),
          currencyCode: Value(source.currencyCode),
          timezone: Value(source.timezone),
          originMessId: Value(newMessId),
          sourceRevision: const Value(1),
          isImported: const Value(false),
          isArchived: const Value(false),
          notes: Value('Cloned from ${source.name}'),
          createdAtUtc: now,
          updatedAtUtc: now,
        ),
      );

      for (final c in bundle.categories) {
        final newCatId = IdGenerator.newId();
        catMap[c.id] = newCatId;
        await into(menuCategories).insert(
          MenuCategoriesCompanion.insert(
            id: newCatId,
            messId: newMessId,
            name: c.name,
            description: Value(c.description),
            displayOrder: Value(c.displayOrder),
            isArchived: Value(c.isArchived),
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );
      }

      for (final item in bundle.items) {
        final newItemId = IdGenerator.newId();
        itemMap[item.id] = newItemId;
        await into(menuItems).insert(
          MenuItemsCompanion.insert(
            id: newItemId,
            messId: newMessId,
            categoryId: catMap[item.categoryId]!,
            itemName: item.itemName,
            description: Value(item.description),
            defaultUnit: Value(item.defaultUnit),
            displayOrder: Value(item.displayOrder),
            isActive: Value(item.isActive),
            createdAtUtc: now,
            updatedAtUtc: now,
            archivedAtUtc: Value(item.isActive ? null : now),
          ),
        );
      }

      for (final price in bundle.itemPrices) {
        final mappedItem = itemMap[price.menuItemId];
        if (mappedItem == null) continue;
        await into(menuItemPriceHistory).insert(
          MenuItemPriceHistoryCompanion.insert(
            id: IdGenerator.newId(),
            messId: newMessId,
            menuItemId: mappedItem,
            priceInPaise: price.priceInPaise,
            effectiveFromUtc: price.effectiveFromUtc,
            effectiveUntilUtc: Value(price.effectiveUntilUtc),
            priceRevision: Value(price.priceRevision),
            createdAtUtc: now,
          ),
        );
      }

      for (final pkg in bundle.packages) {
        final newPkgId = IdGenerator.newId();
        pkgMap[pkg.id] = newPkgId;
        await into(mealPackages).insert(
          MealPackagesCompanion.insert(
            id: newPkgId,
            messId: newMessId,
            packageName: pkg.packageName,
            description: Value(pkg.description),
            isActive: Value(pkg.isActive),
            createdAtUtc: now,
            updatedAtUtc: now,
            archivedAtUtc: Value(pkg.isActive ? null : now),
          ),
        );
      }

      for (final comp in bundle.packageComponents) {
        final mappedPkg = pkgMap[comp.packageId];
        final mappedItem = itemMap[comp.menuItemId];
        if (mappedPkg == null || mappedItem == null) continue;
        await into(mealPackageComponents).insert(
          MealPackageComponentsCompanion.insert(
            id: IdGenerator.newId(),
            packageId: mappedPkg,
            menuItemId: mappedItem,
            defaultQuantityMilli: comp.defaultQuantityMilli,
            unitSnapshot: comp.unitSnapshot,
          ),
        );
      }

      for (final price in bundle.packagePrices) {
        final mappedPkg = pkgMap[price.packageId];
        if (mappedPkg == null) continue;
        await into(mealPackagePriceHistory).insert(
          MealPackagePriceHistoryCompanion.insert(
            id: IdGenerator.newId(),
            messId: newMessId,
            packageId: mappedPkg,
            priceInPaise: price.priceInPaise,
            effectiveFromUtc: price.effectiveFromUtc,
            effectiveUntilUtc: Value(price.effectiveUntilUtc),
            priceRevision: Value(price.priceRevision),
            createdAtUtc: now,
          ),
        );
      }

      await db.auditDao.recordEvent(
        entityType: 'mess',
        entityId: newMessId,
        actionType: 'CLONE_FROM_IMPORT',
        newValue: {'source_mess_id': sourceMessId, 'new_name': trimmedName},
        performedAtUtc: now,
      );

      return (select(messes)..where((t) => t.id.equals(newMessId))).getSingle();
    });
  }

  Future<List<MenuImportRecord>> getImportRecords(String messId) {
    return (select(menuImportRecords)
          ..where((t) => t.messId.equals(messId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.importedAtUtc, mode: OrderingMode.desc),
          ]))
        .get();
  }
}

extension SharedItemPriceDtoMapper on MenuItem {
  static SharedMenuItemDto itemFromRow(MenuItem row) => SharedMenuItemDto(
        id: row.id,
        categoryId: row.categoryId,
        itemName: row.itemName,
        description: row.description,
        defaultUnit: row.defaultUnit,
        displayOrder: row.displayOrder,
        isActive: row.isActive,
      );
}
