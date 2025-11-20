import '../models/group_model.dart';
import '../models/member_model.dart';
import '../../domain/entities/group.dart';

abstract class GroupsLocalDataSource {
  Future<List<GroupModel>> getGroups(String userId);
  Future<GroupModel> getGroupById(String groupId);
  Future<GroupModel> createGroup(GroupModel group);
  Future<GroupModel> updateGroup(GroupModel group);
  Future<void> deleteGroup(String groupId);
  Future<List<MemberModel>> getGroupMembers(String groupId);
  Future<MemberModel> addMember(MemberModel member);
  Future<void> removeMember(String memberId);
}

class GroupsLocalDataSourceImpl implements GroupsLocalDataSource {
  // Mock data storage
  static final List<GroupModel> _groups = [
    GroupModel(
      id: 'grp_001',
      name: 'Family Savings Circle',
      description: 'Our family monthly savings group for building a better future together.',
      totalSavings: 2500000,
      memberCount: 8,
      contributionAmount: 50000,
      contributionFrequency: 'Monthly',
      adminId: 'user_001',
      status: GroupStatus.active,
      createdAt: DateTime(2024, 1, 15),
      nextMeetingDate: DateTime(2024, 12, 1),
    ),
    GroupModel(
      id: 'grp_002',
      name: 'Business Partners Fund',
      description: 'Professional savings group for business development and opportunities.',
      totalSavings: 5800000,
      memberCount: 12,
      contributionAmount: 100000,
      contributionFrequency: 'Weekly',
      adminId: 'user_003',
      status: GroupStatus.active,
      createdAt: DateTime(2024, 2, 20),
      nextMeetingDate: DateTime(2024, 11, 25),
    ),
    GroupModel(
      id: 'grp_003',
      name: 'Community Development',
      description: 'Local community savings for development projects and mutual support.',
      totalSavings: 1200000,
      memberCount: 15,
      contributionAmount: 25000,
      contributionFrequency: 'Monthly',
      adminId: 'user_002',
      status: GroupStatus.active,
      createdAt: DateTime(2024, 3, 10),
      nextMeetingDate: DateTime(2024, 11, 30),
    ),
  ];

  static final List<MemberModel> _members = [
    MemberModel(
      id: 'mem_001',
      userId: 'user_001',
      groupId: 'grp_001',
      name: 'Jean Mukasa',
      email: 'jean@example.com',
      phone: '+257 79 123 456',
      totalContributed: 400000,
      joinedDate: DateTime(2024, 1, 15),
      contributionStatus: 'Up to date',
    ),
    MemberModel(
      id: 'mem_002',
      userId: 'user_002',
      groupId: 'grp_001',
      name: 'Marie Ndayishimiye',
      email: 'marie@example.com',
      phone: '+257 79 234 567',
      totalContributed: 350000,
      joinedDate: DateTime(2024, 1, 20),
      contributionStatus: 'Pending',
    ),
    MemberModel(
      id: 'mem_003',
      userId: 'user_001',
      groupId: 'grp_002',
      name: 'Jean Mukasa',
      email: 'jean@example.com',
      phone: '+257 79 123 456',
      totalContributed: 800000,
      joinedDate: DateTime(2024, 2, 20),
      contributionStatus: 'Up to date',
    ),
    MemberModel(
      id: 'mem_004',
      userId: 'user_001',
      groupId: 'grp_003',
      name: 'Jean Mukasa',
      email: 'jean@example.com',
      phone: '+257 79 123 456',
      totalContributed: 125000,
      joinedDate: DateTime(2024, 3, 10),
      contributionStatus: 'Up to date',
    ),
  ];

  @override
  Future<List<GroupModel>> getGroups(String userId) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Get groups where user is a member
    final userMemberGroups = _members
        .where((member) => member.userId == userId)
        .map((member) => member.groupId)
        .toSet();
    
