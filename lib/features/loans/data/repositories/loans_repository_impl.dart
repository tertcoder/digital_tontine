import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/loan.dart';
import '../../domain/entities/repayment.dart';
import '../../domain/repositories/loans_repository.dart';
import '../datasources/loans_remote_datasource.dart';
import '../models/loan_model.dart';
import '../models/repayment_model.dart';

class LoansRepositoryImpl implements LoansRepository {
  final LoansRemoteDataSource remoteDataSource;

  LoansRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Loan>>> getLoans(String userId) async {
    try {
      final loans = await remoteDataSource.getLoans(userId);
      return Right(loans);
    } on ServerException catch (e) {
      return Left(LoansFailure(e.message));
    } catch (e) {
      return Left(LoansFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Loan>> getLoanById(String loanId) async {
    try {
      final loan = await remoteDataSource.getLoanById(loanId);
      return Right(loan);
    } on ServerException catch (e) {
      return Left(LoansFailure(e.message));
    } catch (e) {
      return Left(LoansFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Loan>> requestLoan(Loan loan) async {
    try {
      final loanModel = LoanModel.fromEntity(loan);
      final result = await remoteDataSource.requestLoan(loanModel);
      return Right(result);
    } on ServerException catch (e) {
      return Left(LoansFailure(e.message));
    } catch (e) {
      return Left(LoansFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Loan>> approveLoan(String loanId, bool approved, String? reason) async {
    try {
      final result = await remoteDataSource.approveLoan(loanId, approved, reason);
      return Right(result);
    } on ServerException catch (e) {
      return Left(LoansFailure(e.message));
    } catch (e) {
      return Left(LoansFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Repayment>> makeRepayment(Repayment repayment) async {
    try {
      final repaymentModel = RepaymentModel.fromEntity(repayment);
      final result = await remoteDataSource.makeRepayment(repaymentModel);
      return Right(result);
    } on ServerException catch (e) {
      return Left(LoansFailure(e.message));
    } catch (e) {
      return Left(LoansFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Repayment>>> getLoanRepayments(String loanId) async {
    try {
      final repayments = await remoteDataSource.getLoanRepayments(loanId);
      return Right(repayments);
    } on ServerException catch (e) {
      return Left(LoansFailure(e.message));
    } catch (e) {
      return Left(LoansFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Loan>>> getPendingLoans(String adminUserId) async {
    try {
      final loans = await remoteDataSource.getPendingLoans(adminUserId);
      return Right(loans);
    } on ServerException catch (e) {
      return Left(LoansFailure(e.message));
    } catch (e) {
      return Left(LoansFailure(e.toString()));
    }
  }
}

class LoansFailure extends Failure {
  LoansFailure(String message) : super(message);
}
