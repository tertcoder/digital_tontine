import 'package:equatable/equatable.dart';

enum LoanStatus { pending, approved, rejected, active, completed, defaulted }

class Loan extends Equatable {
  final String id;
  final String memberId;
  final String groupId;
  final double amount;
  final double interestRate;
  final String purpose;
  final DateTime requestDate;
  final DateTime? approvalDate;
  final DateTime? dueDate;
  final LoanStatus status;
  final double amountPaid;
  final double amountRemaining;
  final String? rejectionReason;
  final int repaymentPeriodMonths;

  const Loan({
    required this.id,
    required this.memberId,
    required this.groupId,
    required this.amount,
    required this.interestRate,
    required this.purpose,
    required this.requestDate,
    this.approvalDate,
    this.dueDate,
    required this.status,
    this.amountPaid = 0,
    required this.amountRemaining,
    this.rejectionReason,
    this.repaymentPeriodMonths = 6,
  });

  @override
  List<Object?> get props => [
        id,
        memberId,
        groupId,
        amount,
        interestRate,
        purpose,
        requestDate,
        approvalDate,
        dueDate,
        status,
        amountPaid,
        amountRemaining,
        rejectionReason,
        repaymentPeriodMonths,
      ];
}
