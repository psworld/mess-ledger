import 'package:intl/intl.dart';
import 'package:timezone/data/latest_10y.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Handles local timezone conversions using the offline IANA timezone database.
abstract final class TimezoneHelper {
  static const String defaultTimezone = 'Asia/Kolkata';
  static bool _initialized = false;

  static void ensureInitialized() {
    if (_initialized) return;
    tzdata.initializeTimeZones();
    _initialized = true;
  }

  static tz.Location locationFor(String timezoneName) {
    ensureInitialized();
    try {
      return tz.getLocation(timezoneName);
    } catch (_) {
      return tz.getLocation(defaultTimezone);
    }
  }

  static List<String> commonTimezones() {
    ensureInitialized();
    const preferred = [
      'Asia/Kolkata',
      'Asia/Kathmandu',
      'Asia/Dhaka',
      'Asia/Colombo',
      'Asia/Dubai',
      'Asia/Singapore',
      'Europe/London',
      'America/New_York',
      'UTC',
    ];
    final available = tz.timeZoneDatabase.locations.keys.toSet();
    final result = preferred.where(available.contains).toList();
    return result.isEmpty ? [defaultTimezone] : result;
  }

  static bool isValidTimezone(String timezoneName) {
    ensureInitialized();
    return tz.timeZoneDatabase.locations.containsKey(timezoneName);
  }

  static tz.TZDateTime fromUtcEpochMs(int utcEpochMs, String timezoneName) {
    final loc = locationFor(timezoneName);
    return tz.TZDateTime.fromMillisecondsSinceEpoch(loc, utcEpochMs);
  }

  static int toUtcEpochMs(tz.TZDateTime localTime) =>
      localTime.toUtc().millisecondsSinceEpoch;

  static int startOfDayUtcMs(int utcEpochMs, String timezoneName) {
    final local = fromUtcEpochMs(utcEpochMs, timezoneName);
    final start = tz.TZDateTime(local.location, local.year, local.month, local.day);
    return start.toUtc().millisecondsSinceEpoch;
  }

  static int endOfDayUtcMs(int utcEpochMs, String timezoneName) {
    final local = fromUtcEpochMs(utcEpochMs, timezoneName);
    final nextDay = tz.TZDateTime(local.location, local.year, local.month, local.day + 1);
    return nextDay.toUtc().millisecondsSinceEpoch - 1;
  }

  static int startOfMonthUtcMs(int year, int month, String timezoneName) {
    final loc = locationFor(timezoneName);
    return tz.TZDateTime(loc, year, month, 1).toUtc().millisecondsSinceEpoch;
  }

  static int endOfMonthUtcMs(int year, int month, String timezoneName) {
    final loc = locationFor(timezoneName);
    final nextMonth = month == 12
        ? tz.TZDateTime(loc, year + 1, 1, 1)
        : tz.TZDateTime(loc, year, month + 1, 1);
    return nextMonth.toUtc().millisecondsSinceEpoch - 1;
  }

  static String formatDate(
    int utcEpochMs,
    String timezoneName, {
    String pattern = 'dd MMM yyyy',
  }) {
    final local = fromUtcEpochMs(utcEpochMs, timezoneName);
    return DateFormat(pattern).format(local);
  }

  static String formatTime(
    int utcEpochMs,
    String timezoneName, {
    bool use24Hour = false,
  }) {
    final local = fromUtcEpochMs(utcEpochMs, timezoneName);
    return DateFormat(use24Hour ? 'HH:mm' : 'hh:mm a').format(local);
  }

  static String formatDateTime(
    int utcEpochMs,
    String timezoneName, {
    String datePattern = 'dd MMM yyyy',
    bool use24Hour = false,
  }) {
    final local = fromUtcEpochMs(utcEpochMs, timezoneName);
    final timePattern = use24Hour ? 'HH:mm' : 'hh:mm a';
    return DateFormat('$datePattern, $timePattern').format(local);
  }

  static String dayKey(int utcEpochMs, String timezoneName) {
    final local = fromUtcEpochMs(utcEpochMs, timezoneName);
    return '${local.year.toString().padLeft(4, '0')}-'
        '${local.month.toString().padLeft(2, '0')}-'
        '${local.day.toString().padLeft(2, '0')}';
  }
}
