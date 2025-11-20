import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/group.dart';
import '../repositories/groups_repository.dart';

class GetGroupsUsecase implements UseCase<List<Group>, GetGroupsParams> {
  final GroupsRepository repository;

  GetGroupsUsecase(this.repository);

  @override
  Future<Either<Failure, List<Group>>> call(GetGroupsParams params) async {
    return await repository.getGroups(params.userId);
  }
}

class GetGroupsParams extends Equatable {
  final String userId;

  const GetGroupsParams({required this.userId});

  @override
  List<Object> get props => [userId];
}
