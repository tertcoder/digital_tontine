import 'package:intl/intl.dart';

extension StringExtensions on String {
  bool get isValidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }

  bool get isValidPhone {
    return RegExp(r'^\+?[1-9]\d{1,14}$').hasMatch(this);
  }

  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String get initials {
    if (isEmpty) return '';
    List<String> names = trim().split(' ');
    if (names.length == 1) {
      return names[0].substring(0, 1).toUpperCase();
    }
    return names
        .take(2)
        .map((name) => name.isNotEmpty ? name[0].toUpperCase() : '')
        .join();
  }
}

extension DoubleExtensions on double {
  String get formatCurrency {
    final formatter = NumberFormat.currency(
      locale: 'en_US',
      symbol: '',
      decimalDigits: 0,
    );
    return '${formatter.format(this)} BIF';
  }

  String get formatCompactCurrency {
    if (this >= 1000000) {
      return '${(this / 1000000).toStringAsFixed(1)}M BIF';
    } else if (this >= 1000) {
      return '${(this / 1000).toStringAsFixed(1)}K BIF';
    }
    return '${toStringAsFixed(0)} BIF';
  }
}

extension DateTimeExtensions on DateTime {
  String get formatDate {
    return DateFormat('dd MMM yyyy').format(this);
  }

  String get formatDateTime {
    return DateFormat('dd MMM yyyy HH:mm').format(this);
  }

  String get formatShortDate {
    return DateFormat('dd/MM/yyyy').format(this);
  }

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} year${(difference.inDays / 365).floor() == 1 ? '' : 's'} ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} month${(difference.inDays / 30).floor() == 1 ? '' : 's'} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }

  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }
}

extension ListExtensions<T> on List<T> {
  List<T> get unique {
    return toSet().toList();
  }

  T? get firstOrNull {
    return isEmpty ? null : first;
  }

  T? get lastOrNull {
    return isEmpty ? null : last;
  }
}
