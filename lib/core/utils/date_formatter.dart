import 'package:intl/intl.dart';

class DateFormatter {
  static final DateFormat _displayFormat = DateFormat('dd MMM yyyy');
  static final DateFormat _shortFormat = DateFormat('dd/MM/yy');
  static final DateFormat _timeFormat = DateFormat('HH:mm');
  
  static String formatDisplay(DateTime date) {
    return _displayFormat.format(date);
  }
  
  static String formatShort(DateTime date) {
    return _shortFormat.format(date);
  }
  
  static String formatRelative(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return weeks == 1 ? '1 week ago' : '$weeks weeks ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return months == 1 ? '1 month ago' : '$months months ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return years == 1 ? '1 year ago' : '$years years ago';
    }
  }
  
  static String formatWithTime(DateTime date) {
    return '${_displayFormat.format(date)} at ${_timeFormat.format(date)}';
  }
  
  static String formatLong(DateTime date) {
    final longFormat = DateFormat('EEEE, dd MMMM yyyy');
    return longFormat.format(date);
  }
}
