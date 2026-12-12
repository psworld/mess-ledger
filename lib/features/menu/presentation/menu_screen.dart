import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/database/daos/menu_dao.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/core/widgets/currency_text.dart';
import 'package:mess_ledger/core/widgets/empty_state.dart';
import 'package:mess_ledger/core/widgets/mess_switcher_bar.dart';
import 'package:mess_ledger/features/consumption/presentation/consumption_cart_controller.dart';
import 'package:mess_ledger/features/menu/presentation/menu_dialogs.dart';
import 'package:mess_ledger/features/menu/presentation/menu_item_detail_sheet.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_form_dialog.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

enum MenuSortOption { categoryOrder, alphabetical, priceLowToHigh, priceHighToLow }

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final _searchCtrl = TextEditingController();
  String? _selectedCategoryId;
  bool _showPackagesTab = false;
  bool _showArchived = false;
  MenuSortOption _sortOption = MenuSortOption.categoryOrder;

  Future<_MenuSnapshot>? _future;
  String? _loadedMessId;
  int _loadedDataVersion = -1;
  bool _loadedArchived = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = context.watch<MessController>();
    final mess = controller.selectedMess ?? controller.activeMesses.firstOrNull;
    if (mess != null &&
        (_future == null ||
            _loadedMessId != mess.id ||
            _loadedDataVersion != controller.dataVersion ||
            _loadedArchived != _showArchived)) {
      _loadedMessId = mess.id;
      _loadedDataVersion = controller.dataVersion;
      _loadedArchived = _showArchived;
      _future = _loadMenu(mess.id);
    }
  }

  Future<_MenuSnapshot> _loadMenu(String messId) async {
    final db = context.read<AppDatabase>();
    final categories = await db.menuDao.getCategories(
      messId,
      includeArchived: _showArchived,
    );
    final items = await db.menuDao.getMenuWithPrices(
      messId,
      includeArchived: _showArchived,
    );
    final packages = await db.mealPackageDao.getPackagesWithDetails(
      messId,
      includeArchived: _showArchived,
    );
    return _MenuSnapshot(categories: categories, items: items, packages: packages);
  }

  void _refresh() {
    context.read<MessController>().notifyDataChanged();
  }

  Future<void> _cloneMess(Mess mess) async {
    final nameCtrl = TextEditingController(text: '${mess.name} (My Copy)');
    final clonedName = await showDialog<String>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: nameCtrl.dispose,
        child: AlertDialog(
          title: const Text('Clone as My Own Mess'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Creates a separate editable copy of this menu with its own identity.',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Mess Name'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(null),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(nameCtrl.text),
              child: const Text('Clone'),
            ),
          ],
        ),
      ),
    );
    if (clonedName != null && mounted) {
      await context.read<MessController>().cloneImportedMess(mess.id, clonedName);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Cloned "${clonedName.trim()}" as editable mess.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MessController>();
    final prefs = context.watch<PreferencesService>();
    final messes = controller.activeMesses;
    final mess = controller.selectedMess ?? messes.firstOrNull;
    final isCompact = prefs.menuLayout == MenuLayoutMode.compact;

    return Scaffold(
      appBar: AppBar(
        title: Text(mess?.name ?? 'Menu'),
        actions: [
          if (mess != null)
            IconButton(
              tooltip: 'Export / Share Menu',
              icon: const Icon(Icons.share_outlined),
              onPressed: () => context.push('/sharing', extra: mess.id),
            ),
          IconButton(
            tooltip: isCompact ? 'Comfortable Layout' : 'Compact Layout',
            icon: Icon(isCompact ? Icons.view_agenda_outlined : Icons.table_rows_outlined),
            onPressed: () => prefs.setMenuLayout(
              isCompact ? MenuLayoutMode.comfortable : MenuLayoutMode.compact,
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (action) async {
              if (action == 'toggle_archived') {
                setState(() => _showArchived = !_showArchived);
              } else if (action == 'add_category' && mess != null) {
                if (await showCategoryFormDialog(context, messId: mess.id)) {
                  _refresh();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Category added to menu.')),
                    );
                  }
                }
              }
            },
            itemBuilder: (context) => [
              if (mess != null && !mess.isImported)
                const PopupMenuItem(
                  value: 'add_category',
                  child: Text('Add Category'),
                ),
              CheckedPopupMenuItem(
                value: 'toggle_archived',
                checked: _showArchived,
                child: const Text('Show Archived'),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: mess == null || mess.isImported
          ? null
          : FloatingActionButton.extended(
              onPressed: () async {
                final snapshot = await _future;
                if (!context.mounted || snapshot == null) return;
                if (_showPackagesTab) {
                  if (await showMealPackageFormDialog(
                    context,
                    mess: mess,
                    items: snapshot.items.where((e) => e.item.isActive).toList(),
                  )) {
                    _refresh();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Meal package saved.')),
                      );
                    }
                  }
                } else {
                  if (snapshot.categories.isEmpty) {
                    final createdCat =
                        await showCategoryFormDialog(context, messId: mess.id);
                    if (!createdCat || !context.mounted) return;
                    _refresh();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Category added to menu.')),
                    );
                    return;
                  }
                  if (await showMenuItemFormDialog(
                    context,
                    mess: mess,
                    categories:
                        snapshot.categories.where((c) => !c.isArchived).toList(),
                  )) {
                    _refresh();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Menu item added.')),
                      );
                    }
                  }
                }
              },
              icon: const Icon(Icons.add),
              label: Text(_showPackagesTab ? 'Add Package' : 'Add Item'),
            ),
      body: mess == null
          ? EmptyState(
              icon: Icons.restaurant_menu_outlined,
              title: 'No Mess Selected',
              message:
                  'Create a mess or import a shared .messmenu file to browse food items and prices.',
              actionLabel: 'Create Mess',
              onAction: () => showMessFormDialog(context),
              secondaryLabel: 'Import Menu',
              onSecondaryAction: () => context.push('/sharing'),
            )
          : Column(
              children: [
                MessSwitcherBar(
                  includeAllOption: false,
                  onAddMess: () => showMessFormDialog(context),
                ),
                const Divider(height: 1),
                if (mess.isImported) _ImportedMenuBanner(mess: mess, onClone: () => _cloneMess(mess)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchCtrl,
                          decoration: InputDecoration(
                            hintText: _showPackagesTab
                                ? 'Search meal packages...'
                                : 'Search menu items...',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _searchCtrl.text.isEmpty
                                ? null
                                : IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () => setState(() => _searchCtrl.clear()),
                                  ),
                            isDense: true,
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 8),
                      PopupMenuButton<MenuSortOption>(
                        tooltip: 'Sort menu',
                        initialValue: _sortOption,
                        onSelected: (v) => setState(() => _sortOption = v),
                        icon: const Icon(Icons.sort),
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: MenuSortOption.categoryOrder,
                            child: Text('Grouped by category'),
                          ),
                          PopupMenuItem(
                            value: MenuSortOption.alphabetical,
                            child: Text('Alphabetical (A–Z)'),
                          ),
                          PopupMenuItem(
                            value: MenuSortOption.priceLowToHigh,
                            child: Text('Price: Low to High'),
                          ),
                          PopupMenuItem(
                            value: MenuSortOption.priceHighToLow,
                            child: Text('Price: High to Low'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                        value: false,
                        icon: Icon(Icons.fastfood_outlined, size: 18),
                        label: Text('Individual Items'),
                      ),
                      ButtonSegment(
                        value: true,
                        icon: Icon(Icons.inventory_2_outlined, size: 18),
                        label: Text('Meal Packages'),
                      ),
                    ],
                    selected: {_showPackagesTab},
                    onSelectionChanged: (sel) => setState(() => _showPackagesTab = sel.first),
                  ),
                ),
                Expanded(
                  child: FutureBuilder<_MenuSnapshot>(
                    future: _future,
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final data = snapshot.data!;
                      if (_showPackagesTab) {
                        return _PackagesView(
                          mess: mess,
                          packages: data.packages,
                          allItems: data.items,
                          query: _searchCtrl.text,
                          onChanged: _refresh,
                        );
                      }
                      return _ItemsView(
                        mess: mess,
                        categories: data.categories,
                        items: data.items,
                        selectedCategoryId: _selectedCategoryId,
                        onSelectCategory: (id) => setState(() => _selectedCategoryId = id),
                        query: _searchCtrl.text,
                        sortOption: _sortOption,
                        isCompact: isCompact,
                        onChanged: _refresh,
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

class _ImportedMenuBanner extends StatelessWidget {
  const _ImportedMenuBanner({
    required this.mess,
    required this.onClone,
  });

  final Mess mess;
  final VoidCallback onClone;

  @override
  Widget build(BuildContext context) {
    final importedAt = mess.lastImportedAtUtc;
    final ageDays = importedAt == null
        ? 0
        : DateTime.now()
            .toUtc()
            .difference(DateTime.fromMillisecondsSinceEpoch(importedAt, isUtc: true))
            .inDays;
    final isStale = ageDays >= 30;
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      color: isStale
          ? theme.colorScheme.errorContainer.withValues(alpha: 0.5)
          : theme.colorScheme.secondaryContainer.withValues(alpha: 0.45),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(
            isStale ? Icons.warning_amber_rounded : Icons.lock_outline,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              isStale
                  ? 'Imported Rev ${mess.sourceRevision} ($ageDays days old). Check with menu creator for a newer .messmenu file.'
                  : 'Read-only shared menu (Rev ${mess.sourceRevision}). Updates are manual via .messmenu import.',
              style: theme.textTheme.bodySmall,
            ),
          ),
          TextButton(
            onPressed: onClone,
            child: const Text('Clone'),
          ),
        ],
      ),
    );
  }
}

