import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/currency_display.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/loan.dart';
import 'repayment_screen.dart';

class LoanDetailsScreen extends StatelessWidget {
  final Loan loan;

  const LoanDetailsScreen({
    super.key,
    required this.loan,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progressPercentage = loan.amount > 0 
        ? ((loan.amount - loan.amountRemaining) / loan.amount).clamp(0.0, 1.0)
        : 0.0;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loan Details'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'export':
                  // TODO: Export loan details
                  break;
                case 'contact':
                  // TODO: Contact group admin
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    Icon(Icons.download),
                    SizedBox(width: 8),
                    Text('Export Details'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'contact',
                child: Row(
                  children: [
                    Icon(Icons.contact_support),
                    SizedBox(width: 8),
                    Text('Contact Admin'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Loan Header Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: _getStatusColor(loan.status).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            _getStatusIcon(loan.status),
                            color: _getStatusColor(loan.status),
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                loan.purpose,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              StatusBadge(
                                text: loan.status.toString().split('.').last,
                                type: _getStatusBadgeType(loan.status),
                                isLarge: true,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _HeaderStat(
                            label: 'Loan Amount',
                            child: CurrencyDisplay(
                              amount: loan.amount,
                              style: theme.textTheme.headlineSmall,
                              compact: true,
                            ),
                          ),
                        ),
                        if (loan.status == LoanStatus.active) ...[
                          Container(
                            width: 1,
                            height: 40,
                            color: AppColors.border,
                          ),
                          Expanded(
                            child: _HeaderStat(
                              label: 'Remaining',
                              child: CurrencyDisplay(
                                amount: loan.amountRemaining,
                                style: theme.textTheme.headlineSmall,
                                color: AppColors.error,
                                compact: true,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Progress Card (only for active loans)
            if (loan.status == LoanStatus.active) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.timeline,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Repayment Progress',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(
                        value: progressPercentage,
                        backgroundColor: AppColors.border,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          progressPercentage >= 1.0 ? AppColors.success : AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            '${(progressPercentage * 100).toInt()}% Complete',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: progressPercentage >= 1.0 ? AppColors.success : AppColors.primary,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${(loan.amount - loan.amountRemaining).toInt()} / ${loan.amount.toInt()} BIF',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            
            // Loan Details Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Loan Information',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _InfoRow(
                      label: 'Group',
                      value: loan.groupId,
                    ),
                    _InfoRow(
                      label: 'Interest Rate',
                      value: '${loan.interestRate}%',
                    ),
                    _InfoRow(
                      label: 'Repayment Period',
                      value: '${loan.repaymentPeriodMonths} months',
                    ),
                    _InfoRow(
                      label: 'Request Date',
                      value: DateFormatter.formatLong(loan.requestDate),
                    ),
                    if (loan.approvalDate != null)
                      _InfoRow(
                        label: 'Approval Date',
                        value: DateFormatter.formatLong(loan.approvalDate!),
                      ),
                    if (loan.dueDate != null)
                      _InfoRow(
                        label: 'Due Date',
                        value: DateFormatter.formatLong(loan.dueDate!),
                      ),
                    if (loan.rejectionReason != null) ...[
                      const Divider(),
                      _InfoRow(
                        label: 'Rejection Reason',
                        value: loan.rejectionReason!,
                        valueColor: AppColors.error,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Actions
            if (loan.status == LoanStatus.active) ...[
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      label: 'Make Payment',
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => RepaymentScreen(loan: loan),
                          ),
                        );
                      },
                      type: ButtonType.primary,
                      icon: Icons.payment,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      label: 'View Payments',
                      onPressed: () {
                        // TODO: Navigate to payment history
                      },
                      type: ButtonType.outline,
                      icon: Icons.history,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
            
            // Repayment Schedule Preview (mock)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Repayment Schedule',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            // TODO: Show full schedule
                          },
                          child: const Text('View Full'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (loan.status == LoanStatus.active && loan.dueDate != null) ...[
                      // Mock upcoming payments
                      _UpcomingPaymentTile(
                        dueDate: DateTime.now().add(const Duration(days: 15)),
                        amount: loan.amountRemaining / 3, // Mock installment
                        isPaid: false,
                      ),
                      _UpcomingPaymentTile(
                        dueDate: DateTime.now().add(const Duration(days: 45)),
                        amount: loan.amountRemaining / 3,
                        isPaid: false,
                      ),
                      _UpcomingPaymentTile(
                        dueDate: DateTime.now().add(const Duration(days: 75)),
                        amount: loan.amountRemaining / 3,
                        isPaid: false,
                      ),
                    ] else ...[
                      Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.schedule,
                              size: 48,
                              color: AppColors.textSecondary.withValues(alpha: 0.5),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              loan.status == LoanStatus.pending 
                                  ? 'Schedule available after approval'
                                  : 'No repayment schedule',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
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

class _HeaderStat extends StatelessWidget {
  final String label;
  final Widget child;

  const _HeaderStat({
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

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingPaymentTile extends StatelessWidget {
  final DateTime dueDate;
  final double amount;
  final bool isPaid;

  const _UpcomingPaymentTile({
    required this.dueDate,
    required this.amount,
    required this.isPaid,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isOverdue = !isPaid && dueDate.isBefore(DateTime.now());
    
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isPaid 
            ? AppColors.success.withValues(alpha: 0.1)
            : isOverdue 
                ? AppColors.error.withValues(alpha: 0.1)
                : AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isPaid 
              ? AppColors.success.withValues(alpha: 0.3)
              : isOverdue 
                  ? AppColors.error.withValues(alpha: 0.3)
                  : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isPaid 
                ? Icons.check_circle 
                : isOverdue 
                    ? Icons.warning 
                    : Icons.schedule,
            color: isPaid 
                ? AppColors.success
                : isOverdue 
                    ? AppColors.error 
                    : AppColors.primary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormatter.formatLong(dueDate),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${amount.toStringAsFixed(0)} BIF',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          StatusBadge(
            text: isPaid 
                ? 'Paid' 
                : isOverdue 
                    ? 'Overdue' 
                    : 'Due',
            type: isPaid 
                ? BadgeType.success
                : isOverdue 
                    ? BadgeType.error 
                    : BadgeType.warning,
          ),
        ],
      ),
    );
  }
}
