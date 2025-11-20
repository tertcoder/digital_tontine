import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/savings_summary.dart';
import '../repositories/savings_repository.dart';

class GetSavingsSummaryUsecase implements UseCase<SavingsSummary, GetSavingsSummaryParams> {
  final SavingsRepository repository;

  GetSavingsSummaryUsecase(this.repository);

  @override
  Future<Either<Failure, SavingsSummary>> call(GetSavingsSummaryParams params) async {
    return await repository.getSavingsSummary(params.userId);
  }
}

class GetSavingsSummaryParams {
  final String userId;

  GetSavingsSummaryParams({required this.userId});
}