class _ItemsView extends StatelessWidget {
  const _ItemsView({
    required this.mess,
    required this.categories,
    required this.items,
    required this.selectedCategoryId,
    required this.onSelectCategory,
    required this.query,
    required this.sortOption,
    required this.isCompact,
    required this.onChanged,
  });

  final Mess mess;
  final List<MenuCategory> categories;
  final List<MenuItemWithPrice> items;
  final String? selectedCategoryId;
  final ValueChanged<String?> onSelectCategory;
  final String query;
  final MenuSortOption sortOption;
  final bool isCompact;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();
    final prefs = context.watch<PreferencesService>();
    final q = query.trim().toLowerCase();

    final filtered = items.where((e) {
      if (selectedCategoryId != null && e.category.id != selectedCategoryId) {
        return false;
      }
      if (q.isNotEmpty &&
          !e.item.itemName.toLowerCase().contains(q) &&
          !e.category.name.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).toList();

    switch (sortOption) {
      case MenuSortOption.categoryOrder:
        filtered.sort((a, b) {
          final catCmp = a.category.displayOrder.compareTo(b.category.displayOrder);
          if (catCmp != 0) return catCmp;
          return a.item.itemName.compareTo(b.item.itemName);
        });
      case MenuSortOption.alphabetical:
        filtered.sort((a, b) => a.item.itemName.compareTo(b.item.itemName));
      case MenuSortOption.priceLowToHigh:
        filtered.sort(
          (a, b) => (a.currentPrice?.priceInPaise ?? 0)
              .compareTo(b.currentPrice?.priceInPaise ?? 0),
        );
      case MenuSortOption.priceHighToLow:
        filtered.sort(
          (a, b) => (b.currentPrice?.priceInPaise ?? 0)
              .compareTo(a.currentPrice?.priceInPaise ?? 0),
        );
    }

    final updatedAt = TimezoneHelper.formatDateTime(
      mess.updatedAtUtc,
      mess.timezone,
      datePattern: prefs.dateFormat,
      use24Hour: prefs.use24Hour,
    );

    return Column(
      children: [
        if (categories.isNotEmpty)
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: selectedCategoryId == null,
                    onSelected: (_) => onSelectCategory(null),
                  ),
                ),
                for (final cat in categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: InputChip(
                      label: Text(cat.name),
                      selected: selectedCategoryId == cat.id,
                      onSelected: (_) => onSelectCategory(
                        selectedCategoryId == cat.id ? null : cat.id,
                      ),
                      onDeleted: mess.isImported
                          ? null
                          : () async {
                              await showCategoryFormDialog(
                                context,
                                messId: mess.id,
                                existing: cat,
                              );
                              onChanged();
                            },
                      deleteIcon: const Icon(Icons.edit_outlined, size: 16),
                    ),
                  ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Rev ${mess.sourceRevision} • Updated $updatedAt',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${filtered.length} items',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? EmptyState(
                  icon: Icons.menu_book_outlined,
                  title: categories.isEmpty ? 'No Categories Yet' : 'No Matching Menu Items',
                  message: mess.isImported
                      ? 'No items match your current filter.'
                      : 'Add categories (Breakfast, Lunch, Dinner) and items with prices.',
                  actionLabel: mess.isImported
                      ? null
                      : (categories.isEmpty ? 'Add Category' : 'Add Item'),
                  onAction: mess.isImported
                      ? null
                      : () async {
                          if (categories.isEmpty) {
                            if (await showCategoryFormDialog(context, messId: mess.id)) {
                              onChanged();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Category added to menu.')),
                                );
                              }
                            }
                          } else {
                            if (await showMenuItemFormDialog(
                              context,
                              mess: mess,
                              categories: categories,
                            )) {
                              onChanged();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Menu item added.')),
                                );
                              }
                            }
                          }
                        },
                )
              : sortOption == MenuSortOption.categoryOrder && selectedCategoryId == null
                  ? _GroupedMenuList(
                      mess: mess,
                      categories: categories,
                      items: filtered,
                      isCompact: isCompact,
                      onTapItem: (entry) => _openDetail(context, db, entry),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 96),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) => _MenuItemRow(
                        mess: mess,
                        entry: filtered[index],
                        isCompact: isCompact,
                        onTap: () => _openDetail(context, db, filtered[index]),
                      ),
                    ),
        ),
      ],
    );
  }

  void _openDetail(BuildContext context, AppDatabase db, MenuItemWithPrice entry) {
    showMenuItemDetailSheet(
      context,
      mess: mess,
      entry: entry,
      onEditItem: () async {
        if (await showMenuItemFormDialog(
          context,
          mess: mess,
          categories: categories,
          existing: entry,
        )) {
          onChanged();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Updated "${entry.item.itemName}".')),
            );
          }
        }
      },
      onUpdatePrice: () async {
        if (await showUpdatePriceDialog(
          context,
          mess: mess,
          title: entry.item.itemName,
          currentPricePaise: entry.currentPrice?.priceInPaise,
          onSave: (newPaise, effectiveUtc, reason) => db.menuDao.updateItemPrice(
            menuItemId: entry.item.id,
            newPriceInPaise: newPaise,
            effectiveFromUtc: effectiveUtc,
            reason: reason,
          ),
        )) {
          onChanged();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Price updated for "${entry.item.itemName}".')),
            );
          }
        }
      },
      onToggleArchive: () async {
        final nextActive = !entry.item.isActive;
        await db.menuDao.setMenuItemActive(entry.item.id, nextActive);
        onChanged();
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                nextActive
                    ? 'Restored "${entry.item.itemName}".'
                    : 'Archived "${entry.item.itemName}".',
              ),
            ),
          );
        }
      },
    );
  }
}

