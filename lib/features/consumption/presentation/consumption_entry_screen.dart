import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/database/daos/menu_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/formatters/currency_formatter.dart';
import 'package:mess_ledger/core/utilities/id_generator.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:mess_ledger/core/widgets/currency_text.dart';
import 'package:mess_ledger/core/widgets/empty_state.dart';
import 'package:mess_ledger/core/widgets/mess_switcher_bar.dart';
import 'package:mess_ledger/features/consumption/presentation/consumption_cart_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_controller.dart';
import 'package:mess_ledger/features/messes/presentation/mess_form_dialog.dart';
import 'package:mess_ledger/features/reconciliation/data/budget_notification_service.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';
import 'package:provider/provider.dart';

class ConsumptionEntryScreen extends StatefulWidget {
  const ConsumptionEntryScreen({super.key});

  @override
  State<ConsumptionEntryScreen> createState() => _ConsumptionEntryScreenState();
}

class _ConsumptionEntryScreenState extends State<ConsumptionEntryScreen> {
  final _searchCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  bool _packageMode = false;
  String? _selectedCategoryId;
  String? _selectedMealSessionId;
  bool _initializedSession = false;
  DateTime _selectedLocalDateTime = DateTime.now();
  bool _hasCustomDateTime = false;
  bool _saving = false;

  Future<_CatalogSnapshot>? _catalogFuture;
  String? _loadedMessId;
  int _loadedDataVersion = -1;
  int _loadedAtUtcMs = -1;

