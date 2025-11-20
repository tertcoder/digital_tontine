import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/contribution.dart';
import '../../domain/entities/savings_summary.dart';
import '../../domain/usecases/get_contributions_usecase.dart';
import '../../domain/usecases/get_savings_summary_usecase.dart';
import '../../domain/usecases/make_contribution_usecase.dart';

part 'savings_event.dart';
part 'savings_state.dart';

class SavingsBloc extends Bloc<SavingsEvent, SavingsState> {
  final GetContributionsUsecase getContributionsUsecase;
  final GetSavingsSummaryUsecase getSavingsSummaryUsecase;
  final MakeContributionUsecase makeContributionUsecase;

  SavingsBloc({
    required this.getContributionsUsecase,
    required this.getSavingsSummaryUsecase,
    required this.makeContributionUsecase,
  }) : super(SavingsInitial()) {
    on<GetSavingsDataRequested>(_onGetSavingsDataRequested);
    on<MakeContributionRequested>(_onMakeContributionRequested);
    on<RefreshSavingsRequested>(_onRefreshSavingsRequested);
  }

  Future<void> _onGetSavingsDataRequested(
    GetSavingsDataRequested event,
    Emitter<SavingsState> emit,
  ) async {
    emit(SavingsLoading());

    // Get contributions first
    final contributionsResult = await getContributionsUsecase(
      GetContributionsParams(userId: event.userId),
    );

    if (contributionsResult.isLeft()) {
      emit(SavingsError(contributionsResult.fold((l) => l.message, (r) => '')));
      return;
    }

    final contributions =
        contributionsResult.fold((l) => <Contribution>[], (r) => r);

    // Get savings summary
    final summaryResult = await getSavingsSummaryUsecase(
      GetSavingsSummaryParams(userId: event.userId),
    );

    summaryResult.fold(
      (failure) => emit(SavingsError(failure.message)),
      (summary) => emit(SavingsLoaded(summary, contributions)),
    );
  }

  Future<void> _onMakeContributionRequested(
    MakeContributionRequested event,
    Emitter<SavingsState> emit,
  ) async {
    emit(SavingsLoading());

    final result = await makeContributionUsecase(
      MakeContributionParams(contribution: event.contribution),
    );

    result.fold(
      (failure) => emit(SavingsError(failure.message)),
      (contribution) => emit(ContributionSuccess(contribution)),
    );
  }

  Future<void> _onRefreshSavingsRequested(
    RefreshSavingsRequested event,
    Emitter<SavingsState> emit,
  ) async {
    // Re-fetch data without showing loading state
    final contributionsResult = await getContributionsUsecase(
      GetContributionsParams(userId: event.userId),
    );

    if (contributionsResult.isLeft()) {
      emit(SavingsError(contributionsResult.fold((l) => l.message, (r) => '')));
      return;
    }

    final contributions =
        contributionsResult.fold((l) => <Contribution>[], (r) => r);

    // Get savings summary
    final summaryResult = await getSavingsSummaryUsecase(
      GetSavingsSummaryParams(userId: event.userId),
    );

    summaryResult.fold(
      (failure) => emit(SavingsError(failure.message)),
      (summary) => emit(SavingsLoaded(summary, contributions)),
    );
  }
}
