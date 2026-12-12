import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/database/daos/menu_dao.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/core/widgets/confirm_dialog.dart';
import 'package:provider/provider.dart';

Future<bool> showCategoryFormDialog(
  BuildContext context, {
  required String messId,
  MenuCategory? existing,
}) async {
  final nameCtrl = TextEditingController(text: existing?.name ?? '');
  final descCtrl = TextEditingController(text: existing?.description ?? '');
  final orderCtrl = TextEditingController(text: '${existing?.displayOrder ?? 0}');
  final formKey = GlobalKey<FormState>();

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => ManagedDialogScope(
      onDispose: () {
        nameCtrl.dispose();
        descCtrl.dispose();
        orderCtrl.dispose();
      },
      child: AlertDialog(
        title: Text(existing == null ? 'Add Category' : 'Edit Category'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Category Name *',
                  hintText: 'e.g. Breakfast, Lunch, Snacks, Dinner',
                ),
                textCapitalization: TextCapitalization.words,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: orderCtrl,
                decoration: const InputDecoration(labelText: 'Display Order'),
                keyboardType: TextInputType.number,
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
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;
              final db = context.read<AppDatabase>();
              final order = int.tryParse(orderCtrl.text.trim()) ?? 0;
              if (existing == null) {
                await db.menuDao.createCategory(
                  messId: messId,
                  name: nameCtrl.text,
                  description: descCtrl.text,
                  displayOrder: order,
                );
              } else {
                await db.menuDao.updateCategory(
                  id: existing.id,
                  name: nameCtrl.text,
                  description: descCtrl.text,
                  displayOrder: order,
                );
              }
              if (ctx.mounted) Navigator.of(ctx).pop(true);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    ),
  );
  return saved ?? false;
}

Future<bool> showMenuItemFormDialog(
  BuildContext context, {
  required Mess mess,
  required List<MenuCategory> categories,
  MenuItemWithPrice? existing,
}) async {
  if (categories.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Create a menu category first.')),
    );
    return false;
  }

  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController(text: existing?.item.itemName ?? '');
  final descCtrl = TextEditingController(text: existing?.item.description ?? '');
  final priceCtrl = TextEditingController(
    text: existing?.currentPrice != null
        ? MoneyMath.formatEditablePaise(existing!.currentPrice!.priceInPaise)
        : '',
  );
  final customUnitCtrl = TextEditingController();
  var selectedCategoryId = existing?.item.categoryId ?? categories.first.id;
  var selectedUnit = existing?.item.defaultUnit ?? FoodUnits.defaults.first;
  var useCustomUnit = !FoodUnits.defaults.contains(selectedUnit);
  if (useCustomUnit) {
    customUnitCtrl.text = selectedUnit;
  }

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => ManagedDialogScope(
      onDispose: () {
        nameCtrl.dispose();
        descCtrl.dispose();
        priceCtrl.dispose();
        customUnitCtrl.dispose();
      },
      child: StatefulBuilder(
        builder: (ctx, setState) {
          return AlertDialog(
            title: Text(existing == null ? 'Add Menu Item' : 'Edit Menu Item'),
            content: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: selectedCategoryId,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: categories
                          .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => selectedCategoryId = v);
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: nameCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Item Name *',
                        hintText: 'e.g. Dal, Chapati, Paneer',
                      ),
                      textCapitalization: TextCapitalization.words,
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: useCustomUnit ? '__custom__' : selectedUnit,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Unit'),
                      items: [
                        ...FoodUnits.defaults.map(
                          (u) => DropdownMenuItem(value: u, child: Text(u)),
                        ),
                        const DropdownMenuItem(
                          value: '__custom__',
                          child: Text('Custom unit...'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v == '__custom__') {
                          setState(() => useCustomUnit = true);
                        } else if (v != null) {
                          setState(() {
                            useCustomUnit = false;
                            selectedUnit = v;
                          });
                        }
                      },
                    ),
                    if (useCustomUnit) ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: customUnitCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Custom Unit *',
                          hintText: 'e.g. packet, scoop',
                        ),
                        validator: (v) => (useCustomUnit && (v == null || v.trim().isEmpty))
                            ? 'Enter custom unit'
                            : null,
                      ),
                    ],
                    if (existing == null) ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: priceCtrl,
                        decoration: InputDecoration(
                          labelText: 'Initial Price (${mess.currencyCode}) *',
                          hintText: 'e.g. 20 or 15.50',
                        ),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        validator: (v) {
                          try {
                            MoneyMath.parseMoneyToPaise(v ?? '');
                            return null;
                          } catch (e) {
                            return e.toString();
                          }
                        },
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: descCtrl,
                      decoration: const InputDecoration(labelText: 'Description (optional)'),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;
                  final db = context.read<AppDatabase>();
                  final unit =
                      useCustomUnit ? customUnitCtrl.text.trim() : selectedUnit;
                  if (existing == null) {
                    final paise = MoneyMath.parseMoneyToPaise(priceCtrl.text);
                    await db.menuDao.createMenuItem(
                      messId: mess.id,
                      categoryId: selectedCategoryId,
                      itemName: nameCtrl.text,
                      defaultUnit: unit,
                      initialPriceInPaise: paise,
                      description: descCtrl.text,
                    );
                  } else {
                    await db.menuDao.updateMenuItem(
                      itemId: existing.item.id,
                      categoryId: selectedCategoryId,
                      itemName: nameCtrl.text,
                      defaultUnit: unit,
                      description: descCtrl.text,
                    );
                  }
                  if (ctx.mounted) Navigator.of(ctx).pop(true);
                },
                child: const Text('Save'),
              ),
            ],
          );
        },
      ),
    ),
  );
  return saved ?? false;
}

