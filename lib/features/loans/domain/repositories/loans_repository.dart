import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/loan.dart';
import '../entities/repayment.dart';

abstract class LoansRepository {
  Future<Either<Failure, List<Loan>>> getLoans(String userId);
  Future<Either<Failure, Loan>> getLoanById(String loanId);
  Future<Either<Failure, Loan>> requestLoan(Loan loan);
  Future<Either<Failure, Loan>> approveLoan(String loanId, bool approved, String? reason);
  Future<Either<Failure, Repayment>> makeRepayment(Repayment repayment);
  Future<Either<Failure, List<Repayment>>> getLoanRepayments(String loanId);
  Future<Either<Failure, List<Loan>>> getPendingLoans(String adminUserId);
}
