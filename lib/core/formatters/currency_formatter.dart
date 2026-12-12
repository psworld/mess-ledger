import 'package:intl/intl.dart';

class CurrencyInfo {
  const CurrencyInfo({
    required this.code,
    required this.symbol,
    required this.name,
    required this.locale,
  });

  final String code;
  final String symbol;
  final String name;
  final String locale;
}

abstract final class CurrencyFormatter {
  static const String defaultCurrencyCode = 'INR';

  static const Map<String, CurrencyInfo> supportedCurrencies = {
    'INR': CurrencyInfo(code: 'INR', symbol: '₹', name: 'Indian Rupee', locale: 'en_IN'),
    'USD': CurrencyInfo(code: 'USD', symbol: '\$', name: 'US Dollar', locale: 'en_US'),
    'EUR': CurrencyInfo(code: 'EUR', symbol: '€', name: 'Euro', locale: 'en_IE'),
    'GBP': CurrencyInfo(code: 'GBP', symbol: '£', name: 'British Pound', locale: 'en_GB'),
    'NPR': CurrencyInfo(code: 'NPR', symbol: 'रू', name: 'Nepalese Rupee', locale: 'en_IN'),
    'BDT': CurrencyInfo(code: 'BDT', symbol: '৳', name: 'Bangladeshi Taka', locale: 'en_IN'),
    'LKR': CurrencyInfo(code: 'LKR', symbol: 'Rs', name: 'Sri Lankan Rupee', locale: 'en_IN'),
    'SGD': CurrencyInfo(code: 'SGD', symbol: 'S\$', name: 'Singapore Dollar', locale: 'en_SG'),
    'AED': CurrencyInfo(code: 'AED', symbol: 'AED ', name: 'UAE Dirham', locale: 'en_AE'),
  };

  static CurrencyInfo infoFor(String code) {
    return supportedCurrencies[code.toUpperCase()] ??
        CurrencyInfo(
          code: code.toUpperCase(),
          symbol: '${code.toUpperCase()} ',
          name: code.toUpperCase(),
          locale: 'en_US',
        );
  }

  /// Formats integer minor units (paise/cents) without converting to float for math.
  /// Displays decimals only when minor units != 0 unless [alwaysShowDecimals] is true.
  static String formatPaise(
    int minorUnits, {
    String currencyCode = defaultCurrencyCode,
    bool alwaysShowDecimals = false,
    bool signed = false,
  }) {
    final info = infoFor(currencyCode);
    final isNegative = minorUnits < 0;
    final abs = minorUnits.abs();
    final major = abs ~/ 100;
    final minor = abs % 100;

    final intFormatter = NumberFormat.decimalPattern(info.locale);
    final majorFormatted = intFormatter.format(major);
    final showDecimals = alwaysShowDecimals || minor != 0;
    final decimalPart = showDecimals ? '.${minor.toString().padLeft(2, '0')}' : '';
    final sign = isNegative ? '-' : (signed && minorUnits > 0 ? '+' : '');
    return '$sign${info.symbol}$majorFormatted$decimalPart';
  }
}
