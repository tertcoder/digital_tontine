import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/currency_display.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/loan.dart';

class LoanCard extends StatelessWidget {
  final Loan loan;
  final VoidCallback? onTap;

  const LoanCard({
    super.key,
    required this.loan,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progressPercentage = loan.amount > 0 
        ? ((loan.amount - loan.amountRemaining) / loan.amount).clamp(0.0, 1.0)
        : 0.0;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _getStatusColor(loan.status).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getStatusIcon(loan.status),
                      color: _getStatusColor(loan.status),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loan.purpose,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Group: ${loan.groupId}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  StatusBadge(
                    text: loan.status.toString().split('.').last,
                    type: _getStatusBadgeType(loan.status),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Amount details
              Row(
                children: [
                  Expanded(
                    child: _AmountDetail(
                      label: 'Loan Amount',
                      child: CurrencyDisplay(
                        amount: loan.amount,
                        style: theme.textTheme.titleSmall,
                        compact: true,
                      ),
                    ),
                  ),
                  if (loan.status == LoanStatus.active) ...[
                    Container(
                      width: 1,
                      height: 30,
                      color: AppColors.border,
                    ),
                    Expanded(
                      child: _AmountDetail(
                        label: 'Remaining',
                        child: CurrencyDisplay(
                          amount: loan.amountRemaining,
                          style: theme.textTheme.titleSmall,
                          color: AppColors.error,
                          compact: true,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              
              if (loan.status == LoanStatus.active) ...[
                const SizedBox(height: 16),
                // Progress bar
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Repayment Progress',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          '${(progressPercentage * 100).toInt()}%',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: progressPercentage,
                      backgroundColor: AppColors.border,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        progressPercentage >= 1.0 ? AppColors.success : AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
              
              const SizedBox(height: 12),
              // Additional info
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.percent,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${loan.interestRate}% interest',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    if (loan.dueDate != null) ...[
                      Icon(
                        Icons.schedule,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Due: ${DateFormatter.formatShort(loan.dueDate!)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ] else ...[
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Requested: ${DateFormatter.formatShort(loan.requestDate)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(LoanStatus status) {
    switch (status) {
      case LoanStatus.pending:
        return AppColors.warning;
      case LoanStatus.approved:
      case LoanStatus.active:
        return AppColors.primary;
      case LoanStatus.completed:
        return AppColors.success;
      case LoanStatus.rejected:
      case LoanStatus.defaulted:
        return AppColors.error;
    }
  }

  IconData _getStatusIcon(LoanStatus status) {
    switch (status) {
      case LoanStatus.pending:
        return Icons.pending;
      case LoanStatus.approved:
        return Icons.check_circle;
      case LoanStatus.active:
        return Icons.trending_down;
      case LoanStatus.completed:
        return Icons.check_circle_outline;
      case LoanStatus.rejected:
        return Icons.cancel;
      case LoanStatus.defaulted:
        return Icons.warning;
    }
  }

  BadgeType _getStatusBadgeType(LoanStatus status) {
    switch (status) {
      case LoanStatus.pending:
        return BadgeType.pending;
      case LoanStatus.approved:
      case LoanStatus.active:
        return BadgeType.info;
      case LoanStatus.completed:
        return BadgeType.success;
      case LoanStatus.rejected:
      case LoanStatus.defaulted:
        return BadgeType.error;
    }
  }
}

class _AmountDetail extends StatelessWidget {
  final String label;
  final Widget child;

  const _AmountDetail({
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        child,
      ],
    );
  }
}
