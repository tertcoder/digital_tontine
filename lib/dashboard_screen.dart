import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_colors.dart';
import 'core/widgets/stat_card.dart';
import 'core/widgets/transaction_tile.dart';
import 'core/widgets/loading_indicator.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/groups/presentation/bloc/groups_bloc.dart';
import 'features/savings/presentation/bloc/savings_bloc.dart';
import 'features/loans/presentation/bloc/loans_bloc.dart';
import 'features/loans/domain/entities/loan.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  void _loadDashboardData() {
    // Load data for all features
    context
        .read<GroupsBloc>()
        .add(const GetGroupsRequested(userId: 'user_001'));
    context
        .read<SavingsBloc>()
        .add(const GetSavingsDataRequested(userId: 'user_001'));
    context.read<LoansBloc>().add(const GetLoansRequested(userId: 'user_001'));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticated) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Welcome back,',
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
                  ),
                  Text(
                    state.user.name.split(' ')[0], // First name only
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              );
            }
            return const Text('Dashboard');
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Show notifications
            },
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Search functionality
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _loadDashboardData();
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quick Stats
              Text(
                'Overview',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Stats Grid
              BlocBuilder<GroupsBloc, GroupsState>(
                builder: (context, groupsState) {
                  return BlocBuilder<SavingsBloc, SavingsState>(
                    builder: (context, savingsState) {
                      return BlocBuilder<LoansBloc, LoansState>(
                        builder: (context, loansState) {
                          // Calculate stats from all states
                          final totalGroups = groupsState is GroupsLoaded
                              ? groupsState.groups.length
                              : 0;
                          final totalSavings = savingsState is SavingsLoaded
                              ? savingsState.summary.totalPersonalSavings
                              : 0.0;
                          final activeLoans = loansState is LoansLoaded
                              ? loansState.loans
                                  .where((l) => l.status == LoanStatus.active)
                                  .length
                              : 0;
                          final pendingContributions =
                              savingsState is SavingsLoaded
                                  ? savingsState.summary.pendingContributions
                                  : 0.0;

                          return GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 1.2,
                            children: [
                              StatCard(
                                title: 'Total Savings',
                                amount: totalSavings,
                                icon: Icons.account_balance_wallet,
                                iconColor: AppColors.primary,
                              ),
                              StatCard(
                                title: 'My Groups',
                                subtitle: '$totalGroups',
                                icon: Icons.group,
                                iconColor: AppColors.secondary,
                              ),
                              StatCard(
                                title: 'Active Loans',
                                subtitle: '$activeLoans',
                                icon: Icons.trending_down,
                                iconColor: AppColors.error,
                              ),
                              StatCard(
                                title: 'Pending',
                                amount: pendingContributions,
                                icon: Icons.schedule,
                                iconColor: AppColors.warning,
                              ),
                            ],
                          );
                        },
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 24),

              // Recent Activity
              Text(
                'Recent Activity',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              BlocBuilder<SavingsBloc, SavingsState>(
                builder: (context, state) {
                  if (state is SavingsLoaded &&
                      state.contributions.isNotEmpty) {
                    return Column(
                      children: state.contributions.take(5).map((contribution) {
                        return TransactionTile(
                          title: 'Group Contribution',
                          subtitle: 'Group ID: ${contribution.groupId}',
                          amount: contribution.amount,
                          date: contribution.date,
                          status:
                              contribution.status.toString().split('.').last,
                          leadingIcon: Icons.savings,
                          leadingIconColor: AppColors.success,
                          isCredit: false,
                        );
                      }).toList(),
                    );
                  }

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.receipt_long,
                              size: 48,
                              color: AppColors.textSecondary
                                  .withValues(alpha: 0.5),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No recent activity',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Your recent transactions will appear here',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
