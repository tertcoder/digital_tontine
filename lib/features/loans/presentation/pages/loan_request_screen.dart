import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/loan.dart';
import '../bloc/loans_bloc.dart';

class LoanRequestScreen extends StatefulWidget {
  const LoanRequestScreen({super.key});

  @override
  State<LoanRequestScreen> createState() => _LoanRequestScreenState();
}

class _LoanRequestScreenState extends State<LoanRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _purposeController = TextEditingController();
  
  String _selectedGroup = 'grp_001';
  String _selectedPurpose = 'Business expansion';
  int _repaymentPeriod = 6; // months
  
  final List<Map<String, dynamic>> _groups = [
    {
      'id': 'grp_001', 
      'name': 'Family Savings Circle', 
      'available': 600000.0,
      'interestRate': 5.0,
    },
    {
      'id': 'grp_002', 
      'name': 'Business Partners Fund', 
      'available': 800000.0,
      'interestRate': 4.0,
    },
    {
      'id': 'grp_003', 
      'name': 'Community Development', 
      'available': 300000.0,
      'interestRate': 6.0,
    },
  ];
  
  final List<String> _purposes = [
    'Business expansion',
    'Medical emergency',
    'Education expenses',
    'Home improvement',
    'Agriculture',
    'Equipment purchase',
    'Other',
  ];
  
  final List<int> _repaymentOptions = [3, 6, 9, 12]; // months

  double get _selectedGroupMaxAmount {
    final group = _groups.firstWhere((g) => g['id'] == _selectedGroup);
    return group['available'] as double;
  }

  double get _selectedGroupInterestRate {
    final group = _groups.firstWhere((g) => g['id'] == _selectedGroup);
    return group['interestRate'] as double;
  }

  double get _totalRepaymentAmount {
    final amount = double.tryParse(_amountController.text) ?? 0;
    return amount * (1 + _selectedGroupInterestRate / 100);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _purposeController.dispose();
    super.dispose();
  }

  void _handleLoanRequest() {
    if (_formKey.currentState!.validate()) {
      final loan = Loan(
        id: '', // Will be generated
        memberId: 'mem_001', // Mock current user member ID
        groupId: _selectedGroup,
        amount: double.parse(_amountController.text),
        interestRate: _selectedGroupInterestRate,
        purpose: _selectedPurpose == 'Other' 
            ? _purposeController.text.trim() 
            : _selectedPurpose,
        requestDate: DateTime.now(),
        status: LoanStatus.pending,
        amountRemaining: _totalRepaymentAmount,
        repaymentPeriodMonths: _repaymentPeriod,
      );

      context.read<LoansBloc>().add(
        RequestLoanRequested(loan: loan),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Loan'),
      ),
      body: BlocConsumer<LoansBloc, LoansState>(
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
                content: const Text('Loan request submitted successfully!'),
                backgroundColor: AppColors.success,
              ),
            );
            Navigator.of(context).pop(true); // Return success
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.request_quote,
                        size: 48,
                        color: AppColors.primary,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Request a Loan',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Get financial support from your group savings',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                
                // Group Selection
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Group *',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedGroup,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.group),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: _groups.map((group) {
                        return DropdownMenuItem(
                          value: group['id'] as String,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(group['name'] as String),
                              Text(
                                'Available: ${(group['available'] as double).toStringAsFixed(0)} BIF • ${group['interestRate']}% interest',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedGroup = value!;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                
                // Loan Amount
                CustomTextField(
                  label: 'Loan Amount (BIF) *',
                  hint: 'Enter requested amount',
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  prefixIcon: const Icon(Icons.attach_money),
                  onChanged: (value) {
                    setState(() {}); // Trigger rebuild to update calculations
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter loan amount';
                    }
                    final amount = double.tryParse(value);
                    if (amount == null) {
                      return 'Please enter a valid amount';
                    }
                    if (amount <= 0) {
                      return 'Amount must be greater than 0';
                    }
                    if (amount > _selectedGroupMaxAmount) {
                      return 'Amount exceeds available limit of ${_selectedGroupMaxAmount.toStringAsFixed(0)} BIF';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 16,
                        color: AppColors.success,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Available to borrow: ${_selectedGroupMaxAmount.toStringAsFixed(0)} BIF',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.success,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                
                // Purpose
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Purpose *',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedPurpose,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.description),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: _purposes.map((purpose) {
                        return DropdownMenuItem(
                          value: purpose,
                          child: Text(purpose),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedPurpose = value!;
                        });
                      },
                    ),
                  ],
                ),
                
                // Custom purpose field
                if (_selectedPurpose == 'Other') ...[
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: 'Describe Purpose *',
                    hint: 'Please describe the purpose of the loan',
                    controller: _purposeController,
                    maxLines: 3,
                    validator: _selectedPurpose == 'Other' 
                        ? Validators.validateRequired 
                        : null,
                  ),
                ],
                const SizedBox(height: 16),
                
                // Repayment Period
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Repayment Period *',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<int>(
                      initialValue: _repaymentPeriod,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.schedule),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: _repaymentOptions.map((months) {
                        return DropdownMenuItem(
                          value: months,
                          child: Text('$months months'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _repaymentPeriod = value!;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                
                // Loan Summary
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Loan Summary',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _SummaryRow(
                        label: 'Loan Amount:',
                        value: '${_amountController.text.isNotEmpty ? _amountController.text : '0'} BIF',
                      ),
                      _SummaryRow(
                        label: 'Interest Rate:',
                        value: '$_selectedGroupInterestRate%',
                      ),
                      _SummaryRow(
                        label: 'Repayment Period:',
                        value: '$_repaymentPeriod months',
                      ),
                      const Divider(),
                      _SummaryRow(
                        label: 'Total to Repay:',
                        value: '${_totalRepaymentAmount.toStringAsFixed(0)} BIF',
                        isTotal: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                
                // Submit Button
                BlocBuilder<LoansBloc, LoansState>(
                  builder: (context, state) {
                    return CustomButton(
                      label: 'Submit Request',
                      onPressed: _handleLoanRequest,
                      isLoading: state is LoansLoading,
                      icon: Icons.send,
                    );
                  },
                ),
                const SizedBox(height: 16),
                
                // Terms
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.warning_amber,
                            color: AppColors.warning,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Important Terms',
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.warning,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '• Loan requests require group administrator approval\n'
                        '• Interest is calculated on the full loan amount\n'
                        '• Late payments may incur additional penalties\n'
                        '• Loan approval depends on group fund availability\n'
                        '• You will be notified once your request is processed',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
        },
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : null,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isTotal ? AppColors.primary : null,
            ),
          ),
        ],
      ),
    );
  }
}
