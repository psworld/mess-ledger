import 'package:drift/drift.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/tables.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';

part 'menu_dao.g.dart';

class MenuItemWithPrice {
  const MenuItemWithPrice({
    required this.item,
    required this.category,
    required this.currentPrice,
  });

  final MenuItem item;
  final MenuCategory category;
  final MenuItemPriceHistoryData? currentPrice;
}

@DriftAccessor(tables: [Messes, MenuCategories, MenuItems, MenuItemPriceHistory])
class MenuDao extends DatabaseAccessor<AppDatabase> with _$MenuDaoMixin {
  MenuDao(super.db);

  Stream<List<MenuCategory>> watchCategories(String messId, {bool includeArchived = false}) {
    final query = select(menuCategories)..where((t) => t.messId.equals(messId));
    if (!includeArchived) {
      query.where((t) => t.isArchived.equals(false));
    }
    query.orderBy([
      (t) => OrderingTerm(expression: t.displayOrder, mode: OrderingMode.asc),
      (t) => OrderingTerm(expression: t.name, mode: OrderingMode.asc),
    ]);
    return query.watch();
  }

  Future<List<MenuCategory>> getCategories(String messId, {bool includeArchived = false}) {
    final query = select(menuCategories)..where((t) => t.messId.equals(messId));
    if (!includeArchived) {
      query.where((t) => t.isArchived.equals(false));
    }
    query.orderBy([
      (t) => OrderingTerm(expression: t.displayOrder, mode: OrderingMode.asc),
      (t) => OrderingTerm(expression: t.name, mode: OrderingMode.asc),
    ]);
    return query.get();
  }

  Future<MenuCategory> createCategory({
    required String messId,
    required String name,
    String description = '',
    int displayOrder = 0,
  }) async {
    await _ensureEditableMess(messId);
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw const ValidationException('Category name is required.');
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final id = IdGenerator.newId();
    return transaction(() async {
      await into(menuCategories).insert(
        MenuCategoriesCompanion.insert(
          id: id,
          messId: messId,
          name: trimmed,
          description: Value(description.trim()),
          displayOrder: Value(displayOrder),
          isArchived: const Value(false),
          createdAtUtc: now,
          updatedAtUtc: now,
        ),
      );
      await db.messDao.bumpRevision(messId, now);
      await db.auditDao.recordEvent(
        entityType: 'menu_category',
        entityId: id,
        actionType: 'CREATE',
        newValue: {'mess_id': messId, 'name': trimmed},
        performedAtUtc: now,
      );
      return (select(menuCategories)..where((t) => t.id.equals(id))).getSingle();
    });
  }

