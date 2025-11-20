part of 'savings_bloc.dart';

abstract class SavingsState extends Equatable {
  const SavingsState();

  @override
  List<Object> get props => [];
}

class SavingsInitial extends SavingsState {}

class SavingsLoading extends SavingsState {}

class SavingsLoaded extends SavingsState {
  final SavingsSummary summary;
  final List<Contribution> contributions;

  const SavingsLoaded(this.summary, this.contributions);

  @override
  List<Object> get props => [summary, contributions];
}

class ContributionSuccess extends SavingsState {
  final Contribution contribution;

  const ContributionSuccess(this.contribution);

  @override
  List<Object> get props => [contribution];
}

class SavingsError extends SavingsState {
  final String message;

  const SavingsError(this.message);

  @override
  List<Object> get props => [message];
}
