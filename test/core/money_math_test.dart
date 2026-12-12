import 'package:flutter_test/flutter_test.dart';
import 'package:mess_ledger/core/errors/app_exception.dart';
import 'package:mess_ledger/core/formatters/currency_formatter.dart';
import 'package:mess_ledger/core/utilities/money_math.dart';

void main() {
  group('MoneyMath', () {
    test('calculates integer paise deterministically with half-up rounding', () {
      expect(
        MoneyMath.calculateTotalPaise(unitPricePaise: 2000, quantityMilli: 2000),
        4000,
      );
      expect(
        MoneyMath.calculateTotalPaise(unitPricePaise: 1500, quantityMilli: 500),
        750,
      );
      // 333 * 500 / 1000 = 166.5 -> rounds half-up to 167
      expect(
        MoneyMath.calculateTotalPaise(unitPricePaise: 333, quantityMilli: 500),
        167,
      );
      // 333 * 499 / 1000 = 166.167 -> rounds to 166
      expect(
        MoneyMath.calculateTotalPaise(unitPricePaise: 333, quantityMilli: 499),
        166,
      );
    });

    test('parses money strings without floating-point inaccuracy', () {
      expect(MoneyMath.parseMoneyToPaise('25'), 2500);
      expect(MoneyMath.parseMoneyToPaise('25.5'), 2550);
      expect(MoneyMath.parseMoneyToPaise('25.05'), 2505);
      expect(MoneyMath.parseMoneyToPaise('1,250.75'), 125075);
      expect(MoneyMath.parseMoneyToPaise('0'), 0);

      expect(() => MoneyMath.parseMoneyToPaise('-5'), throwsA(isA<ValidationException>()));
      expect(() => MoneyMath.parseMoneyToPaise('12.345'), throwsA(isA<ValidationException>()));
      expect(() => MoneyMath.parseMoneyToPaise('abc'), throwsA(isA<ValidationException>()));
    });

    test('parses and formats fractional quantities cleanly', () {
      expect(MoneyMath.parseQuantityToMilli('1'), 1000);
      expect(MoneyMath.parseQuantityToMilli('0.5'), 500);
      expect(MoneyMath.parseQuantityToMilli('1.250'), 1250);
      expect(MoneyMath.formatQuantityMilli(1000), '1');
      expect(MoneyMath.formatQuantityMilli(500), '0.5');
      expect(MoneyMath.formatQuantityMilli(1250), '1.25');
      expect(() => MoneyMath.parseQuantityToMilli('0'), throwsA(isA<ValidationException>()));
    });
  });

  group('CurrencyFormatter', () {
    test('formats INR and signed differences cleanly', () {
      expect(CurrencyFormatter.formatPaise(285000), '₹2,850');
      expect(CurrencyFormatter.formatPaise(285050), '₹2,850.50');
      expect(CurrencyFormatter.formatPaise(-35000), '-₹350');
      expect(CurrencyFormatter.formatPaise(35000, signed: true), '+₹350');
      expect(CurrencyFormatter.formatPaise(10000, currencyCode: 'USD'), '\$100');
    });
  });
}
