import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../../../core/widgets/transaction_tile.dart';
import '../../../../core/widgets/custom_button.dart';
import '../bloc/savings_bloc.dart';
import 'contribution_screen.dart';
import 'contribution_history_screen.dart';

class SavingsDashboardScreen extends StatefulWidget {
  const SavingsDashboardScreen({super.key});

  @override
  State<SavingsDashboardScreen> createState() => _SavingsDashboardScreenState();
}

class _SavingsDashboardScreenState extends State<SavingsDashboardScreen> {
  @override
  void initState() {
    super.initState();
    _loadSavingsData();
  }

  void _loadSavingsData() {
    context.read<SavingsBloc>().add(
      const GetSavingsDataRequested(userId: 'user_001'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Savings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ContributionHistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const ContributionScreen(),
            ),
          );
          if (result == true) {
            _loadSavingsData();
          }
        },
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Contribute'),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<SavingsBloc>().add(
            const RefreshSavingsRequested(userId: 'user_001'),
          );
        },
        child: BlocConsumer<SavingsBloc, SavingsState>(
          listener: (context, state) {
            if (state is SavingsError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            } else if (state is ContributionSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Contribution of ${state.contribution.amount} BIF successful!'),
                  backgroundColor: AppColors.success,
                ),
              );
              _loadSavingsData(); // Refresh data
            }
          },
          builder: (context, state) {
            if (state is SavingsLoading) {
              return const LoadingIndicator();
            }
            
            if (state is SavingsLoaded) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Overview Cards
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.2,
                      children: [
                        StatCard(
                          title: 'Personal Savings',
                          amount: state.summary.totalPersonalSavings,
                          icon: Icons.account_balance_wallet,
                          iconColor: AppColors.primary,
                        ),
                        StatCard(
                          title: 'Group Savings',
                          amount: state.summary.totalGroupSavings,
                          icon: Icons.groups,
                          iconColor: AppColors.secondary,
                        ),
                        StatCard(
                          title: 'Pending',
                          amount: state.summary.pendingContributions,
                          icon: Icons.schedule,
                          iconColor: AppColors.warning,
                        ),
                        StatCard(
                          title: 'Contributions',
                          subtitle: '${state.summary.totalContributions}',
                          icon: Icons.trending_up,
                          iconColor: AppColors.success,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // Monthly Progress
                    _MonthlyProgressCard(
                      target: state.summary.monthlyTarget,
                      progress: state.summary.monthlyProgress,
                    ),
                    const SizedBox(height: 24),
                    
                    // Recent Contributions
                    Row(
                      children: [
                        Text(
                          'Recent Contributions',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => const ContributionHistoryScreen(),
                              ),
                            );
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    
                    if (state.contributions.isEmpty)
                      const Card(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Center(
                            child: Column(
                              children: [
                                Icon(
                                  Icons.receipt_long,
                                  size: 48,
                                  color: AppColors.textSecondary,
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'No contributions yet',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Make your first contribution to get started',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    else
                      ...state.contributions.take(5).map((contribution) {
                        return TransactionTile(
                          title: 'Group Contribution',
                          subtitle: 'Group ID: ${contribution.groupId}',
                          amount: contribution.amount,
                          date: contribution.date,
                          status: contribution.status.toString().split('.').last,
                          leadingIcon: Icons.savings,
                          leadingIconColor: AppColors.success,
                          isCredit: false, // Contribution is outgoing
                        );
                      }),
                    
                    const SizedBox(height: 100), // Space for FAB
                  ],
                ),
              );
            }
            
            return const Center(
              child: Text('Something went wrong'),
            );
          },
        ),
      ),
    );
  }
}

class _MonthlyProgressCard extends StatelessWidget {
  final double target;
  final double progress;

  const _MonthlyProgressCard({
    required this.target,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percentage = target > 0 ? (progress / target).clamp(0.0, 1.0) : 0.0;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.track_changes,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Monthly Progress',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Progress bar
            LinearProgressIndicator(
              value: percentage,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation<Color>(
                percentage >= 1.0 ? AppColors.success : AppColors.primary,
              ),
            ),
            const SizedBox(height: 12),
            
            // Progress text
            Row(
              children: [
                Text(
                  '${(percentage * 100).toInt()}% Complete',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: percentage >= 1.0 ? AppColors.success : AppColors.primary,
                  ),
                ),
                const Spacer(),
                Text(
                  '${progress.toInt()} / ${target.toInt()} BIF',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
