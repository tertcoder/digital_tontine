import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/loan.dart';
import '../repositories/loans_repository.dart';

class RequestLoanUsecase implements UseCase<Loan, RequestLoanParams> {
  final LoansRepository repository;

  RequestLoanUsecase(this.repository);

  @override
  Future<Either<Failure, Loan>> call(RequestLoanParams params) async {
    return await repository.requestLoan(params.loan);
  }
}

class RequestLoanParams extends Equatable {
  final Loan loan;

  const RequestLoanParams({required this.loan});

  @override
  List<Object> get props => [loan];
}
