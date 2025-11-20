import '../models/contribution_model.dart';
import '../models/savings_summary_model.dart';
import '../../domain/entities/contribution.dart';

abstract class SavingsLocalDataSource {
  Future<SavingsSummaryModel> getSavingsSummary(String userId);
  Future<List<ContributionModel>> getContributions(String userId);
  Future<ContributionModel> makeContribution(ContributionModel contribution);
  Future<List<ContributionModel>> getGroupContributions(String groupId);
}

class SavingsLocalDataSourceImpl implements SavingsLocalDataSource {
  // Mock data storage
  static final List<ContributionModel> _contributions = [
    ContributionModel(
      id: 'cont_001',
      memberId: 'mem_001',
      groupId: 'grp_001',
      amount: 50000,
      date: DateTime(2024, 11, 1),
      status: ContributionStatus.completed,
      paymentMethod: 'Mobile Money',
      notes: 'November contribution',
      transactionId: 'TXN_001',
    ),
    ContributionModel(
      id: 'cont_002',
      memberId: 'mem_003',
      groupId: 'grp_002',
      amount: 100000,
      date: DateTime(2024, 11, 15),
      status: ContributionStatus.completed,
      paymentMethod: 'Bank Transfer',
      notes: 'Weekly contribution',
      transactionId: 'TXN_002',
    ),
    ContributionModel(
      id: 'cont_003',
      memberId: 'mem_004',
      groupId: 'grp_003',
      amount: 25000,
      date: DateTime(2024, 10, 30),
      status: ContributionStatus.completed,
      paymentMethod: 'Cash',
      notes: 'October contribution',
      transactionId: 'TXN_003',
    ),
    ContributionModel(
      id: 'cont_004',
      memberId: 'mem_001',
      groupId: 'grp_001',
      amount: 50000,
      date: DateTime(2024, 12, 1),
      status: ContributionStatus.pending,
      paymentMethod: 'Mobile Money',
      notes: 'December contribution',
    ),
    ContributionModel(
      id: 'cont_005',
      memberId: 'mem_003',
      groupId: 'grp_002',
      amount: 100000,
      date: DateTime(2024, 11, 22),
      status: ContributionStatus.completed,
      paymentMethod: 'Mobile Money',
      notes: 'Weekly contribution',
      transactionId: 'TXN_005',
    ),
  ];

  @override
  Future<SavingsSummaryModel> getSavingsSummary(String userId) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Calculate summary based on user's contributions
    final userContributions = _contributions.where(
      (contribution) => contribution.memberId.contains(userId) || 
                        contribution.memberId == 'mem_001' || // Mock current user
                        contribution.memberId == 'mem_003' ||
                        contribution.memberId == 'mem_004'
    ).toList();
    
    final completedContributions = userContributions
        .where((c) => c.status == ContributionStatus.completed)
        .toList();
    
    final totalPersonal = completedContributions
        .fold<double>(0, (sum, contribution) => sum + contribution.amount);
    
    final pendingAmount = userContributions
        .where((c) => c.status == ContributionStatus.pending)
        .fold<double>(0, (sum, contribution) => sum + contribution.amount);
    
    // Mock group savings total
    const totalGroupSavings = 9500000.0; // Sum from all groups
    
    // Mock monthly target (sum of all group contributions)
    const monthlyTarget = 175000.0; // 50k + 100k + 25k from different groups
    
    // Calculate current month progress
    final currentMonth = DateTime.now().month;
    final currentMonthContributions = completedContributions
        .where((c) => c.date.month == currentMonth)
        .fold<double>(0, (sum, contribution) => sum + contribution.amount);
    
    return SavingsSummaryModel(
      totalPersonalSavings: totalPersonal,
      totalGroupSavings: totalGroupSavings,
      pendingContributions: pendingAmount,
      totalContributions: completedContributions.length,
      monthlyTarget: monthlyTarget,
      monthlyProgress: currentMonthContributions,
    );
  }

  @override
  Future<List<ContributionModel>> getContributions(String userId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    
    // Filter contributions for current user (mock user_001)
    final userContributions = _contributions.where(
      (contribution) => contribution.memberId == 'mem_001' ||
                        contribution.memberId == 'mem_003' ||
                        contribution.memberId == 'mem_004'
    ).toList();
    
    // Sort by date (newest first)
    userContributions.sort((a, b) => b.date.compareTo(a.date));
    
    return userContributions;
  }

  @override
  Future<ContributionModel> makeContribution(ContributionModel contribution) async {
    await Future.delayed(const Duration(seconds: 2));
    
    // Simulate success/failure
    final isSuccess = DateTime.now().millisecond % 10 != 0; // 90% success rate
    
    final newContribution = ContributionModel(
      id: 'cont_${DateTime.now().millisecondsSinceEpoch}',
      memberId: contribution.memberId,
      groupId: contribution.groupId,
      amount: contribution.amount,
      date: contribution.date,
      status: isSuccess ? ContributionStatus.completed : ContributionStatus.failed,
      paymentMethod: contribution.paymentMethod,
      notes: contribution.notes,
      transactionId: isSuccess ? 'TXN_${DateTime.now().millisecondsSinceEpoch}' : null,
    );
    
    if (isSuccess) {
      _contributions.add(newContribution);
    } else {
      throw Exception('Payment failed. Please try again.');
    }
    
    return newContribution;
  }

  @override
  Future<List<ContributionModel>> getGroupContributions(String groupId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final groupContributions = _contributions
        .where((contribution) => contribution.groupId == groupId)
        .toList();
    
    // Sort by date (newest first)
    groupContributions.sort((a, b) => b.date.compareTo(a.date));
    
    return groupContributions;
  }
}
