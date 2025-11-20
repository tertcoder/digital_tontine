import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum BadgeType {
  success,
  warning,
  error,
  info,
  pending,
}

class StatusBadge extends StatelessWidget {
  final String text;
  final BadgeType type;
  final bool isLarge;

  const StatusBadge({
    super.key,
    required this.text,
    required this.type,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    
    switch (type) {
      case BadgeType.success:
        backgroundColor = AppColors.success.withValues(alpha: 0.1);
        textColor = AppColors.success;
        break;
      case BadgeType.warning:
        backgroundColor = AppColors.warning.withValues(alpha: 0.1);
        textColor = AppColors.warning;
        break;
      case BadgeType.error:
        backgroundColor = AppColors.error.withValues(alpha: 0.1);
        textColor = AppColors.error;
        break;
      case BadgeType.info:
        backgroundColor = AppColors.primary.withValues(alpha: 0.1);
        textColor = AppColors.primary;
        break;
      case BadgeType.pending:
        backgroundColor = AppColors.textSecondary.withValues(alpha: 0.1);
        textColor = AppColors.textSecondary;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isLarge ? 12 : 8,
        vertical: isLarge ? 6 : 4,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: isLarge ? 12 : 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
