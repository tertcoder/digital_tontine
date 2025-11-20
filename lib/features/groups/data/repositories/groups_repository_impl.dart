import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/group.dart';
import '../../domain/entities/member.dart';
import '../../domain/repositories/groups_repository.dart';
import '../datasources/groups_remote_datasource.dart';
import '../models/group_model.dart';
import '../models/member_model.dart';

class GroupsRepositoryImpl implements GroupsRepository {
  final GroupsRemoteDataSource remoteDataSource;

  GroupsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Group>>> getGroups(String userId) async {
    try {
      final groups = await remoteDataSource.getGroups(userId);
      return Right(groups);
    } on ServerException catch (e) {
      return Left(GroupsFailure(e.message));
    } catch (e) {
      return Left(GroupsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Group>> getGroupById(String groupId) async {
    try {
      final group = await remoteDataSource.getGroupById(groupId);
      return Right(group);
    } on ServerException catch (e) {
      return Left(GroupsFailure(e.message));
    } catch (e) {
      return Left(GroupsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Group>> createGroup(Group group) async {
    try {
      final groupModel = GroupModel.fromEntity(group);
      final createdGroup = await remoteDataSource.createGroup(groupModel);
      return Right(createdGroup);
    } on ServerException catch (e) {
      return Left(GroupsFailure(e.message));
    } catch (e) {
      return Left(GroupsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Group>> updateGroup(Group group) async {
    try {
      final groupModel = GroupModel.fromEntity(group);
      final updatedGroup = await remoteDataSource.updateGroup(groupModel);
      return Right(updatedGroup);
    } on ServerException catch (e) {
      return Left(GroupsFailure(e.message));
    } catch (e) {
      return Left(GroupsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteGroup(String groupId) async {
    try {
      await remoteDataSource.deleteGroup(groupId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(GroupsFailure(e.message));
    } catch (e) {
      return Left(GroupsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Member>>> getGroupMembers(String groupId) async {
    try {
      final members = await remoteDataSource.getGroupMembers(groupId);
      return Right(members);
    } on ServerException catch (e) {
      return Left(GroupsFailure(e.message));
    } catch (e) {
      return Left(GroupsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Member>> addMember(Member member) async {
    try {
      final addedMember = await remoteDataSource.addMember(
        member.groupId, 
        member.email, 
        member.phone
      );
      return Right(addedMember);
    } on ServerException catch (e) {
      return Left(GroupsFailure(e.message));
    } catch (e) {
      return Left(GroupsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeMember(String memberId) async {
    try {
      // Note: We need groupId for the API call, but the interface only provides memberId
      // This might need to be updated in the domain layer
      throw UnimplementedError('Need groupId to remove member via API');
    } on ServerException catch (e) {
      return Left(GroupsFailure(e.message));
    } catch (e) {
      return Left(GroupsFailure(e.toString()));
    }
  }
}

class GroupsFailure extends Failure {
  GroupsFailure(String message) : super(message);
}
