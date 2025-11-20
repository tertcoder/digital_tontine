import 'package:equatable/equatable.dart';

enum GroupStatus { active, inactive, suspended }

class Group extends Equatable {
  final String id;
  final String name;
  final String description;
  final double totalSavings;
  final int memberCount;
  final double contributionAmount;
  final String contributionFrequency;
  final String adminId;
  final GroupStatus status;
  final DateTime createdAt;
  final DateTime? nextMeetingDate;

  const Group({
    required this.id,
    required this.name,
    required this.description,
    required this.totalSavings,
    required this.memberCount,
    required this.contributionAmount,
    required this.contributionFrequency,
    required this.adminId,
    required this.status,
    required this.createdAt,
    this.nextMeetingDate,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        totalSavings,
        memberCount,
        contributionAmount,
        contributionFrequency,
        adminId,
        status,
        createdAt,
        nextMeetingDate,
      ];
}
