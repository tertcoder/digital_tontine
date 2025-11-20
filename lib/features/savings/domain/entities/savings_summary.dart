import 'package:equatable/equatable.dart';

class SavingsSummary extends Equatable {
  final double totalPersonalSavings;
  final double totalGroupSavings;
  final double pendingContributions;
  final int totalContributions;
  final double monthlyTarget;
  final double monthlyProgress;

  const SavingsSummary({
    required this.totalPersonalSavings,
    required this.totalGroupSavings,
    required this.pendingContributions,
    required this.totalContributions,
    required this.monthlyTarget,
    required this.monthlyProgress,
  });

  @override
  List<Object> get props => [
        totalPersonalSavings,
        totalGroupSavings,
        pendingContributions,
        totalContributions,
        monthlyTarget,
        monthlyProgress,
      ];
}
