import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/loan.dart';
import '../repositories/loans_repository.dart';

class GetLoansUsecase implements UseCase<List<Loan>, GetLoansParams> {
  final LoansRepository repository;

  GetLoansUsecase(this.repository);

  @override
  Future<Either<Failure, List<Loan>>> call(GetLoansParams params) async {
    return await repository.getLoans(params.userId);
  }
}

class GetLoansParams extends Equatable {
  final String userId;

  const GetLoansParams({required this.userId});

  @override
  List<Object> get props => [userId];
}
