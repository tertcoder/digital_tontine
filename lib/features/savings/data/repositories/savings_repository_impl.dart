import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/contribution.dart';
import '../../domain/entities/savings_summary.dart';
import '../../domain/repositories/savings_repository.dart';
import '../datasources/savings_remote_datasource.dart';
import '../models/contribution_model.dart';

class SavingsRepositoryImpl implements SavingsRepository {
  final SavingsRemoteDataSource remoteDataSource;

  SavingsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, SavingsSummary>> getSavingsSummary(String userId) async {
    try {
      final summary = await remoteDataSource.getSavingsSummary(userId);
      return Right(summary);
    } on ServerException catch (e) {
      return Left(SavingsFailure(e.message));
    } catch (e) {
      return Left(SavingsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Contribution>>> getContributions(String userId) async {
    try {
      final contributions = await remoteDataSource.getContributions(userId);
      return Right(contributions);
    } on ServerException catch (e) {
      return Left(SavingsFailure(e.message));
    } catch (e) {
      return Left(SavingsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Contribution>> makeContribution(Contribution contribution) async {
    try {
      final contributionModel = ContributionModel.fromEntity(contribution);
      final result = await remoteDataSource.makeContribution(contributionModel);
      return Right(result);
    } on ServerException catch (e) {
      return Left(SavingsFailure(e.message));
    } catch (e) {
      return Left(SavingsFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Contribution>>> getGroupContributions(String groupId) async {
    try {
      final contributions = await remoteDataSource.getGroupContributions(groupId);
      return Right(contributions);
    } on ServerException catch (e) {
      return Left(SavingsFailure(e.message));
    } catch (e) {
      return Left(SavingsFailure(e.toString()));
    }
  }
}

class SavingsFailure extends Failure {
  SavingsFailure(String message) : super(message);
}