class _GroupedMenuList extends StatelessWidget {
  const _GroupedMenuList({
    required this.mess,
    required this.categories,
    required this.items,
    required this.isCompact,
    required this.onTapItem,
  });

  final Mess mess;
  final List<MenuCategory> categories;
  final List<MenuItemWithPrice> items;
  final bool isCompact;
  final ValueChanged<MenuItemWithPrice> onTapItem;

  @override
  Widget build(BuildContext context) {
    final byCategory = <String, List<MenuItemWithPrice>>{};
    for (final entry in items) {
      byCategory.putIfAbsent(entry.category.id, () => []).add(entry);
    }
    final activeGroups = categories.where((c) => byCategory.containsKey(c.id)).toList();

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 96),
      itemCount: activeGroups.length,
      itemBuilder: (context, index) {
        final cat = activeGroups[index];
        final catItems = byCategory[cat.id]!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 14, bottom: 6),
              child: Text(
                cat.name.toUpperCase(),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
              ),
            ),
            Card(
              child: Column(
                children: [
                  for (var i = 0; i < catItems.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    _MenuItemRow(
                      mess: mess,
                      entry: catItems[i],
                      isCompact: isCompact,
                      onTap: () => onTapItem(catItems[i]),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MenuItemRow extends StatelessWidget {
  const _MenuItemRow({
    required this.mess,
    required this.entry,
    required this.isCompact,
    required this.onTap,
  });

  final Mess mess;
  final MenuItemWithPrice entry;
  final bool isCompact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final price = entry.currentPrice?.priceInPaise;
    return ListTile(
      dense: isCompact,
      onTap: onTap,
      title: Text(
        entry.item.itemName,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          decoration: entry.item.isActive ? null : TextDecoration.lineThrough,
        ),
      ),
      subtitle: isCompact
          ? null
          : Text(
              entry.item.isActive
                  ? 'per ${entry.item.defaultUnit}'
                  : 'Archived • per ${entry.item.defaultUnit}',
              style: theme.textTheme.bodySmall,
            ),
      trailing: price == null
          ? const Text('No price')
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CurrencyText(
                  price,
                  currencyCode: mess.currencyCode,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                Text(
                  ' / ${entry.item.defaultUnit}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
    );
  }
}

class _PackagesView extends StatelessWidget {
  const _PackagesView({
    required this.mess,
    required this.packages,
    required this.allItems,
    required this.query,
    required this.onChanged,
  });

  final Mess mess;
  final List<MealPackageWithDetails> packages;
  final List<MenuItemWithPrice> allItems;
  final String query;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final db = context.read<AppDatabase>();
    final q = query.trim().toLowerCase();
    final filtered = packages.where((p) {
      if (q.isEmpty) return true;
      return p.package.packageName.toLowerCase().contains(q) ||
          p.components.any((c) => c.menuItem.itemName.toLowerCase().contains(q));
    }).toList();

    if (filtered.isEmpty) {
      return EmptyState(
        icon: Icons.inventory_2_outlined,
        title: 'No Meal Packages',
        message:
            'Fixed-price meal packages let you record a thali or combo in one tap without double-charging included items.',
        actionLabel: mess.isImported ? null : 'Create Meal Package',
        onAction: mess.isImported
            ? null
            : () async {
                if (await showMealPackageFormDialog(
                  context,
                  mess: mess,
                  items: allItems.where((e) => e.item.isActive).toList(),
                )) {
                  onChanged();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Meal package created.')),
                    );
                  }
                }
              },
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      itemCount: filtered.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final pkg = filtered[index];
        final componentsSummary = pkg.components
            .map(
              (c) =>
                  '${MoneyMath.formatQuantityMilli(c.component.defaultQuantityMilli)} ${c.component.unitSnapshot} ${c.menuItem.itemName}',
            )
            .join(' + ');

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        pkg.package.packageName,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    if (pkg.currentPrice != null)
                      CurrencyText(
                        pkg.currentPrice!.priceInPaise,
                        currencyCode: mess.currencyCode,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  componentsSummary,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: pkg.package.isActive
                          ? () {
                              ScaffoldMessenger.maybeOf(context)?.clearSnackBars();
                              context.read<ConsumptionCartController>().addPackage(pkg);
                              context.read<MessController>().selectMess(mess.id);
                              context.go('/consume');
                            }
                          : null,
                      icon: const Icon(Icons.add_shopping_cart, size: 18),
                      label: const Text('Add to Consumption'),
                    ),
                    if (!mess.isImported) ...[
                      OutlinedButton(
                        onPressed: () async {
                          if (await showUpdatePriceDialog(
                            context,
                            mess: mess,
                            title: pkg.package.packageName,
                            currentPricePaise: pkg.currentPrice?.priceInPaise,
                            onSave: (newPaise, effectiveUtc, reason) =>
                                db.mealPackageDao.updatePackagePrice(
                              packageId: pkg.package.id,
                              newPriceInPaise: newPaise,
                              effectiveFromUtc: effectiveUtc,
                              reason: reason,
                            ),
                          )) {
                            onChanged();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Price updated for "${pkg.package.packageName}".',
                                  ),
                                ),
                              );
                            }
                          }
                        },
                        child: const Text('Update Price'),
                      ),
                      TextButton(
                        onPressed: () async {
                          if (await showMealPackageFormDialog(
                            context,
                            mess: mess,
                            items: allItems.where((e) => e.item.isActive).toList(),
                            existing: pkg,
                          )) {
                            onChanged();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Updated "${pkg.package.packageName}".'),
                                ),
                              );
                            }
                          }
                        },
                        child: const Text('Edit'),
                      ),
                      TextButton(
                        onPressed: () async {
                          final nextActive = !pkg.package.isActive;
                          await db.mealPackageDao.setPackageActive(
                            pkg.package.id,
                            nextActive,
                          );
                          onChanged();
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  nextActive
                                      ? 'Restored "${pkg.package.packageName}".'
                                      : 'Archived "${pkg.package.packageName}".',
                                ),
                              ),
                            );
                          }
                        },
                        child: Text(pkg.package.isActive ? 'Archive' : 'Restore'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MenuSnapshot {
  const _MenuSnapshot({
    required this.categories,
    required this.items,
    required this.packages,
  });

  final List<MenuCategory> categories;
  final List<MenuItemWithPrice> items;
  final List<MealPackageWithDetails> packages;
}
