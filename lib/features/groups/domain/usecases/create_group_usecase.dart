import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/group.dart';
import '../repositories/groups_repository.dart';

class CreateGroupUsecase implements UseCase<Group, CreateGroupParams> {
  final GroupsRepository repository;

  CreateGroupUsecase(this.repository);

  @override
  Future<Either<Failure, Group>> call(CreateGroupParams params) async {
    return await repository.createGroup(params.group);
  }
}

class CreateGroupParams extends Equatable {
  final Group group;

  const CreateGroupParams({required this.group});

  @override
  List<Object> get props => [group];
}
