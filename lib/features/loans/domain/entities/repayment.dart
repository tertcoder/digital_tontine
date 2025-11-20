import 'package:equatable/equatable.dart';

class Repayment extends Equatable {
  final String id;
  final String loanId;
  final double amount;
  final DateTime date;
  final String paymentMethod;
  final String? transactionId;
  final String? notes;

  const Repayment({
    required this.id,
    required this.loanId,
    required this.amount,
    required this.date,
    required this.paymentMethod,
    this.transactionId,
    this.notes,
  });

  @override
  List<Object?> get props => [
        id,
        loanId,
        amount,
        date,
        paymentMethod,
        transactionId,
        notes,
      ];
}
