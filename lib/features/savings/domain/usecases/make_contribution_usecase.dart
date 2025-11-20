import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/contribution.dart';
import '../repositories/savings_repository.dart';

class MakeContributionUsecase implements UseCase<Contribution, MakeContributionParams> {
  final SavingsRepository repository;

  MakeContributionUsecase(this.repository);

  @override
  Future<Either<Failure, Contribution>> call(MakeContributionParams params) async {
    return await repository.makeContribution(params.contribution);
  }
}

class MakeContributionParams extends Equatable {
  final Contribution contribution;

  const MakeContributionParams({required this.contribution});

  @override
  List<Object> get props => [contribution];
}
