part of 'loans_bloc.dart';

abstract class LoansState extends Equatable {
  const LoansState();

  @override
  List<Object> get props => [];
}

class LoansInitial extends LoansState {}

class LoansLoading extends LoansState {}

class LoansLoaded extends LoansState {
  final List<Loan> loans;

  const LoansLoaded(this.loans);

  @override
  List<Object> get props => [loans];
}

class LoanRequestSuccess extends LoansState {
  final Loan loan;

  const LoanRequestSuccess(this.loan);

  @override
  List<Object> get props => [loan];
}

class LoanDetailsLoaded extends LoansState {
  final Loan loan;
  final List<Repayment> repayments;

  const LoanDetailsLoaded(this.loan, this.repayments);

  @override
  List<Object> get props => [loan, repayments];
}

class LoansError extends LoansState {
  final String message;

  const LoansError(this.message);

  @override
  List<Object> get props => [message];
}
