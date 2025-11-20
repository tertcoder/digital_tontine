import '../../../../core/config/api_config.dart';
import '../../../../core/network/http_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/group_model.dart';
import '../models/member_model.dart';

abstract class GroupsRemoteDataSource {
  Future<List<GroupModel>> getGroups(String userId);
  Future<GroupModel> getGroupById(String groupId);
  Future<GroupModel> createGroup(GroupModel group);
  Future<GroupModel> updateGroup(GroupModel group);
  Future<void> deleteGroup(String groupId);
  Future<List<MemberModel>> getGroupMembers(String groupId);
  Future<MemberModel> addMember(String groupId, String email, String phone);
  Future<void> removeMember(String groupId, String memberId);
}

class GroupsRemoteDataSourceImpl implements GroupsRemoteDataSource {
  final HttpClient httpClient;

  GroupsRemoteDataSourceImpl({required this.httpClient});

  @override
  Future<List<GroupModel>> getGroups(String userId) async {
    try {
      final response = await httpClient.get(ApiConfig.groups);

      if (response['success'] == true && response['data'] != null) {
        final groupsData = response['data']['groups'] as List;
        return groupsData.map((json) => GroupModel.fromJson(json)).toList();
      } else {
        throw ServerException(response['message'] ?? 'Failed to get groups');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get groups: ${e.toString()}');
    }
  }

  @override
  Future<GroupModel> getGroupById(String groupId) async {
    try {
      final response = await httpClient.get(ApiConfig.groupById(groupId));

      if (response['success'] == true && response['data'] != null) {
        return GroupModel.fromJson(response['data']['group']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to get group');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get group: ${e.toString()}');
    }
  }

  @override
  Future<GroupModel> createGroup(GroupModel group) async {
    try {
      final response = await httpClient.post(
        ApiConfig.groups,
        group.toJson(),
      );

      if (response['success'] == true && response['data'] != null) {
        return GroupModel.fromJson(response['data']['group']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to create group');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to create group: ${e.toString()}');
    }
  }

  @override
  Future<GroupModel> updateGroup(GroupModel group) async {
    try {
      final response = await httpClient.put(
        ApiConfig.groupById(group.id),
        group.toJson(),
      );

      if (response['success'] == true && response['data'] != null) {
        return GroupModel.fromJson(response['data']['group']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to update group');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to update group: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteGroup(String groupId) async {
    try {
      final response = await httpClient.delete(ApiConfig.groupById(groupId));

      if (response['success'] != true) {
        throw ServerException(response['message'] ?? 'Failed to delete group');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to delete group: ${e.toString()}');
    }
  }

  @override
  Future<List<MemberModel>> getGroupMembers(String groupId) async {
    try {
      final response = await httpClient.get(ApiConfig.groupMembers(groupId));

      if (response['success'] == true && response['data'] != null) {
        final membersData = response['data']['members'] as List;
        return membersData.map((json) => MemberModel.fromJson(json)).toList();
      } else {
        throw ServerException(response['message'] ?? 'Failed to get members');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get members: ${e.toString()}');
    }
  }

  @override
  Future<MemberModel> addMember(String groupId, String email, String phone) async {
    try {
      final body = <String, dynamic>{};
      if (email.isNotEmpty) body['email'] = email;
      if (phone.isNotEmpty) body['phone'] = phone;

      final response = await httpClient.post(
        ApiConfig.groupMembers(groupId),
        body,
      );

      if (response['success'] == true && response['data'] != null) {
        return MemberModel.fromJson(response['data']['member']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to add member');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to add member: ${e.toString()}');
    }
  }

  @override
  Future<void> removeMember(String groupId, String memberId) async {
    try {
      final response = await httpClient.delete(
        ApiConfig.removeMember(groupId, memberId),
      );

      if (response['success'] != true) {
        throw ServerException(response['message'] ?? 'Failed to remove member');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to remove member: ${e.toString()}');
    }
  }
}
