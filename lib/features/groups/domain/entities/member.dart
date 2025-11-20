import 'package:equatable/equatable.dart';

class Member extends Equatable {
  final String id;
  final String userId;
  final String groupId;
  final String name;
  final String email;
  final String phone;
  final double totalContributed;
  final DateTime joinedDate;
  final String contributionStatus;
  final String? avatar;

  const Member({
    required this.id,
    required this.userId,
    required this.groupId,
    required this.name,
    required this.email,
    required this.phone,
    required this.totalContributed,
    required this.joinedDate,
    required this.contributionStatus,
    this.avatar,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        groupId,
        name,
        email,
        phone,
        totalContributed,
        joinedDate,
        contributionStatus,
        avatar,
      ];
}
