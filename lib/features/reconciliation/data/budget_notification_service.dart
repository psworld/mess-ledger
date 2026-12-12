import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:mess_ledger/core/database/app_database.dart';
import 'package:mess_ledger/core/database/enums.dart';
import 'package:mess_ledger/core/formatters/currency_formatter.dart';
import 'package:mess_ledger/core/utilities/timezone_helper.dart';
import 'package:mess_ledger/features/settings/data/preferences_service.dart';

/// Strictly local on-device notifications for monthly budget alerts.
abstract final class BudgetNotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    try {
      const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
      const initSettings = InitializationSettings(android: androidSettings);
      await _plugin.initialize(settings: initSettings);
      _initialized = true;
    } catch (_) {
      // Safe no-op in headless unit/widget test environments without platform channel.
    }
  }

  static Future<void> checkAndNotifyIfNeeded({
    required AppDatabase db,
    required PreferencesService prefs,
    required Mess mess,
  }) async {
    if (!prefs.budgetNotificationsEnabled) return;
    final nowUtc = DateTime.now().toUtc().millisecondsSinceEpoch;
    final local = TimezoneHelper.fromUtcEpochMs(nowUtc, mess.timezone);
    final start = TimezoneHelper.startOfMonthUtcMs(local.year, local.month, mess.timezone);
    final end = TimezoneHelper.endOfMonthUtcMs(local.year, local.month, mess.timezone);

    final budgets = await db.budgetDao.getActiveBudgets(messId: mess.id);
    for (final b in budgets) {
      final util = await db.budgetDao.evaluateBudget(
        budget: b,
        monthStartUtcMs: start,
        monthEndUtcMs: end,
      );
      if (!util.isWarningReached) continue;

      final scopeLabel = BudgetScopeType.fromDb(b.scopeType) == BudgetScopeType.combined
          ? 'Combined monthly budget'
          : '${mess.name} monthly budget';
      final spent = CurrencyFormatter.formatPaise(
        util.spentPaise,
        currencyCode: mess.currencyCode,
      );
      final limit = CurrencyFormatter.formatPaise(
        b.monthlyLimitPaise,
        currencyCode: mess.currencyCode,
      );
      final title = util.isExceeded
          ? 'Budget Exceeded ($scopeLabel)'
          : 'Budget Warning (${util.utilizationPercent}% used)';
      final body = 'Recorded expenditure $spent of $limit.';

      try {
        await initialize();
        await _plugin.show(
          id: b.id.hashCode & 0x7FFFFFFF,
          title: title,
          body: body,
          notificationDetails: const NotificationDetails(
            android: AndroidNotificationDetails(
              'mess_ledger_budgets',
              'Budget Alerts',
              channelDescription: 'Local alerts when monthly mess budget thresholds are reached',
              importance: Importance.defaultImportance,
              priority: Priority.defaultPriority,
            ),
          ),
        );
      } catch (_) {
        // Ignore when running under flutter_test without Android platform bindings.
      }
    }
  }
}
