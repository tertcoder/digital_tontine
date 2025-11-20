import '../../domain/entities/repayment.dart';

class RepaymentModel extends Repayment {
  const RepaymentModel({
    required super.id,
    required super.loanId,
    required super.amount,
    required super.date,
    required super.paymentMethod,
    super.transactionId,
    super.notes,
  });

  factory RepaymentModel.fromJson(Map<String, dynamic> json) {
    return RepaymentModel(
      id: json['id'],
      loanId: json['loanId'],
      amount: json['amount'].toDouble(),
      date: DateTime.parse(json['date']),
      paymentMethod: json['paymentMethod'],
      transactionId: json['transactionId'],
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'loanId': loanId,
      'amount': amount,
      'date': date.toIso8601String(),
      'paymentMethod': paymentMethod,
      'transactionId': transactionId,
      'notes': notes,
    };
  }

  factory RepaymentModel.fromEntity(Repayment repayment) {
    return RepaymentModel(
      id: repayment.id,
      loanId: repayment.loanId,
      amount: repayment.amount,
      date: repayment.date,
      paymentMethod: repayment.paymentMethod,
      transactionId: repayment.transactionId,
      notes: repayment.notes,
    );
  }
}
