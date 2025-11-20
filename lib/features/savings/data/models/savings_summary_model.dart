import '../../domain/entities/savings_summary.dart';

class SavingsSummaryModel extends SavingsSummary {
  const SavingsSummaryModel({
    required super.totalPersonalSavings,
    required super.totalGroupSavings,
    required super.pendingContributions,
    required super.totalContributions,
    required super.monthlyTarget,
    required super.monthlyProgress,
  });

  factory SavingsSummaryModel.fromJson(Map<String, dynamic> json) {
    return SavingsSummaryModel(
      totalPersonalSavings: json['totalPersonalSavings'].toDouble(),
      totalGroupSavings: json['totalGroupSavings'].toDouble(),
      pendingContributions: json['pendingContributions'].toDouble(),
      totalContributions: json['totalContributions'],
      monthlyTarget: json['monthlyTarget'].toDouble(),
      monthlyProgress: json['monthlyProgress'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalPersonalSavings': totalPersonalSavings,
      'totalGroupSavings': totalGroupSavings,
      'pendingContributions': pendingContributions,
      'totalContributions': totalContributions,
      'monthlyTarget': monthlyTarget,
      'monthlyProgress': monthlyProgress,
    };
  }

  factory SavingsSummaryModel.fromEntity(SavingsSummary summary) {
    return SavingsSummaryModel(
      totalPersonalSavings: summary.totalPersonalSavings,
      totalGroupSavings: summary.totalGroupSavings,
      pendingContributions: summary.pendingContributions,
      totalContributions: summary.totalContributions,
      monthlyTarget: summary.monthlyTarget,
      monthlyProgress: summary.monthlyProgress,
    );
  }
}
