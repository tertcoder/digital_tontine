import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/loan.dart';
import '../../domain/entities/repayment.dart';
import '../../domain/usecases/get_loans_usecase.dart';
import '../../domain/usecases/request_loan_usecase.dart';

part 'loans_event.dart';
part 'loans_state.dart';

class LoansBloc extends Bloc<LoansEvent, LoansState> {
  final GetLoansUsecase getLoansUsecase;
  final RequestLoanUsecase requestLoanUsecase;

  LoansBloc({
    required this.getLoansUsecase,
    required this.requestLoanUsecase,
  }) : super(LoansInitial()) {
    on<GetLoansRequested>(_onGetLoansRequested);
    on<RequestLoanRequested>(_onRequestLoanRequested);
    on<LoanSelected>(_onLoanSelected);
    on<RefreshLoansRequested>(_onRefreshLoansRequested);
  }

  Future<void> _onGetLoansRequested(
    GetLoansRequested event,
    Emitter<LoansState> emit,
  ) async {
    emit(LoansLoading());
    
    final result = await getLoansUsecase(
      GetLoansParams(userId: event.userId),
    );
    
    result.fold(
      (failure) => emit(LoansError(failure.message)),
      (loans) => emit(LoansLoaded(loans)),
    );
  }

  Future<void> _onRequestLoanRequested(
    RequestLoanRequested event,
    Emitter<LoansState> emit,
  ) async {
    emit(LoansLoading());
    
    final result = await requestLoanUsecase(
      RequestLoanParams(loan: event.loan),
    );
    
    result.fold(
      (failure) => emit(LoansError(failure.message)),
      (loan) => emit(LoanRequestSuccess(loan)),
    );
  }

  void _onLoanSelected(
    LoanSelected event,
    Emitter<LoansState> emit,
  ) {
    emit(LoanDetailsLoaded(event.loan, const [])); // Empty repayments initially
  }

  Future<void> _onRefreshLoansRequested(
    RefreshLoansRequested event,
    Emitter<LoansState> emit,
  ) async {
    final result = await getLoansUsecase(
      GetLoansParams(userId: event.userId),
    );
    
    result.fold(
      (failure) => emit(LoansError(failure.message)),
      (loans) => emit(LoansLoaded(loans)),
    );
  }
}
