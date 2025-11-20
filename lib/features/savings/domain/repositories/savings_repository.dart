import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/contribution.dart';
import '../entities/savings_summary.dart';

abstract class SavingsRepository {
  Future<Either<Failure, SavingsSummary>> getSavingsSummary(String userId);
  Future<Either<Failure, List<Contribution>>> getContributions(String userId);
  Future<Either<Failure, Contribution>> makeContribution(Contribution contribution);
  Future<Either<Failure, List<Contribution>>> getGroupContributions(String groupId);
}
