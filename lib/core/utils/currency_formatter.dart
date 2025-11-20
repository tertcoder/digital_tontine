import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _formatter = NumberFormat('#,###');
  static final NumberFormat _compactFormatter = NumberFormat.compact();
  
  static String format(double amount) {
    return _formatter.format(amount.toInt());
  }
  
  static String formatCompact(double amount) {
    if (amount >= 1000000) {
      return _compactFormatter.format(amount);
    }
    return _formatter.format(amount.toInt());
  }
  
  static String formatWithoutCurrency(double amount) {
    return _formatter.format(amount.toInt());
  }
  
  static double parseAmount(String text) {
    final cleanText = text.replaceAll(',', '').replaceAll('BIF', '').trim();
    return double.tryParse(cleanText) ?? 0.0;
  }
}
