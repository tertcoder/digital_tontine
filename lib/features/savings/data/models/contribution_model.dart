import '../../domain/entities/contribution.dart';

class ContributionModel extends Contribution {
  const ContributionModel({
    required super.id,
    required super.memberId,
    required super.groupId,
    required super.amount,
    required super.date,
    required super.status,
    required super.paymentMethod,
    super.notes,
    super.transactionId,
  });

  factory ContributionModel.fromJson(Map<String, dynamic> json) {
    return ContributionModel(
      id: json['id'],
      memberId: json['memberId'],
      groupId: json['groupId'],
      amount: json['amount'].toDouble(),
      date: DateTime.parse(json['date']),
      status: ContributionStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
      ),
      paymentMethod: json['paymentMethod'],
      notes: json['notes'],
      transactionId: json['transactionId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'memberId': memberId,
      'groupId': groupId,
      'amount': amount,
      'date': date.toIso8601String(),
      'status': status.toString().split('.').last,
      'paymentMethod': paymentMethod,
      'notes': notes,
      'transactionId': transactionId,
    };
  }

  factory ContributionModel.fromEntity(Contribution contribution) {
    return ContributionModel(
      id: contribution.id,
      memberId: contribution.memberId,
      groupId: contribution.groupId,
      amount: contribution.amount,
      date: contribution.date,
      status: contribution.status,
      paymentMethod: contribution.paymentMethod,
      notes: contribution.notes,
      transactionId: contribution.transactionId,
    );
  }
}