  Future<void> updateCategory({
    required String id,
    required String name,
    String description = '',
    int? displayOrder,
  }) async {
    final existing =
        await (select(menuCategories)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (existing == null) throw const ValidationException('Category not found.');
    await _ensureEditableMess(existing.messId);
    final trimmed = name.trim();
    if (trimmed.isEmpty) throw const ValidationException('Category name is required.');
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await transaction(() async {
      await (update(menuCategories)..where((t) => t.id.equals(id))).write(
        MenuCategoriesCompanion(
          name: Value(trimmed),
          description: Value(description.trim()),
          displayOrder:
              displayOrder != null ? Value(displayOrder) : const Value.absent(),
          updatedAtUtc: Value(now),
        ),
      );
      await db.messDao.bumpRevision(existing.messId, now);
      await db.auditDao.recordEvent(
        entityType: 'menu_category',
        entityId: id,
        actionType: 'UPDATE',
        oldValue: {'name': existing.name},
        newValue: {'name': trimmed},
        performedAtUtc: now,
      );
    });
  }

  Future<void> setCategoryArchived(String id, bool archived) async {
    final existing =
        await (select(menuCategories)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (existing == null) return;
    await _ensureEditableMess(existing.messId);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await transaction(() async {
      await (update(menuCategories)..where((t) => t.id.equals(id))).write(
        MenuCategoriesCompanion(
          isArchived: Value(archived),
          updatedAtUtc: Value(now),
        ),
      );
      await db.messDao.bumpRevision(existing.messId, now);
      await db.auditDao.recordEvent(
        entityType: 'menu_category',
        entityId: id,
        actionType: archived ? 'ARCHIVE' : 'RESTORE',
        oldValue: {'is_archived': existing.isArchived},
        newValue: {'is_archived': archived},
        performedAtUtc: now,
      );
    });
  }

  Future<List<MenuItem>> getItems(String messId, {bool includeArchived = false}) {
    final query = select(menuItems)..where((t) => t.messId.equals(messId));
    if (!includeArchived) {
      query.where((t) => t.isActive.equals(true));
    }
    query.orderBy([
      (t) => OrderingTerm(expression: t.displayOrder, mode: OrderingMode.asc),
      (t) => OrderingTerm(expression: t.itemName, mode: OrderingMode.asc),
    ]);
    return query.get();
  }

  Future<List<MenuItemWithPrice>> getMenuWithPrices(
    String messId, {
    int? atUtcMs,
    bool includeArchived = false,
  }) async {
    final targetTime = atUtcMs ?? DateTime.now().toUtc().millisecondsSinceEpoch;
    final cats = await getCategories(messId, includeArchived: includeArchived);
    final catMap = {for (final c in cats) c.id: c};
    final items = await getItems(messId, includeArchived: includeArchived);

    final result = <MenuItemWithPrice>[];
    for (final item in items) {
      final cat = catMap[item.categoryId];
      if (cat == null) continue;
      final price = await getApplicablePrice(item.id, targetTime);
      result.add(MenuItemWithPrice(item: item, category: cat, currentPrice: price));
    }
    return result;
  }

  Future<MenuItem> createMenuItem({
    required String messId,
    required String categoryId,
    required String itemName,
    required String defaultUnit,
    required int initialPriceInPaise,
    String description = '',
    int displayOrder = 0,
    int? effectiveFromUtc,
  }) async {
    await _ensureEditableMess(messId);
    final trimmedName = itemName.trim();
    if (trimmedName.isEmpty) {
      throw const ValidationException('Item name is required.');
    }
    final trimmedUnit = defaultUnit.trim();
    if (trimmedUnit.isEmpty) {
      throw const ValidationException('Unit is required.');
    }
    if (initialPriceInPaise < 0) {
      throw const ValidationException('Price cannot be negative.');
    }
    final category = await (select(menuCategories)
          ..where((t) => t.id.equals(categoryId) & t.messId.equals(messId)))
        .getSingleOrNull();
    if (category == null) {
      throw const ValidationException('Selected category does not belong to this mess.');
    }

    final mess = await db.messDao.getMessById(messId);
    if (mess == null || mess.isImported) {
      throw const ValidationException('Mess cannot be edited.');
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final effectiveFrom =
        effectiveFromUtc ?? TimezoneHelper.startOfDayUtcMs(now, mess.timezone);
    final itemId = IdGenerator.newId();
    final priceId = IdGenerator.newId();

    return transaction(() async {
      await into(menuItems).insert(
        MenuItemsCompanion.insert(
          id: itemId,
          messId: messId,
          categoryId: categoryId,
          itemName: trimmedName,
          description: Value(description.trim()),
          defaultUnit: Value(trimmedUnit),
          displayOrder: Value(displayOrder),
          isActive: const Value(true),
          createdAtUtc: now,
          updatedAtUtc: now,
        ),
      );
      await into(menuItemPriceHistory).insert(
        MenuItemPriceHistoryCompanion.insert(
          id: priceId,
          messId: messId,
          menuItemId: itemId,
          priceInPaise: initialPriceInPaise,
          effectiveFromUtc: effectiveFrom,
          priceRevision: const Value(1),
          createdAtUtc: now,
        ),
      );
      await db.messDao.bumpRevision(messId, now);
      await db.auditDao.recordEvent(
        entityType: 'menu_item',
        entityId: itemId,
        actionType: 'CREATE',
        newValue: {
          'mess_id': messId,
          'category_id': categoryId,
          'item_name': trimmedName,
          'default_unit': trimmedUnit,
          'price_in_paise': initialPriceInPaise,
          'effective_from_utc': effectiveFrom,
        },
        performedAtUtc: now,
      );
      return (select(menuItems)..where((t) => t.id.equals(itemId))).getSingle();
    });
  }

  Future<void> updateMenuItem({
    required String itemId,
    required String categoryId,
    required String itemName,
    required String defaultUnit,
    String description = '',
  }) async {
    final existing =
        await (select(menuItems)..where((t) => t.id.equals(itemId))).getSingleOrNull();
    if (existing == null) throw const ValidationException('Menu item not found.');
    await _ensureEditableMess(existing.messId);

    final trimmedName = itemName.trim();
    final trimmedUnit = defaultUnit.trim();
    if (trimmedName.isEmpty || trimmedUnit.isEmpty) {
      throw const ValidationException('Item name and unit are required.');
    }
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await transaction(() async {
      await (update(menuItems)..where((t) => t.id.equals(itemId))).write(
        MenuItemsCompanion(
          categoryId: Value(categoryId),
          itemName: Value(trimmedName),
          defaultUnit: Value(trimmedUnit),
          description: Value(description.trim()),
          updatedAtUtc: Value(now),
        ),
      );
      await db.messDao.bumpRevision(existing.messId, now);
      await db.auditDao.recordEvent(
        entityType: 'menu_item',
        entityId: itemId,
        actionType: 'UPDATE',
        oldValue: {
          'item_name': existing.itemName,
          'default_unit': existing.defaultUnit,
          'category_id': existing.categoryId,
        },
        newValue: {
          'item_name': trimmedName,
          'default_unit': trimmedUnit,
          'category_id': categoryId,
        },
        performedAtUtc: now,
      );
    });
  }

  Future<void> setMenuItemActive(String itemId, bool isActive) async {
    final existing =
        await (select(menuItems)..where((t) => t.id.equals(itemId))).getSingleOrNull();
    if (existing == null) return;
    await _ensureEditableMess(existing.messId);
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await transaction(() async {
      await (update(menuItems)..where((t) => t.id.equals(itemId))).write(
        MenuItemsCompanion(
          isActive: Value(isActive),
          updatedAtUtc: Value(now),
          archivedAtUtc: Value(isActive ? null : now),
        ),
      );
      await db.messDao.bumpRevision(existing.messId, now);
      await db.auditDao.recordEvent(
        entityType: 'menu_item',
        entityId: itemId,
        actionType: isActive ? 'RESTORE' : 'ARCHIVE',
        oldValue: {'is_active': existing.isActive},
        newValue: {'is_active': isActive},
        performedAtUtc: now,
      );
    });
  }

  Future<List<MenuItemPriceHistoryData>> getItemPriceHistory(String menuItemId) {
    return (select(menuItemPriceHistory)
          ..where((t) => t.menuItemId.equals(menuItemId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.effectiveFromUtc, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.priceRevision, mode: OrderingMode.desc),
          ]))
        .get();
  }

  Future<MenuItemPriceHistoryData?> getApplicablePrice(String menuItemId, int atUtcMs) {
    return (select(menuItemPriceHistory)
          ..where((t) =>
              t.menuItemId.equals(menuItemId) &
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

  /// Adds a new non-overlapping price period (current or future-effective).
  /// Preserves all historical prices and logs an audit entry.
  Future<MenuItemPriceHistoryData> updateItemPrice({
    required String menuItemId,
    required int newPriceInPaise,
    int? effectiveFromUtc,
    String? reason,
  }) async {
    if (newPriceInPaise < 0) {
      throw const ValidationException('Price cannot be negative.');
    }
    final item =
        await (select(menuItems)..where((t) => t.id.equals(menuItemId))).getSingleOrNull();
    if (item == null) {
      throw const ValidationException('Menu item not found.');
    }
    await _ensureEditableMess(item.messId);

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final effectiveFrom = effectiveFromUtc ?? now;

    return transaction(() async {
      final history = await getItemPriceHistory(menuItemId);
      final latestRev = history.isEmpty
          ? 0
          : history.map((e) => e.priceRevision).reduce((a, b) => a > b ? a : b);

      // Check for invalid overlap with future records starting >= effectiveFrom.
      for (final row in history) {
        if (row.effectiveFromUtc >= effectiveFrom) {
          throw const ValidationException(
            'A price record already exists at or after the chosen effective timestamp.',
          );
        }
      }

      // Close the most recent open or spanning interval right before effectiveFrom.
      MenuItemPriceHistoryData? previousRow;
      for (final row in history) {
        if (row.effectiveFromUtc < effectiveFrom &&
            (row.effectiveUntilUtc == null || row.effectiveUntilUtc! >= effectiveFrom)) {
          previousRow = row;
          await (update(menuItemPriceHistory)..where((t) => t.id.equals(row.id))).write(
            MenuItemPriceHistoryCompanion(
              effectiveUntilUtc: Value(effectiveFrom - 1),
            ),
          );
        }
      }

      final newId = IdGenerator.newId();
      final nextRevision = latestRev + 1;
      await into(menuItemPriceHistory).insert(
        MenuItemPriceHistoryCompanion.insert(
          id: newId,
          messId: item.messId,
          menuItemId: menuItemId,
          priceInPaise: newPriceInPaise,
          effectiveFromUtc: effectiveFrom,
          priceRevision: Value(nextRevision),
          createdAtUtc: now,
        ),
      );

      await (update(menuItems)..where((t) => t.id.equals(menuItemId))).write(
        MenuItemsCompanion(updatedAtUtc: Value(now)),
      );
      await db.messDao.bumpRevision(item.messId, now);

      await db.auditDao.recordEvent(
        entityType: 'menu_item_price',
        entityId: menuItemId,
        actionType: 'PRICE_CHANGE',
        oldValue: previousRow == null
            ? null
            : {
                'price_in_paise': previousRow.priceInPaise,
                'price_revision': previousRow.priceRevision,
              },
        newValue: {
          'price_in_paise': newPriceInPaise,
          'price_revision': nextRevision,
          'effective_from_utc': effectiveFrom,
        },
        reason: reason,
        performedAtUtc: now,
      );

      return (select(menuItemPriceHistory)..where((t) => t.id.equals(newId))).getSingle();
    });
  }

  Future<void> _ensureEditableMess(String messId) async {
    final mess = await db.messDao.getMessById(messId);
    if (mess == null) {
      throw const ValidationException('Mess not found.');
    }
    if (mess.isImported) {
      throw const ValidationException(
        'Imported shared menus are read-only. Use "Clone as My Own Mess" to customize.',
      );
    }
  }
}
