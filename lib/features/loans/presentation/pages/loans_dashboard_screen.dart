import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../bloc/loans_bloc.dart';
import '../widgets/loan_card.dart';
import 'loan_request_screen.dart';
import 'loan_details_screen.dart';
import 'repayment_screen.dart';
import '../../domain/entities/loan.dart';

class LoansDashboardScreen extends StatefulWidget {
  const LoansDashboardScreen({super.key});

  @override
  State<LoansDashboardScreen> createState() => _LoansDashboardScreenState();
}

class _LoansDashboardScreenState extends State<LoansDashboardScreen> {
  @override
  void initState() {
    super.initState();
    _loadLoans();
  }

  void _loadLoans() {
    context.read<LoansBloc>().add(
      const GetLoansRequested(userId: 'user_001'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loans'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // TODO: Navigate to loan history
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const LoanRequestScreen(),
            ),
          );
          if (result == true) {
            _loadLoans();
          }
        },
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.request_quote),
        label: const Text('Request Loan'),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<LoansBloc>().add(
            const RefreshLoansRequested(userId: 'user_001'),
          );
        },
        child: BlocConsumer<LoansBloc, LoansState>(
          listener: (context, state) {
            if (state is LoansError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            } else if (state is LoanRequestSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Loan request for ${state.loan.amount} BIF submitted successfully!'),
                  backgroundColor: AppColors.success,
                ),
              );
              _loadLoans(); // Refresh data
            }
          },
          builder: (context, state) {
            if (state is LoansLoading) {
              return const LoadingIndicator();
            }
            
            if (state is LoansLoaded) {
              // Calculate summary data
              final activeLoans = state.loans.where((loan) => 
                  loan.status == LoanStatus.active).toList();
              final totalBorrowed = activeLoans.fold<double>(
                  0, (sum, loan) => sum + loan.amount);
              final totalRemaining = activeLoans.fold<double>(
                  0, (sum, loan) => sum + loan.amountRemaining);
              final pendingLoans = state.loans.where((loan) => 
                  loan.status == LoanStatus.pending).length;
              
              // Mock available to borrow (based on group contribution history)
              const availableToBorrow = 750000.0;
              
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
                          title: 'Active Loans',
                          amount: totalBorrowed,
                          icon: Icons.trending_down,
                          iconColor: AppColors.error,
                        ),
                        StatCard(
                          title: 'Remaining',
                          amount: totalRemaining,
                          icon: Icons.schedule,
                          iconColor: AppColors.warning,
                        ),
                        StatCard(
                          title: 'Available to Borrow',
                          amount: availableToBorrow,
                          icon: Icons.account_balance_wallet,
                          iconColor: AppColors.success,
                        ),
                        StatCard(
                          title: 'Pending Requests',
                          subtitle: '$pendingLoans',
                          icon: Icons.pending,
                          iconColor: AppColors.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // Quick Actions
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            label: 'Request Loan',
                            onPressed: () async {
                              final result = await Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const LoanRequestScreen(),
                                ),
                              );
                              if (result == true) {
                                _loadLoans();
                              }
                            },
                            type: ButtonType.primary,
                            icon: Icons.add,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: CustomButton(
                            label: 'Make Payment',
                            onPressed: activeLoans.isNotEmpty ? () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => RepaymentScreen(loan: activeLoans.first),
                                ),
                              );
                            } : null,
                            type: ButtonType.outline,
                            icon: Icons.payment,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // Loans List
                    Row(
                      children: [
                        Text(
                          'My Loans',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        if (state.loans.isNotEmpty)
                          TextButton(
                            onPressed: () {
                              // TODO: Navigate to all loans
                            },
                            child: const Text('View All'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    
                    if (state.loans.isEmpty)
                      EmptyState(
                        icon: Icons.request_quote,
                        title: 'No Loans Yet',
                        subtitle: 'Request your first loan to get started',
                        actionText: 'Request Loan',
                        onAction: () async {
                          final result = await Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const LoanRequestScreen(),
                            ),
                          );
                          if (result == true) {
                            _loadLoans();
                          }
                        },
                      )
                    else
                      ...state.loans.map((loan) {
                        return LoanCard(
                          loan: loan,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => LoanDetailsScreen(loan: loan),
                              ),
                            );
                          },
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
