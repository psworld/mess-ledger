import 'package:flutter/foundation.dart';
import 'package:mess_ledger/core/database/daos/meal_package_dao.dart';
import 'package:mess_ledger/core/database/daos/menu_dao.dart';

class CartItemSelection {
  CartItemSelection({
    required this.itemWithPrice,
    required this.quantityMilli,
    this.manualPricePaise,
  });

  final MenuItemWithPrice itemWithPrice;
  int quantityMilli;
  int? manualPricePaise;

  int get effectiveUnitPricePaise =>
      manualPricePaise ?? itemWithPrice.currentPrice?.priceInPaise ?? 0;
}

class CartPackageSelection {
  CartPackageSelection({
    required this.packageWithDetails,
    required this.quantityMilli,
    this.manualPricePaise,
  });

  final MealPackageWithDetails packageWithDetails;
  int quantityMilli;
  int? manualPricePaise;

  int get effectiveUnitPricePaise =>
      manualPricePaise ?? packageWithDetails.currentPrice?.priceInPaise ?? 0;
}

/// Holds pending consumption items/packages for a specific mess until confirmed & saved.
class ConsumptionCartController extends ChangeNotifier {
  String? _messId;
  final Map<String, CartItemSelection> _items = {};
  final Map<String, CartPackageSelection> _packages = {};

  String? get messId => _messId;
  List<CartItemSelection> get items => _items.values.toList();
  List<CartPackageSelection> get packages => _packages.values.toList();
  bool get isEmpty => _items.isEmpty && _packages.isEmpty;

  /// Updates the active mess ID without calling [notifyListeners], safe to invoke
  /// during `build` or `didChangeDependencies`.
  void syncMessSilent(String messId) {
    if (_messId != messId) {
      _messId = messId;
      _items.clear();
      _packages.clear();
    }
  }

  void ensureMess(String messId) {
    if (_messId != messId) {
      _messId = messId;
      _items.clear();
      _packages.clear();
      notifyListeners();
    }
  }

  void addItem(MenuItemWithPrice entry, {int deltaMilli = 1000}) {
    ensureMess(entry.item.messId);
    final existing = _items[entry.item.id];
    if (existing != null) {
      existing.quantityMilli += deltaMilli;
    } else {
      _items[entry.item.id] = CartItemSelection(
        itemWithPrice: entry,
        quantityMilli: deltaMilli,
      );
    }
    notifyListeners();
  }

  void setItemQuantity(String itemId, int quantityMilli) {
    if (quantityMilli <= 0) {
      _items.remove(itemId);
    } else {
      final existing = _items[itemId];
      if (existing != null) {
        existing.quantityMilli = quantityMilli;
      }
    }
    notifyListeners();
  }

  void setItemManualPrice(String itemId, int? pricePaise) {
    final existing = _items[itemId];
    if (existing != null) {
      existing.manualPricePaise = pricePaise;
      notifyListeners();
    }
  }

  void removeItem(String itemId) {
    _items.remove(itemId);
    notifyListeners();
  }

  void addPackage(MealPackageWithDetails pkg, {int deltaMilli = 1000}) {
    ensureMess(pkg.package.messId);
    final existing = _packages[pkg.package.id];
    if (existing != null) {
      existing.quantityMilli += deltaMilli;
    } else {
      _packages[pkg.package.id] = CartPackageSelection(
        packageWithDetails: pkg,
        quantityMilli: deltaMilli,
      );
    }
    notifyListeners();
  }

  void setPackageQuantity(String packageId, int quantityMilli) {
    if (quantityMilli <= 0) {
      _packages.remove(packageId);
    } else {
      final existing = _packages[packageId];
      if (existing != null) {
        existing.quantityMilli = quantityMilli;
      }
    }
    notifyListeners();
  }

  void removePackage(String packageId) {
    _packages.remove(packageId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    _packages.clear();
    notifyListeners();
  }

  int quantityForItem(String itemId) => _items[itemId]?.quantityMilli ?? 0;
  int quantityForPackage(String pkgId) => _packages[pkgId]?.quantityMilli ?? 0;
}
