import 'package:mess_ledger/core/errors/app_exception.dart';

/// Deterministic integer arithmetic for money (minor units, e.g. paise)
/// and quantities (fixed-point milli-units where 1000 == 1.000 unit).
///
/// Never uses IEEE-754 floating point arithmetic for monetary values.
abstract final class MoneyMath {
  static const int milliPerUnit = 1000;
  static const int minorUnitsPerMajor = 100;
  static const int maxSafePaise = 100000000000; // ₹100 crore upper sanity bound
  static const int maxSafeQuantityMilli = 100000000; // 100,000 units

  /// Calculates total minor units using deterministic half-up integer rounding:
  /// round((unitPricePaise * quantityMilli) / 1000).
  static int calculateTotalPaise({
    required int unitPricePaise,
    required int quantityMilli,
  }) {
    if (unitPricePaise < 0) {
      throw const ValidationException('Unit price cannot be negative.');
    }
    if (quantityMilli <= 0) {
      throw const ValidationException('Quantity must be greater than zero.');
    }
    final BigInt product = BigInt.from(unitPricePaise) * BigInt.from(quantityMilli);
    final BigInt rounded = (product + BigInt.from(500)) ~/ BigInt.from(milliPerUnit);
    if (rounded > BigInt.from(maxSafePaise)) {
      throw const ValidationException('Calculated total exceeds maximum supported amount.');
    }
    return rounded.toInt();
  }

  /// Parses a decimal string like "25", "25.5", "25.50" into integer minor units
  /// (e.g. 2500, 2550, 2550) without floating-point arithmetic.
  static int parseMoneyToPaise(String rawInput) {
    final trimmed = rawInput.trim().replaceAll(',', '');
    if (trimmed.isEmpty) {
      throw const ValidationException('Amount is required.');
    }
    if (trimmed.startsWith('-')) {
      throw const ValidationException('Amount cannot be negative.');
    }
    final match = RegExp(r'^\d+(?:\.(\d{1,2}))?$').firstMatch(trimmed);
    if (match == null) {
      throw const ValidationException('Enter a valid amount with up to 2 decimal places.');
    }
    final parts = trimmed.split('.');
    final major = int.parse(parts[0]);
    final minorStr = parts.length > 1 ? parts[1].padRight(2, '0') : '00';
    final minor = int.parse(minorStr);
    final paise = major * minorUnitsPerMajor + minor;
    if (paise > maxSafePaise) {
      throw const ValidationException('Amount exceeds maximum supported limit.');
    }
    return paise;
  }

  /// Parses a quantity string like "2", "0.5", "1.250" into milli-units
  /// (e.g. 2000, 500, 1250) without floating-point arithmetic.
  static int parseQuantityToMilli(String rawInput) {
    final trimmed = rawInput.trim().replaceAll(',', '');
    if (trimmed.isEmpty) {
      throw const ValidationException('Quantity is required.');
    }
    if (trimmed.startsWith('-')) {
      throw const ValidationException('Quantity must be greater than zero.');
    }
    final match = RegExp(r'^\d+(?:\.(\d{1,3}))?$').firstMatch(trimmed);
    if (match == null) {
      throw const ValidationException('Enter a valid quantity with up to 3 decimal places.');
    }
    final parts = trimmed.split('.');
    final whole = int.parse(parts[0]);
    final fracStr = parts.length > 1 ? parts[1].padRight(3, '0') : '000';
    final milli = whole * milliPerUnit + int.parse(fracStr);
    if (milli <= 0) {
      throw const ValidationException('Quantity must be greater than zero.');
    }
    if (milli > maxSafeQuantityMilli) {
      throw const ValidationException('Quantity exceeds maximum supported limit.');
    }
    return milli;
  }

  /// Formats milli-units cleanly without trailing decimal zeroes (1000 -> "1", 500 -> "0.5").
  static String formatQuantityMilli(int quantityMilli) {
    final whole = quantityMilli ~/ milliPerUnit;
    final rem = (quantityMilli % milliPerUnit).abs();
    if (rem == 0) {
      return '$whole';
    }
    final frac = rem.toString().padLeft(3, '0').replaceFirst(RegExp(r'0+$'), '');
    return '$whole.$frac';
  }

  /// Formats integer minor units as editable decimal string ("2000" -> "20", "2050" -> "20.50").
  static String formatEditablePaise(int paise) {
    final abs = paise.abs();
    final major = abs ~/ minorUnitsPerMajor;
    final minor = abs % minorUnitsPerMajor;
    final sign = paise < 0 ? '-' : '';
    if (minor == 0) {
      return '$sign$major';
    }
    return '$sign$major.${minor.toString().padLeft(2, '0')}';
  }

  /// Computes integer percentage rounded half-up (e.g. 80 for 80%).
  static int percentOf({required int numerator, required int denominator}) {
    if (denominator <= 0) return 0;
    final BigInt scaled = BigInt.from(numerator) * BigInt.from(100);
    final BigInt half = BigInt.from(denominator) ~/ BigInt.from(2);
    return ((scaled + half) ~/ BigInt.from(denominator)).toInt();
  }
}
