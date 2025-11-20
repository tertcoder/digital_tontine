part of 'savings_bloc.dart';

abstract class SavingsEvent extends Equatable {
  const SavingsEvent();

  @override
  List<Object> get props => [];
}

class GetSavingsDataRequested extends SavingsEvent {
  final String userId;

  const GetSavingsDataRequested({required this.userId});

  @override
  List<Object> get props => [userId];
}

class MakeContributionRequested extends SavingsEvent {
  final Contribution contribution;

  const MakeContributionRequested({required this.contribution});

  @override
  List<Object> get props => [contribution];
}

class RefreshSavingsRequested extends SavingsEvent {
  final String userId;

  const RefreshSavingsRequested({required this.userId});

  @override
  List<Object> get props => [userId];
}
