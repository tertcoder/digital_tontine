import '../../domain/entities/loan.dart';

class LoanModel extends Loan {
  const LoanModel({
    required super.id,
    required super.memberId,
    required super.groupId,
    required super.amount,
    required super.interestRate,
    required super.purpose,
    required super.requestDate,
    super.approvalDate,
    super.dueDate,
    required super.status,
    super.amountPaid = 0,
    required super.amountRemaining,
    super.rejectionReason,
    super.repaymentPeriodMonths = 6,
  });

  factory LoanModel.fromJson(Map<String, dynamic> json) {
    return LoanModel(
      id: json['id'],
      memberId: json['memberId'],
      groupId: json['groupId'],
      amount: json['amount'].toDouble(),
      interestRate: json['interestRate'].toDouble(),
      purpose: json['purpose'],
      requestDate: DateTime.parse(json['requestDate']),
      approvalDate: json['approvalDate'] != null 
          ? DateTime.parse(json['approvalDate']) 
          : null,
      dueDate: json['dueDate'] != null 
          ? DateTime.parse(json['dueDate']) 
          : null,
      status: LoanStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
      ),
      amountPaid: json['amountPaid']?.toDouble() ?? 0,
      amountRemaining: json['amountRemaining'].toDouble(),
      rejectionReason: json['rejectionReason'],
      repaymentPeriodMonths: json['repaymentPeriodMonths'] ?? 6,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'memberId': memberId,
      'groupId': groupId,
      'amount': amount,
      'interestRate': interestRate,
      'purpose': purpose,
      'requestDate': requestDate.toIso8601String(),
      'approvalDate': approvalDate?.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'status': status.toString().split('.').last,
      'amountPaid': amountPaid,
      'amountRemaining': amountRemaining,
      'rejectionReason': rejectionReason,
      'repaymentPeriodMonths': repaymentPeriodMonths,
    };
  }

  factory LoanModel.fromEntity(Loan loan) {
    return LoanModel(
      id: loan.id,
      memberId: loan.memberId,
      groupId: loan.groupId,
      amount: loan.amount,
      interestRate: loan.interestRate,
      purpose: loan.purpose,
      requestDate: loan.requestDate,
      approvalDate: loan.approvalDate,
      dueDate: loan.dueDate,
      status: loan.status,
      amountPaid: loan.amountPaid,
      amountRemaining: loan.amountRemaining,
      rejectionReason: loan.rejectionReason,
      repaymentPeriodMonths: loan.repaymentPeriodMonths,
    );
  }
}
