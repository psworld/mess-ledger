import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/core/database/daos/consumption_dao.dart';
import 'package:mess_ledger/core/formatters/currency_formatter.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum MenuLayoutMode { comfortable, compact }

class PreferencesService extends ChangeNotifier {
  PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  static const _kThemeMode = 'theme_mode';
  static const _kDefaultMessId = 'default_mess_id';
  static const _kActiveMessId = 'active_mess_id';
  static const _kDefaultCurrency = 'default_currency';
  static const _kDefaultTimezone = 'default_timezone';
  static const _kDateFormat = 'date_format';
  static const _kUse24Hour = 'use_24_hour';
  static const _kMenuLayout = 'menu_layout';
  static const _kHistorySort = 'history_sort';
  static const _kDefaultMealSessionId = 'default_meal_session_id';
  static const _kAppLockEnabled = 'app_lock_enabled';
  static const _kCreatorLabel = 'creator_label';
  static const _kBudgetNotifications = 'budget_notifications';

  ThemeMode get themeMode {
    final val = _prefs.getString(_kThemeMode);
    return switch (val) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  String? get defaultMessId => _prefs.getString(_kDefaultMessId);
  String? get activeMessId => _prefs.getString(_kActiveMessId);
  String get defaultCurrency =>
      _prefs.getString(_kDefaultCurrency) ?? CurrencyFormatter.defaultCurrencyCode;
  String get defaultTimezone =>
      _prefs.getString(_kDefaultTimezone) ?? TimezoneHelper.defaultTimezone;
  String get dateFormat => _prefs.getString(_kDateFormat) ?? 'dd MMM yyyy';
  bool get use24Hour => _prefs.getBool(_kUse24Hour) ?? false;
  MenuLayoutMode get menuLayout =>
      _prefs.getString(_kMenuLayout) == 'compact'
          ? MenuLayoutMode.compact
          : MenuLayoutMode.comfortable;

  HistorySortOrder get defaultHistorySort {
    final raw = _prefs.getString(_kHistorySort);
    return HistorySortOrder.values.firstWhere(
      (e) => e.name == raw,
      orElse: () => HistorySortOrder.newestFirst,
    );
  }

  String? get defaultMealSessionId => _prefs.getString(_kDefaultMealSessionId);
  bool get appLockEnabled => _prefs.getBool(_kAppLockEnabled) ?? false;
  String get creatorLabel => _prefs.getString(_kCreatorLabel) ?? '';
  bool get budgetNotificationsEnabled => _prefs.getBool(_kBudgetNotifications) ?? true;

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(_kThemeMode, mode.name);
    notifyListeners();
  }

  Future<void> setDefaultMessId(String? messId) async {
    if (messId == null) {
      await _prefs.remove(_kDefaultMessId);
    } else {
      await _prefs.setString(_kDefaultMessId, messId);
    }
    notifyListeners();
  }

  Future<void> setActiveMessId(String? messId) async {
    if (messId == null) {
      await _prefs.remove(_kActiveMessId);
    } else {
      await _prefs.setString(_kActiveMessId, messId);
    }
    notifyListeners();
  }

  Future<void> setDefaultCurrency(String code) async {
    await _prefs.setString(_kDefaultCurrency, code.toUpperCase());
    notifyListeners();
  }

  Future<void> setDefaultTimezone(String tz) async {
    await _prefs.setString(_kDefaultTimezone, tz);
    notifyListeners();
  }

  Future<void> setDateFormat(String pattern) async {
    await _prefs.setString(_kDateFormat, pattern);
    notifyListeners();
  }

  Future<void> setUse24Hour(bool value) async {
    await _prefs.setBool(_kUse24Hour, value);
    notifyListeners();
  }

  Future<void> setMenuLayout(MenuLayoutMode mode) async {
    await _prefs.setString(_kMenuLayout, mode.name);
    notifyListeners();
  }

  Future<void> setDefaultHistorySort(HistorySortOrder order) async {
    await _prefs.setString(_kHistorySort, order.name);
    notifyListeners();
  }

  Future<void> setDefaultMealSessionId(String? id) async {
    if (id == null) {
      await _prefs.remove(_kDefaultMealSessionId);
    } else {
      await _prefs.setString(_kDefaultMealSessionId, id);
    }
    notifyListeners();
  }

  Future<void> setAppLockEnabled(bool enabled) async {
    await _prefs.setBool(_kAppLockEnabled, enabled);
    notifyListeners();
  }

  Future<void> setCreatorLabel(String label) async {
    await _prefs.setString(_kCreatorLabel, label.trim());
    notifyListeners();
  }

  Future<void> setBudgetNotificationsEnabled(bool enabled) async {
    await _prefs.setBool(_kBudgetNotifications, enabled);
    notifyListeners();
  }

  Map<String, Object?> exportToMap() => {
        _kThemeMode: themeMode.name,
        _kDefaultMessId: defaultMessId,
        _kDefaultCurrency: defaultCurrency,
        _kDefaultTimezone: defaultTimezone,
        _kDateFormat: dateFormat,
        _kUse24Hour: use24Hour,
        _kMenuLayout: menuLayout.name,
        _kHistorySort: defaultHistorySort.name,
        _kDefaultMealSessionId: defaultMealSessionId,
        _kCreatorLabel: creatorLabel,
        _kBudgetNotifications: budgetNotificationsEnabled,
      };

  Future<void> restoreFromMap(Map<String, Object?> map) async {
    if (map[_kThemeMode] is String) {
      await _prefs.setString(_kThemeMode, map[_kThemeMode]! as String);
    }
    if (map[_kDefaultMessId] is String) {
      await _prefs.setString(_kDefaultMessId, map[_kDefaultMessId]! as String);
    } else {
      await _prefs.remove(_kDefaultMessId);
    }
    if (map[_kDefaultCurrency] is String) {
      await _prefs.setString(_kDefaultCurrency, map[_kDefaultCurrency]! as String);
    }
    if (map[_kDefaultTimezone] is String) {
      await _prefs.setString(_kDefaultTimezone, map[_kDefaultTimezone]! as String);
    }
    if (map[_kDateFormat] is String) {
      await _prefs.setString(_kDateFormat, map[_kDateFormat]! as String);
    }
    if (map[_kUse24Hour] is bool) {
      await _prefs.setBool(_kUse24Hour, map[_kUse24Hour]! as bool);
    }
    if (map[_kMenuLayout] is String) {
      await _prefs.setString(_kMenuLayout, map[_kMenuLayout]! as String);
    }
    if (map[_kHistorySort] is String) {
      await _prefs.setString(_kHistorySort, map[_kHistorySort]! as String);
    }
    if (map[_kDefaultMealSessionId] is String) {
      await _prefs.setString(
        _kDefaultMealSessionId,
        map[_kDefaultMealSessionId]! as String,
      );
    }
    if (map[_kCreatorLabel] is String) {
      await _prefs.setString(_kCreatorLabel, map[_kCreatorLabel]! as String);
    }
    if (map[_kBudgetNotifications] is bool) {
      await _prefs.setBool(
        _kBudgetNotifications,
        map[_kBudgetNotifications]! as bool,
      );
    }
    notifyListeners();
  }
}
