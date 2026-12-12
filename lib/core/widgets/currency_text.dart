import 'package:material_ui/material_ui.dart';
import 'package:mess_ledger/app/theme/app_theme.dart';
import 'package:mess_ledger/core/formatters/currency_formatter.dart';

class CurrencyText extends StatelessWidget {
  const CurrencyText(
    this.paise, {
    super.key,
    this.currencyCode = CurrencyFormatter.defaultCurrencyCode,
    this.style,
    this.alwaysShowDecimals = false,
    this.signed = false,
    this.maxLines = 1,
  });

  final int paise;
  final String currencyCode;
  final TextStyle? style;
  final bool alwaysShowDecimals;
  final bool signed;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final text = CurrencyFormatter.formatPaise(
      paise,
      currencyCode: currencyCode,
      alwaysShowDecimals: alwaysShowDecimals,
      signed: signed,
    );
    return Text(
      text,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: AppTheme.tabular(style),
    );
  }
}
