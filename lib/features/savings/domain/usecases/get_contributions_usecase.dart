import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/contribution.dart';
import '../repositories/savings_repository.dart';

class GetContributionsUsecase implements UseCase<List<Contribution>, GetContributionsParams> {
  final SavingsRepository repository;

  GetContributionsUsecase(this.repository);

  @override
  Future<Either<Failure, List<Contribution>>> call(GetContributionsParams params) async {
    return await repository.getContributions(params.userId);
  }
}

class GetContributionsParams extends Equatable {
  final String userId;

  const GetContributionsParams({required this.userId});

  @override
  List<Object> get props => [userId];
}
