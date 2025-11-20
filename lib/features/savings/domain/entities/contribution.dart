import 'package:equatable/equatable.dart';

enum ContributionStatus { completed, pending, failed }

class Contribution extends Equatable {
  final String id;
  final String memberId;
  final String groupId;
  final double amount;
  final DateTime date;
  final ContributionStatus status;
  final String paymentMethod;
  final String? notes;
  final String? transactionId;

  const Contribution({
    required this.id,
    required this.memberId,
    required this.groupId,
    required this.amount,
    required this.date,
    required this.status,
    required this.paymentMethod,
    this.notes,
    this.transactionId,
  });

  @override
  List<Object?> get props => [
        id,
        memberId,
        groupId,
        amount,
        date,
        status,
        paymentMethod,
        notes,
        transactionId,
      ];
}
