import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/currency_display.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/loan.dart';
import '../bloc/loans_bloc.dart';

class RepaymentScreen extends StatefulWidget {
  final Loan loan;

  const RepaymentScreen({
    super.key,
    required this.loan,
  });

  @override
  State<RepaymentScreen> createState() => _RepaymentScreenState();
}

class _RepaymentScreenState extends State<RepaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  String _selectedPaymentMethod = 'Mobile Money';
  bool _isFullPayment = false;

  final List<String> _paymentMethods = [
    'Mobile Money',
    'Bank Transfer',
    'Cash',
  ];

  @override
  void initState() {
    super.initState();
    // Set minimum payment amount
    _amountController.text = _calculateMinimumPayment().toStringAsFixed(0);
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  double _calculateMinimumPayment() {
    // Minimum payment is 10% of remaining amount or 50,000 BIF, whichever is higher
    final minPercentage = widget.loan.amountRemaining * 0.1;
    return minPercentage > 50000 ? minPercentage : 50000;
  }

  void _handleFullPayment() {
    setState(() {
      _isFullPayment = !_isFullPayment;
      if (_isFullPayment) {
        _amountController.text = widget.loan.amountRemaining.toStringAsFixed(0);
      } else {
        _amountController.text = _calculateMinimumPayment().toStringAsFixed(0);
      }
    });
  }

  void _submitRepayment() {
    if (_formKey.currentState!.validate()) {
      final amount = double.parse(_amountController.text);
      
      // Show confirmation dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Confirm Payment'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Amount: ${CurrencyFormatter.format(amount)} BIF'),
              const SizedBox(height: 8),
              Text('Payment Method: $_selectedPaymentMethod'),
              const SizedBox(height: 8),
              Text('Remaining after payment: ${CurrencyFormatter.format(widget.loan.amountRemaining - amount)} BIF'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // TODO: Implement actual repayment logic with BLoC
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Payment of ${CurrencyFormatter.format(amount)} BIF submitted successfully!'),
                    backgroundColor: AppColors.success,
                  ),
                );
                Navigator.of(context).pop(true); // Return to previous screen
              },
              child: const Text('Confirm'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final minimumPayment = _calculateMinimumPayment();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Make Repayment'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Loan Summary Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Loan Summary',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _SummaryRow(
                        label: 'Original Amount',
                        value: CurrencyFormatter.format(widget.loan.amount),
                      ),
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'Amount Paid',
                        value: CurrencyFormatter.format(widget.loan.amountPaid),
                        valueColor: AppColors.success,
                      ),
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'Amount Remaining',
                        value: CurrencyFormatter.format(widget.loan.amountRemaining),
                        valueColor: AppColors.error,
                      ),
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'Interest Rate',
                        value: '${widget.loan.interestRate}%',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Payment Amount
              Text(
                'Payment Amount',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              
              CustomTextField(
                controller: _amountController,
                label: 'Amount (BIF)',
                hint: 'Enter payment amount',
                keyboardType: TextInputType.number,
                enabled: !_isFullPayment,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null) {
                    return 'Please enter a valid number';
                  }
                  if (amount < minimumPayment) {
                    return 'Minimum payment is ${CurrencyFormatter.format(minimumPayment)} BIF';
                  }
                  if (amount > widget.loan.amountRemaining) {
                    return 'Amount cannot exceed remaining balance';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Full Payment Checkbox
              CheckboxListTile(
                value: _isFullPayment,
                onChanged: (value) => _handleFullPayment(),
                title: const Text('Pay full remaining amount'),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
              ),
              
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Minimum payment: ${CurrencyFormatter.format(minimumPayment)} BIF',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Payment Method
              Text(
                'Payment Method',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              
              ..._paymentMethods.map((method) {
                return RadioListTile<String>(
                  value: method,
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value) {
                    setState(() {
                      _selectedPaymentMethod = value!;
                    });
                  },
                  title: Text(method),
                  contentPadding: EdgeInsets.zero,
                );
              }),
              
              const SizedBox(height: 32),

              // Submit Button
              CustomButton(
                label: 'Submit Payment',
                onPressed: _submitRepayment,
                type: ButtonType.primary,
                icon: Icons.payment,
                isFullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