Future<bool> showUpdatePriceDialog(
  BuildContext context, {
  required Mess mess,
  required String title,
  required int? currentPricePaise,
  required Future<void> Function(int newPaise, int effectiveFromUtc, String? reason)
      onSave,
}) async {
  final formKey = GlobalKey<FormState>();
  final priceCtrl = TextEditingController(
    text: currentPricePaise != null ? MoneyMath.formatEditablePaise(currentPricePaise) : '',
  );
  final reasonCtrl = TextEditingController();
  var effectiveDate = DateTime.now();
  String? errorText;

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => ManagedDialogScope(
      onDispose: () {
        priceCtrl.dispose();
        reasonCtrl.dispose();
      },
      child: StatefulBuilder(
        builder: (ctx, setState) {
          final dateLabel = TimezoneHelper.formatDate(
            effectiveDate.toUtc().millisecondsSinceEpoch,
            mess.timezone,
          );
          return AlertDialog(
            title: Text('Update Price: $title'),
            content: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Historical consumption transactions keep their original price snapshot.',
                    ),
                    const SizedBox(height: 12),
                    if (errorText != null) ...[
                      Text(
                        errorText!,
                        style: TextStyle(color: Theme.of(ctx).colorScheme.error),
                      ),
                      const SizedBox(height: 8),
                    ],
                    TextFormField(
                      controller: priceCtrl,
                      decoration: InputDecoration(
                        labelText: 'New Price (${mess.currencyCode}) *',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      validator: (v) {
                        try {
                          MoneyMath.parseMoneyToPaise(v ?? '');
                          return null;
                        } catch (e) {
                          return e.toString();
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Effective From'),
                      subtitle: Text(dateLabel),
                      trailing: TextButton(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: effectiveDate,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2035),
                          );
                          if (picked != null) {
                            setState(() {
                              effectiveDate = DateTime(
                                picked.year,
                                picked.month,
                                picked.day,
                              );
                            });
                          }
                        },
                        child: const Text('Change'),
                      ),
                    ),
                    TextFormField(
                      controller: reasonCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Reason (optional)',
                        hintText: 'e.g. Monthly mess revision',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;
                  try {
                    final newPaise = MoneyMath.parseMoneyToPaise(priceCtrl.text);
                    final now = DateTime.now();
                    final isToday = effectiveDate.year == now.year &&
                        effectiveDate.month == now.month &&
                        effectiveDate.day == now.day;
                    final effectiveUtc = isToday
                        ? now.toUtc().millisecondsSinceEpoch
                        : effectiveDate.toUtc().millisecondsSinceEpoch;
                    await onSave(
                      newPaise,
                      effectiveUtc,
                      reasonCtrl.text.trim().isEmpty ? null : reasonCtrl.text.trim(),
                    );
                    if (ctx.mounted) Navigator.of(ctx).pop(true);
                  } catch (e) {
                    setState(() => errorText = e.toString());
                  }
                },
                child: const Text('Save Price'),
              ),
            ],
          );
        },
      ),
    ),
  );
  return saved ?? false;
}

