import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

/// Utility class for formatting various data types
class Formatters {
  // Currency formatter for Burundian Franc
  static final NumberFormat _currencyFormatter = NumberFormat.currency(
    locale: 'fr_BI', // Burundi locale
    symbol: '${AppConstants.currencySymbol} ',
    decimalDigits: 0,
  );
  
  static final NumberFormat _compactCurrencyFormatter = NumberFormat.compact(
    locale: 'fr_BI',
  );
  
  // Date formatters
  static final DateFormat _dateFormatter = DateFormat('dd MMM yyyy');
  static final DateFormat _shortDateFormatter = DateFormat('dd/MM/yyyy');
  static final DateFormat _timeFormatter = DateFormat('HH:mm');
  static final DateFormat _dateTimeFormatter = DateFormat('dd MMM yyyy, HH:mm');
  
  /// Format currency amount
  static String formatCurrency(double amount) {
    return _currencyFormatter.format(amount);
  }
  
  /// Format currency in compact form (e.g., 2.5M BIF)
  static String formatCurrencyCompact(double amount) {
    if (amount >= 1000000) {
      return '${_compactCurrencyFormatter.format(amount)} ${AppConstants.currencySymbol}';
    }
    return formatCurrency(amount);
  }
  
  /// Format percentage
  static String formatPercentage(double percentage, {int decimalPlaces = 1}) {
    return '${percentage.toStringAsFixed(decimalPlaces)}%';
  }
  
  /// Format date
  static String formatDate(DateTime date) {
    return _dateFormatter.format(date);
  }
  
  /// Format date in short form
  static String formatDateShort(DateTime date) {
    return _shortDateFormatter.format(date);
  }
  
  /// Format time
  static String formatTime(DateTime dateTime) {
    return _timeFormatter.format(dateTime);
  }
  
  /// Format date and time
  static String formatDateTime(DateTime dateTime) {
    return _dateTimeFormatter.format(dateTime);
  }
  
  /// Format relative date (e.g., "2 days ago", "Today", "Tomorrow")
  static String formatRelativeDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(date.year, date.month, date.day);
    
    final difference = today.difference(dateOnly).inDays;
    
    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference == -1) {
      return 'Tomorrow';
    } else if (difference > 0) {
      if (difference < 7) {
        return '$difference days ago';
      } else if (difference < 30) {
        final weeks = (difference / 7).floor();
        return weeks == 1 ? '1 week ago' : '$weeks weeks ago';
      } else {
        return formatDate(date);
      }
    } else {
      if (difference.abs() < 7) {
        return 'In ${difference.abs()} days';
      } else {
        return formatDate(date);
      }
    }
  }
  
  /// Format phone number
  static String formatPhoneNumber(String phoneNumber) {
    // Remove all non-digit characters
    final digits = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    
    // Format for Burundian phone numbers (+257 XX XXX XXX)
    if (digits.length >= 8) {
      if (digits.startsWith('257')) {
        return '+257 ${digits.substring(3, 5)} ${digits.substring(5, 8)} ${digits.substring(8)}';
      } else {
        return '+257 ${digits.substring(0, 2)} ${digits.substring(2, 5)} ${digits.substring(5)}';
      }
    }
    
    return phoneNumber;
  }
  
  /// Capitalize first letter of each word
  static String capitalizeWords(String text) {
    return text.split(' ').map((word) => 
        word.isEmpty ? word : word[0].toUpperCase() + word.substring(1).toLowerCase()
    ).join(' ');
  }
  
  /// Format file size
  static String formatFileSize(int bytes) {
    const units = ['B', 'KB', 'MB', 'GB'];
    double size = bytes.toDouble();
    int unitIndex = 0;
    
    while (size >= 1024 && unitIndex < units.length - 1) {
      size /= 1024;
      unitIndex++;
    }
    
    return '${size.toStringAsFixed(unitIndex == 0 ? 0 : 1)} ${units[unitIndex]}';
  }
}