  @override
  void dispose() {
    _searchCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _ensureCatalogSynced(Mess mess, MessController controller) {
    if (!_initializedSession) {
      _selectedMealSessionId = context.read<PreferencesService>().defaultMealSessionId;
      _initializedSession = true;
    }
    if (!_hasCustomDateTime) {
      _selectedLocalDateTime = DateTime.now();
    }
    final targetUtcMs = _selectedLocalDateTime.toUtc().millisecondsSinceEpoch;
    if (_catalogFuture == null ||
        _loadedMessId != mess.id ||
        _loadedDataVersion != controller.dataVersion ||
        (_loadedAtUtcMs - targetUtcMs).abs() > 60000) {
      _loadedMessId = mess.id;
      _loadedDataVersion = controller.dataVersion;
      _loadedAtUtcMs = targetUtcMs;
      _catalogFuture = _loadCatalog(mess.id, targetUtcMs);
    }
  }

  Future<_CatalogSnapshot> _loadCatalog(String messId, int atUtcMs) async {
    final db = context.read<AppDatabase>();
    final categories = await db.menuDao.getCategories(messId);
    final items = await db.menuDao.getMenuWithPrices(messId, atUtcMs: atUtcMs);
    final packages = await db.mealPackageDao.getPackagesWithDetails(
      messId,
      atUtcMs: atUtcMs,
    );
    final sessions = await db.consumptionDao.getMealSessions();
    return _CatalogSnapshot(
      categories: categories,
      items: items,
      packages: packages,
      sessions: sessions,
    );
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedLocalDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedLocalDateTime),
    );
    if (time == null || !mounted) return;
    setState(() {
      _hasCustomDateTime = true;
      _selectedLocalDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
      _loadedAtUtcMs = -1; // Force price resolution for selected timestamp
    });
    _reloadPrices();
  }

  void _reloadPrices() {
    final mess =
        context.read<MessController>().selectedMess ??
        context.read<MessController>().activeMesses.firstOrNull;
    if (mess == null) return;
    final targetUtcMs = _selectedLocalDateTime.toUtc().millisecondsSinceEpoch;
    setState(() {
      _loadedAtUtcMs = targetUtcMs;
      _catalogFuture = _loadCatalog(mess.id, targetUtcMs);
    });
  }

  Future<void> _editQuantityDialog(CartItemSelection sel) async {
    final qtyCtrl = TextEditingController(
      text: MoneyMath.formatQuantityMilli(sel.quantityMilli),
    );
    final priceCtrl = TextEditingController(
      text: sel.manualPricePaise != null
          ? MoneyMath.formatEditablePaise(sel.manualPricePaise!)
          : '',
    );
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => ManagedDialogScope(
        onDispose: () {
          qtyCtrl.dispose();
          priceCtrl.dispose();
        },
        child: AlertDialog(
          title: Text(sel.itemWithPrice.item.itemName),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: qtyCtrl,
                  decoration: InputDecoration(
                    labelText: 'Quantity (${sel.itemWithPrice.item.defaultUnit})',
                    hintText: 'e.g. 1, 2, 0.5',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Manual Price Override (optional)',
                    hintText: 'Leave blank to use menu price',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );
    if (ok == true && mounted) {
      try {
        final milli = MoneyMath.parseQuantityToMilli(qtyCtrl.text);
        final cart = context.read<ConsumptionCartController>();
        cart.setItemQuantity(sel.itemWithPrice.item.id, milli);
        if (priceCtrl.text.trim().isNotEmpty) {
          cart.setItemManualPrice(
            sel.itemWithPrice.item.id,
            MoneyMath.parseMoneyToPaise(priceCtrl.text),
          );
        } else {
          cart.setItemManualPrice(sel.itemWithPrice.item.id, null);
        }
      } catch (e) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }

  Future<void> _confirmAndSave(Mess mess, List<MealSession> sessions) async {
    final cart = context.read<ConsumptionCartController>();
    if (cart.isEmpty || _saving) return;

    final prefs = context.read<PreferencesService>();
    if (!_hasCustomDateTime) {
      _selectedLocalDateTime = DateTime.now();
    }
    final consumedAtUtc = _selectedLocalDateTime.toUtc().millisecondsSinceEpoch;
    final totalPaise = _computeCartTotal(cart);
    final sessionName = sessions
        .where((s) => s.id == _selectedMealSessionId)
        .firstOrNull
        ?.name;

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Confirm Consumption',
              style: Theme.of(ctx).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              '${mess.name} • ${TimezoneHelper.formatDateTime(consumedAtUtc, mess.timezone, datePattern: prefs.dateFormat, use24Hour: prefs.use24Hour)}'
              '${sessionName != null ? ' • $sessionName' : ''}',
              style: Theme.of(ctx).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            ...cart.packages.map(
              (p) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  '${p.packageWithDetails.package.packageName} × ${MoneyMath.formatQuantityMilli(p.quantityMilli)}',
                ),
                subtitle: const Text('Meal Package'),
                trailing: CurrencyText(
                  MoneyMath.calculateTotalPaise(
                    unitPricePaise: p.effectiveUnitPricePaise,
                    quantityMilli: p.quantityMilli,
                  ),
                  currencyCode: mess.currencyCode,
                ),
              ),
            ),
            ...cart.items.map(
              (i) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  '${i.itemWithPrice.item.itemName} × ${MoneyMath.formatQuantityMilli(i.quantityMilli)} ${i.itemWithPrice.item.defaultUnit}',
                ),
                trailing: CurrencyText(
                  MoneyMath.calculateTotalPaise(
                    unitPricePaise: i.effectiveUnitPricePaise,
                    quantityMilli: i.quantityMilli,
                  ),
                  currencyCode: mess.currencyCode,
                ),
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'TOTAL',
                  style: Theme.of(ctx).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                CurrencyText(
                  totalPaise,
                  currencyCode: mess.currencyCode,
                  style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                    color: Theme.of(ctx).colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    child: const Text('Back'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: const Text('Save Consumption'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _saving = true);
    try {
      final db = context.read<AppDatabase>();
      final batchKey = IdGenerator.newId();
      await db.consumptionDao.recordBatchConsumption(
        messId: mess.id,
        consumedAtUtc: consumedAtUtc,
        batchIdempotencyKey: batchKey,
        mealSessionId: _selectedMealSessionId,
        batchNotes: _notesCtrl.text,
        items: cart.items
            .map(
              (e) => IndividualConsumptionInput(
                menuItemId: e.itemWithPrice.item.id,
                quantityMilli: e.quantityMilli,
                manualUnitPricePaise: e.manualPricePaise,
                explicitPriceSource: e.manualPricePaise != null
                    ? PriceSource.manualOverride
                    : (mess.isImported ? PriceSource.importedShared : null),
              ),
            )
            .toList(),
        packages: cart.packages
            .map(
              (p) => PackageConsumptionInput(
                packageId: p.packageWithDetails.package.id,
                quantityMilli: p.quantityMilli,
                manualUnitPricePaise: p.manualPricePaise,
                explicitPriceSource: p.manualPricePaise != null
                    ? PriceSource.manualOverride
                    : (mess.isImported ? PriceSource.importedShared : null),
              ),
            )
            .toList(),
      );

      final savedCount = cart.items.length + cart.packages.length;
      final savedTotalText = CurrencyFormatter.formatPaise(
        totalPaise,
        currencyCode: mess.currencyCode,
      );
      cart.clear();
      _notesCtrl.clear();
      if (!_hasCustomDateTime) {
        _selectedLocalDateTime = DateTime.now();
      }
      if (!mounted) return;
      context.read<MessController>().notifyDataChanged();
      await BudgetNotificationService.checkAndNotifyIfNeeded(
        db: db,
        prefs: prefs,
        mess: mess,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Saved $savedCount ${savedCount == 1 ? 'entry' : 'entries'} ($savedTotalText) to ledger.',
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  int _computeCartTotal(ConsumptionCartController cart) {
    var total = 0;
    for (final item in cart.items) {
      total += MoneyMath.calculateTotalPaise(
        unitPricePaise: item.effectiveUnitPricePaise,
        quantityMilli: item.quantityMilli,
      );
    }
    for (final pkg in cart.packages) {
      total += MoneyMath.calculateTotalPaise(
        unitPricePaise: pkg.effectiveUnitPricePaise,
        quantityMilli: pkg.quantityMilli,
      );
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final messController = context.watch<MessController>();
    final cart = context.watch<ConsumptionCartController>();
    final prefs = context.watch<PreferencesService>();
    final mess =
        messController.selectedMess ?? messController.activeMesses.firstOrNull;
    if (mess != null) {
      cart.syncMessSilent(mess.id);
      _ensureCatalogSynced(mess, messController);
    }
    final totalPaise = _computeCartTotal(cart);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Consumption'),
        actions: [
          if (!cart.isEmpty)
            TextButton(
              onPressed: () {
                cart.clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Cleared selected items.')),
                );
              },
              child: const Text('Clear'),
            ),
        ],
      ),
      body: mess == null
          ? EmptyState(
              icon: Icons.add_shopping_cart_outlined,
              title: 'No Mess Available',
              message: 'Create a mess or import a shared menu first to record meals.',
              actionLabel: 'Create Mess',
              onAction: () => showMessFormDialog(context),
            )
          : Column(
              children: [
                MessSwitcherBar(
                  includeAllOption: false,
                  onAddMess: () => showMessFormDialog(context),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _pickDateTime,
                          icon: const Icon(Icons.schedule, size: 18),
                          label: Text(
                            TimezoneHelper.formatDateTime(
                              _selectedLocalDateTime
                                  .toUtc()
                                  .millisecondsSinceEpoch,
                              mess.timezone,
                              datePattern: prefs.dateFormat,
                              use24Hour: prefs.use24Hour,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(value: false, label: Text('Items')),
                          ButtonSegment(value: true, label: Text('Packages')),
                        ],
                        selected: {_packageMode},
                        onSelectionChanged: (s) =>
                            setState(() => _packageMode = s.first),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: FutureBuilder<_CatalogSnapshot>(
                    future: _catalogFuture,
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final catalog = snapshot.data!;
                      return Column(
                        children: [
                          if (catalog.sessions.isNotEmpty)
                            SizedBox(
                              height: 44,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: ChoiceChip(
                                      label: const Text('No Session'),
                                      selected: _selectedMealSessionId == null,
                                      onSelected: (_) => setState(
                                        () => _selectedMealSessionId = null,
                                      ),
                                    ),
                                  ),
                                  for (final session in catalog.sessions)
                                    Padding(
                                      padding: const EdgeInsets.only(right: 6),
                                      child: ChoiceChip(
                                        label: Text(session.name),
                                        selected:
                                            _selectedMealSessionId ==
                                            session.id,
                                        onSelected: (_) => setState(
                                          () => _selectedMealSessionId =
                                              session.id,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
                            child: TextField(
                              controller: _searchCtrl,
                              decoration: InputDecoration(
                                hintText: _packageMode
                                    ? 'Search meal packages...'
                                    : 'Search items...',
                                prefixIcon: const Icon(Icons.search),
                                suffixIcon: _searchCtrl.text.isEmpty
                                    ? null
                                    : IconButton(
                                        icon: const Icon(Icons.clear),
                                        onPressed: () =>
                                            setState(() => _searchCtrl.clear()),
                                      ),
                                isDense: true,
                              ),
                              onChanged: (_) => setState(() {}),
                            ),
                          ),
                          if (!_packageMode && catalog.categories.isNotEmpty)
                            SizedBox(
                              height: 42,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: FilterChip(
                                      label: const Text('All'),
                                      selected: _selectedCategoryId == null,
                                      onSelected: (_) => setState(
                                        () => _selectedCategoryId = null,
                                      ),
                                    ),
                                  ),
                                  for (final c in catalog.categories)
                                    Padding(
                                      padding: const EdgeInsets.only(right: 6),
                                      child: FilterChip(
                                        label: Text(c.name),
                                        selected: _selectedCategoryId == c.id,
                                        onSelected: (_) => setState(
                                          () => _selectedCategoryId =
                                              _selectedCategoryId == c.id
                                              ? null
                                              : c.id,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          Expanded(
                            child: _packageMode
                                ? _buildPackagesList(
                                    mess,
                                    catalog.packages,
                                    cart,
                                  )
                                : _buildItemsList(mess, catalog.items, cart),
                          ),
                          if (!cart.isEmpty)
                            _SelectedSummaryBar(
                              mess: mess,
                              cart: cart,
                              totalPaise: totalPaise,
                              notesController: _notesCtrl,
                              saving: _saving,
                              onEditItem: _editQuantityDialog,
                              onSave: () =>
                                  _confirmAndSave(mess, catalog.sessions),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildItemsList(
    Mess mess,
    List<MenuItemWithPrice> items,
    ConsumptionCartController cart,
  ) {
    final q = _searchCtrl.text.trim().toLowerCase();
    final filtered = items.where((e) {
      if (_selectedCategoryId != null && e.category.id != _selectedCategoryId) {
        return false;
      }
      if (q.isNotEmpty && !e.item.itemName.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).toList();

    if (filtered.isEmpty) {
      return EmptyState(
        icon: Icons.fastfood_outlined,
        title: 'No Menu Items Available',
        message: 'Add food items in the Menu tab first.',
        actionLabel: 'Go to Menu',
        onAction: () => context.go('/menu'),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      itemCount: filtered.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final entry = filtered[index];
        final qtyMilli = cart.quantityForItem(entry.item.id);
        final pricePaise = entry.currentPrice?.priceInPaise;

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 4,
            vertical: 2,
          ),
          title: Text(entry.item.itemName),
          subtitle: Text(
            '${entry.category.name} • ${pricePaise != null ? '' : 'No price set • '}per ${entry.item.defaultUnit}',
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (pricePaise != null)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: CurrencyText(
                    pricePaise,
                    currencyCode: mess.currencyCode,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              if (qtyMilli > 0) ...[
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () =>
                      cart.setItemQuantity(entry.item.id, qtyMilli - 1000),
                ),
                InkWell(
                  onTap: () {
                    final sel = cart.items
                        .where((i) => i.itemWithPrice.item.id == entry.item.id)
                        .firstOrNull;
                    if (sel != null) _editQuantityDialog(sel);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    child: Text(
                      MoneyMath.formatQuantityMilli(qtyMilli),
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
              IconButton(
                icon: Icon(
                  qtyMilli > 0 ? Icons.add_circle : Icons.add_circle_outline,
                  color: Theme.of(context).colorScheme.primary,
                ),
                onPressed: pricePaise == null
                    ? null
                    : () => cart.addItem(entry),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPackagesList(
    Mess mess,
    List<MealPackageWithDetails> packages,
    ConsumptionCartController cart,
  ) {
    final q = _searchCtrl.text.trim().toLowerCase();
    final filtered = packages.where((p) {
      if (q.isEmpty) return true;
      return p.package.packageName.toLowerCase().contains(q);
    }).toList();

    if (filtered.isEmpty) {
      return EmptyState(
        icon: Icons.inventory_2_outlined,
        title: 'No Meal Packages',
        message:
            'Create meal packages in the Menu tab to record them in one tap.',
        actionLabel: 'Open Menu',
        onAction: () => context.go('/menu'),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      itemCount: filtered.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final pkg = filtered[index];
        final qtyMilli = cart.quantityForPackage(pkg.package.id);
        final pricePaise = pkg.currentPrice?.priceInPaise;
        final compText = pkg.components
            .map(
              (c) =>
                  '${MoneyMath.formatQuantityMilli(c.component.defaultQuantityMilli)} ${c.menuItem.itemName}',
            )
            .join(' + ');

        return Card(
          child: ListTile(
            title: Text(pkg.package.packageName),
            subtitle: Text(compText),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (pricePaise != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: CurrencyText(
                      pricePaise,
                      currencyCode: mess.currencyCode,
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                if (qtyMilli > 0) ...[
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () => cart.setPackageQuantity(
                      pkg.package.id,
                      qtyMilli - 1000,
                    ),
                  ),
                  Text(
                    MoneyMath.formatQuantityMilli(qtyMilli),
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
                IconButton(
                  icon: Icon(
                    qtyMilli > 0 ? Icons.add_circle : Icons.add_circle_outline,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: pricePaise == null
                      ? null
                      : () => cart.addPackage(pkg),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SelectedSummaryBar extends StatelessWidget {
  const _SelectedSummaryBar({
    required this.mess,
    required this.cart,
    required this.totalPaise,
    required this.notesController,
    required this.saving,
    required this.onEditItem,
    required this.onSave,
  });

  final Mess mess;
  final ConsumptionCartController cart;
  final int totalPaise;
  final TextEditingController notesController;
  final bool saving;
  final ValueChanged<CartItemSelection> onEditItem;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      elevation: 6,
      color: theme.colorScheme.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final pkg in cart.packages)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: InputChip(
                        deleteIcon: const Icon(Icons.close, size: 18),
                        label: Text(
                          '${pkg.packageWithDetails.package.packageName} × ${MoneyMath.formatQuantityMilli(pkg.quantityMilli)}',
                        ),
                        onDeleted: () => cart.removePackage(
                          pkg.packageWithDetails.package.id,
                        ),
                      ),
                    ),
                  for (final item in cart.items)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: InputChip(
                        deleteIcon: const Icon(Icons.close, size: 18),
                        label: Text(
                          '${item.itemWithPrice.item.itemName} × ${MoneyMath.formatQuantityMilli(item.quantityMilli)}',
                        ),
                        onPressed: () => onEditItem(item),
                        onDeleted: () =>
                            cart.removeItem(item.itemWithPrice.item.id),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: notesController,
              decoration: const InputDecoration(
                hintText: 'Optional note (e.g. extra butter, friend guest)',
                isDense: true,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('SELECTED TOTAL', style: theme.textTheme.labelSmall),
                      CurrencyText(
                        totalPaise,
                        currencyCode: mess.currencyCode,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: saving ? null : onSave,
                  icon: const Icon(Icons.check),
                  label: Text(saving ? 'Saving...' : 'SAVE CONSUMPTION'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CatalogSnapshot {
  const _CatalogSnapshot({
    required this.categories,
    required this.items,
    required this.packages,
    required this.sessions,
  });

  final List<MenuCategory> categories;
  final List<MenuItemWithPrice> items;
  final List<MealPackageWithDetails> packages;
  final List<MealSession> sessions;
}
