import '../../domain/entities/member.dart';

class MemberModel extends Member {
  const MemberModel({
    required super.id,
    required super.userId,
    required super.groupId,
    required super.name,
    required super.email,
    required super.phone,
    required super.totalContributed,
    required super.joinedDate,
    required super.contributionStatus,
    super.avatar,
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      id: json['id'],
      userId: json['userId'],
      groupId: json['groupId'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      totalContributed: json['totalContributed'].toDouble(),
      joinedDate: DateTime.parse(json['joinedDate']),
      contributionStatus: json['contributionStatus'],
      avatar: json['avatar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'groupId': groupId,
      'name': name,
      'email': email,
      'phone': phone,
      'totalContributed': totalContributed,
      'joinedDate': joinedDate.toIso8601String(),
      'contributionStatus': contributionStatus,
      'avatar': avatar,
    };
  }

  factory MemberModel.fromEntity(Member member) {
    return MemberModel(
      id: member.id,
      userId: member.userId,
      groupId: member.groupId,
      name: member.name,
      email: member.email,
      phone: member.phone,
      totalContributed: member.totalContributed,
      joinedDate: member.joinedDate,
      contributionStatus: member.contributionStatus,
      avatar: member.avatar,
    );
  }
}
