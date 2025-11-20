import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/group.dart';
import '../entities/member.dart';

abstract class GroupsRepository {
  Future<Either<Failure, List<Group>>> getGroups(String userId);
  Future<Either<Failure, Group>> getGroupById(String groupId);
  Future<Either<Failure, Group>> createGroup(Group group);
  Future<Either<Failure, Group>> updateGroup(Group group);
  Future<Either<Failure, void>> deleteGroup(String groupId);
  Future<Either<Failure, List<Member>>> getGroupMembers(String groupId);
  Future<Either<Failure, Member>> addMember(Member member);
  Future<Either<Failure, void>> removeMember(String memberId);
}
