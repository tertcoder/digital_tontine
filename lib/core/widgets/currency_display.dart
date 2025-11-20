import 'package:flutter/material.dart';
import '../utils/currency_formatter.dart';
import '../theme/app_colors.dart';

class CurrencyDisplay extends StatelessWidget {
  final double amount;
  final TextStyle? style;
  final bool showCurrency;
  final bool compact;
  final Color? color;

  const CurrencyDisplay({
    super.key,
    required this.amount,
    this.style,
    this.showCurrency = true,
    this.compact = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final formattedAmount = compact 
        ? CurrencyFormatter.formatCompact(amount)
        : CurrencyFormatter.format(amount);
    
    return Text(
      showCurrency ? '$formattedAmount BIF' : formattedAmount,
      style: (style ?? theme.textTheme.bodyLarge)?.copyWith(
        color: color ?? AppColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontFeatures: [const FontFeature.tabularFigures()],
      ),
    );
  }
}