    return _groups.where((group) => userMemberGroups.contains(group.id)).toList();
  }

  @override
  Future<GroupModel> getGroupById(String groupId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final group = _groups.firstWhere(
      (group) => group.id == groupId,
      orElse: () => throw Exception('Group not found'),
    );
    
    return group;
  }

  @override
  Future<GroupModel> createGroup(GroupModel group) async {
    await Future.delayed(const Duration(seconds: 1));
    
    final newGroup = GroupModel(
      id: 'grp_${DateTime.now().millisecondsSinceEpoch}',
      name: group.name,
      description: group.description,
      totalSavings: 0,
      memberCount: 1,
      contributionAmount: group.contributionAmount,
      contributionFrequency: group.contributionFrequency,
      adminId: group.adminId,
      status: GroupStatus.active,
      createdAt: DateTime.now(),
    );
    
    _groups.add(newGroup);
    
    // Add creator as first member
    final creatorMember = MemberModel(
      id: 'mem_${DateTime.now().millisecondsSinceEpoch}',
      userId: group.adminId,
      groupId: newGroup.id,
      name: 'Group Admin', // Would get from user data
      email: 'admin@example.com',
      phone: '+257 79 000 000',
      totalContributed: 0,
      joinedDate: DateTime.now(),
      contributionStatus: 'Up to date',
    );
    
    _members.add(creatorMember);
    
    return newGroup;
  }

  @override
  Future<GroupModel> updateGroup(GroupModel group) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final index = _groups.indexWhere((g) => g.id == group.id);
    if (index == -1) {
      throw Exception('Group not found');
    }
    
    _groups[index] = group;
    return group;
  }

  @override
  Future<void> deleteGroup(String groupId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    _groups.removeWhere((group) => group.id == groupId);
    _members.removeWhere((member) => member.groupId == groupId);
  }

  @override
  Future<List<MemberModel>> getGroupMembers(String groupId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    
    return _members.where((member) => member.groupId == groupId).toList();
  }

  @override
  Future<MemberModel> addMember(MemberModel member) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final newMember = MemberModel(
      id: 'mem_${DateTime.now().millisecondsSinceEpoch}',
      userId: member.userId,
      groupId: member.groupId,
      name: member.name,
      email: member.email,
      phone: member.phone,
      totalContributed: 0,
      joinedDate: DateTime.now(),
      contributionStatus: 'Up to date',
    );
    
    _members.add(newMember);
    
    // Update group member count
    final groupIndex = _groups.indexWhere((g) => g.id == member.groupId);
    if (groupIndex != -1) {
      final updatedGroup = GroupModel(
        id: _groups[groupIndex].id,
        name: _groups[groupIndex].name,
        description: _groups[groupIndex].description,
        totalSavings: _groups[groupIndex].totalSavings,
        memberCount: _groups[groupIndex].memberCount + 1,
        contributionAmount: _groups[groupIndex].contributionAmount,
        contributionFrequency: _groups[groupIndex].contributionFrequency,
        adminId: _groups[groupIndex].adminId,
        status: _groups[groupIndex].status,
        createdAt: _groups[groupIndex].createdAt,
        nextMeetingDate: _groups[groupIndex].nextMeetingDate,
      );
      _groups[groupIndex] = updatedGroup;
    }
    
    return newMember;
  }

  @override
  Future<void> removeMember(String memberId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final member = _members.firstWhere(
      (m) => m.id == memberId,
      orElse: () => throw Exception('Member not found'),
    );
    
    _members.removeWhere((m) => m.id == memberId);
    
    // Update group member count
    final groupIndex = _groups.indexWhere((g) => g.id == member.groupId);
    if (groupIndex != -1) {
      final updatedGroup = GroupModel(
        id: _groups[groupIndex].id,
        name: _groups[groupIndex].name,
        description: _groups[groupIndex].description,
        totalSavings: _groups[groupIndex].totalSavings,
        memberCount: _groups[groupIndex].memberCount - 1,
        contributionAmount: _groups[groupIndex].contributionAmount,
        contributionFrequency: _groups[groupIndex].contributionFrequency,
        adminId: _groups[groupIndex].adminId,
        status: _groups[groupIndex].status,
        createdAt: _groups[groupIndex].createdAt,
        nextMeetingDate: _groups[groupIndex].nextMeetingDate,
      );
      _groups[groupIndex] = updatedGroup;
    }
  }
}