Future<bool> showMealPackageFormDialog(
  BuildContext context, {
  required Mess mess,
  required List<MenuItemWithPrice> items,
  MealPackageWithDetails? existing,
}) async {
  if (items.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add at least one menu item before creating a meal package.')),
    );
    return false;
  }
  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController(text: existing?.package.packageName ?? '');
  final descCtrl = TextEditingController(text: existing?.package.description ?? '');
  final priceCtrl = TextEditingController(
    text: existing?.currentPrice != null
        ? MoneyMath.formatEditablePaise(existing!.currentPrice!.priceInPaise)
        : '',
  );
  final selectedQtyByItemId = <String, int>{
    if (existing != null)
      for (final c in existing.components)
        c.menuItem.id: c.component.defaultQuantityMilli,
  };
  String? errorText;

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => ManagedDialogScope(
      onDispose: () {
        nameCtrl.dispose();
        descCtrl.dispose();
        priceCtrl.dispose();
      },
      child: StatefulBuilder(
        builder: (ctx, setState) {
          return AlertDialog(
            title: Text(existing == null ? 'Create Meal Package' : 'Edit Meal Package'),
            content: SizedBox(
              width: 420,
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (errorText != null) ...[
                        Text(
                          errorText!,
                          style: TextStyle(color: Theme.of(ctx).colorScheme.error),
                        ),
                        const SizedBox(height: 8),
                      ],
                      TextFormField(
                        controller: nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Package Name *',
                          hintText: 'e.g. Standard Breakfast',
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      if (existing == null) ...[
                        TextFormField(
                          controller: priceCtrl,
                          decoration: InputDecoration(
                            labelText: 'Package Price (${mess.currencyCode}) *',
                            hintText: 'e.g. 40',
                          ),
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          validator: (v) {
                            try {
                              MoneyMath.parseMoneyToPaise(v ?? '');
                              return null;
                            } catch (e) {
                              return e.toString();
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                      ],
                      TextFormField(
                        controller: descCtrl,
                        decoration: const InputDecoration(labelText: 'Description (optional)'),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Included Items (not billed separately)',
                        style: Theme.of(ctx).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 6),
                      for (final entry in items)
                        CheckboxListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          value: selectedQtyByItemId.containsKey(entry.item.id),
                          title: Text(entry.item.itemName),
                          subtitle: Text(
                            selectedQtyByItemId.containsKey(entry.item.id)
                                ? '${MoneyMath.formatQuantityMilli(selectedQtyByItemId[entry.item.id]!)} ${entry.item.defaultUnit}'
                                : entry.category.name,
                          ),
                          secondary: selectedQtyByItemId.containsKey(entry.item.id)
                              ? Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove_circle_outline, size: 20),
                                      onPressed: () {
                                        setState(() {
                                          final cur = selectedQtyByItemId[entry.item.id]!;
                                          if (cur <= 1000) {
                                            selectedQtyByItemId.remove(entry.item.id);
                                          } else {
                                            selectedQtyByItemId[entry.item.id] = cur - 1000;
                                          }
                                        });
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.add_circle_outline, size: 20),
                                      onPressed: () {
                                        setState(() {
                                          selectedQtyByItemId[entry.item.id] =
                                              (selectedQtyByItemId[entry.item.id] ?? 0) + 1000;
                                        });
                                      },
                                    ),
                                  ],
                                )
                              : null,
                          onChanged: (checked) {
                            setState(() {
                              if (checked == true) {
                                selectedQtyByItemId[entry.item.id] = 1000;
                              } else {
                                selectedQtyByItemId.remove(entry.item.id);
                              }
                            });
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;
                  if (selectedQtyByItemId.isEmpty) {
                    setState(() => errorText = 'Select at least one included item.');
                    return;
                  }
                  final db = context.read<AppDatabase>();
                  final itemMap = {for (final e in items) e.item.id: e.item};
                  final comps = selectedQtyByItemId.entries
                      .map(
                        (e) => PackageComponentInput(
                          menuItemId: e.key,
                          defaultQuantityMilli: e.value,
                          unitSnapshot: itemMap[e.key]?.defaultUnit ?? 'piece',
                        ),
                      )
                      .toList();
                  try {
                    if (existing == null) {
                      await db.mealPackageDao.createPackage(
                        messId: mess.id,
                        packageName: nameCtrl.text,
                        priceInPaise: MoneyMath.parseMoneyToPaise(priceCtrl.text),
                        components: comps,
                        description: descCtrl.text,
                      );
                    } else {
                      await db.mealPackageDao.updatePackageDetails(
                        packageId: existing.package.id,
                        packageName: nameCtrl.text,
                        components: comps,
                        description: descCtrl.text,
                      );
                    }
                    if (ctx.mounted) Navigator.of(ctx).pop(true);
                  } catch (e) {
                    setState(() => errorText = e.toString());
                  }
                },
                child: const Text('Save Package'),
              ),
            ],
          );
        },
      ),
    ),
  );
  return saved ?? false;
}
