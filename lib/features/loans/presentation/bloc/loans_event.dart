part of 'loans_bloc.dart';

abstract class LoansEvent extends Equatable {
  const LoansEvent();

  @override
  List<Object> get props => [];
}

class GetLoansRequested extends LoansEvent {
  final String userId;

  const GetLoansRequested({required this.userId});

  @override
  List<Object> get props => [userId];
}

class RequestLoanRequested extends LoansEvent {
  final Loan loan;

  const RequestLoanRequested({required this.loan});

  @override
  List<Object> get props => [loan];
}

class LoanSelected extends LoansEvent {
  final Loan loan;

  const LoanSelected({required this.loan});

  @override
  List<Object> get props => [loan];
}

class RefreshLoansRequested extends LoansEvent {
  final String userId;

  const RefreshLoansRequested({required this.userId});

  @override
  List<Object> get props => [userId];
}
