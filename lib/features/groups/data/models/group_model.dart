import '../../domain/entities/group.dart';

class GroupModel extends Group {
  const GroupModel({
    required super.id,
    required super.name,
    required super.description,
    required super.totalSavings,
    required super.memberCount,
    required super.contributionAmount,
    required super.contributionFrequency,
    required super.adminId,
    required super.status,
    required super.createdAt,
    super.nextMeetingDate,
  });

  factory GroupModel.fromJson(Map<String, dynamic> json) {
    return GroupModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      totalSavings: json['totalSavings'].toDouble(),
      memberCount: json['memberCount'],
      contributionAmount: json['contributionAmount'].toDouble(),
      contributionFrequency: json['contributionFrequency'],
      adminId: json['adminId'],
      status: GroupStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
      ),
      createdAt: DateTime.parse(json['createdAt']),
      nextMeetingDate: json['nextMeetingDate'] != null
          ? DateTime.parse(json['nextMeetingDate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'totalSavings': totalSavings,
      'memberCount': memberCount,
      'contributionAmount': contributionAmount,
      'contributionFrequency': contributionFrequency,
      'adminId': adminId,
      'status': status.toString().split('.').last,
      'createdAt': createdAt.toIso8601String(),
      'nextMeetingDate': nextMeetingDate?.toIso8601String(),
    };
  }

  factory GroupModel.fromEntity(Group group) {
    return GroupModel(
      id: group.id,
      name: group.name,
      description: group.description,
      totalSavings: group.totalSavings,
      memberCount: group.memberCount,
      contributionAmount: group.contributionAmount,
      contributionFrequency: group.contributionFrequency,
      adminId: group.adminId,
      status: group.status,
      createdAt: group.createdAt,
      nextMeetingDate: group.nextMeetingDate,
    );
  }
}
