import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/date_formatter.dart';
import 'currency_display.dart';
import 'status_badge.dart';

class TransactionTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final double amount;
  final DateTime date;
  final String? status;
  final IconData? leadingIcon;
  final Color? leadingIconColor;
  final VoidCallback? onTap;
  final bool isCredit;

  const TransactionTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.amount,
    required this.date,
    this.status,
    this.leadingIcon,
    this.leadingIconColor,
    this.onTap,
    this.isCredit = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        onTap: onTap,
        leading: leadingIcon != null
            ? Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (leadingIconColor ?? AppColors.primary).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  leadingIcon,
                  color: leadingIconColor ?? AppColors.primary,
                  size: 20,
                ),
              )
            : null,
        title: Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (subtitle != null) ...[
              Text(
                subtitle!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
            ],
            Row(
              children: [
                Text(
                  DateFormatter.formatRelative(date),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                if (status != null) ...[
                  const SizedBox(width: 8),
                  StatusBadge(
                    text: status!,
                    type: _getStatusType(status!),
                  ),
                ],
              ],
            ),
          ],
        ),
        trailing: CurrencyDisplay(
          amount: amount,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: isCredit ? AppColors.success : AppColors.error,
            fontWeight: FontWeight.bold,
          ),
          compact: true,
        ),
      ),
    );
  }

  BadgeType _getStatusType(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
      case 'approved':
        return BadgeType.success;
      case 'pending':
        return BadgeType.pending;
      case 'rejected':
      case 'failed':
        return BadgeType.error;
      case 'processing':
        return BadgeType.warning;
      default:
        return BadgeType.info;
    }
  }
}
