import '../models/loan_model.dart';
import '../models/repayment_model.dart';
import '../../domain/entities/loan.dart';

abstract class LoansLocalDataSource {
  Future<List<LoanModel>> getLoans(String userId);
  Future<LoanModel> getLoanById(String loanId);
  Future<LoanModel> requestLoan(LoanModel loan);
  Future<LoanModel> approveLoan(String loanId, bool approved, String? reason);
  Future<RepaymentModel> makeRepayment(RepaymentModel repayment);
  Future<List<RepaymentModel>> getLoanRepayments(String loanId);
  Future<List<LoanModel>> getPendingLoans(String adminUserId);
}

class LoansLocalDataSourceImpl implements LoansLocalDataSource {
  // Mock data storage
  static final List<LoanModel> _loans = [
    LoanModel(
      id: 'loan_001',
      memberId: 'mem_001',
      groupId: 'grp_001',
      amount: 500000,
      interestRate: 5.0,
      purpose: 'Business expansion',
      requestDate: DateTime(2024, 10, 1),
      approvalDate: DateTime(2024, 10, 3),
      dueDate: DateTime(2025, 4, 1),
      status: LoanStatus.active,
      amountPaid: 150000,
      amountRemaining: 375000, // Including interest
      repaymentPeriodMonths: 6,
    ),
    LoanModel(
      id: 'loan_002',
      memberId: 'mem_001',
      groupId: 'grp_002',
      amount: 300000,
      interestRate: 4.0,
      purpose: 'Medical emergency',
      requestDate: DateTime(2024, 11, 10),
      status: LoanStatus.pending,
      amountPaid: 0,
      amountRemaining: 312000, // Including interest
      repaymentPeriodMonths: 4,
    ),
    LoanModel(
      id: 'loan_003',
      memberId: 'mem_002',
      groupId: 'grp_001',
      amount: 200000,
      interestRate: 5.0,
      purpose: 'Education expenses',
      requestDate: DateTime(2024, 9, 15),
      approvalDate: DateTime(2024, 9, 17),
      dueDate: DateTime(2025, 3, 15),
      status: LoanStatus.active,
      amountPaid: 210000,
      amountRemaining: 0,
      repaymentPeriodMonths: 6,
    ),
  ];

  static final List<RepaymentModel> _repayments = [
    RepaymentModel(
      id: 'rep_001',
      loanId: 'loan_001',
      amount: 75000,
      date: DateTime(2024, 11, 1),
      paymentMethod: 'Mobile Money',
      transactionId: 'TXN_REP_001',
      notes: 'Monthly repayment',
    ),
    RepaymentModel(
      id: 'rep_002',
      loanId: 'loan_001',
      amount: 75000,
      date: DateTime(2024, 10, 1),
      paymentMethod: 'Mobile Money',
      transactionId: 'TXN_REP_002',
      notes: 'Monthly repayment',
    ),
    RepaymentModel(
      id: 'rep_003',
      loanId: 'loan_003',
      amount: 210000,
      date: DateTime(2025, 2, 1),
      paymentMethod: 'Bank Transfer',
      transactionId: 'TXN_REP_003',
      notes: 'Full repayment',
    ),
  ];

  @override
  Future<List<LoanModel>> getLoans(String userId) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Filter loans for current user (based on member IDs)
    final userMemberIds = ['mem_001', 'mem_003', 'mem_004']; // Mock user memberships
    
    final userLoans = _loans.where((loan) => 
        userMemberIds.contains(loan.memberId)
    ).toList();
    
    // Sort by request date (newest first)
    userLoans.sort((a, b) => b.requestDate.compareTo(a.requestDate));
    
    return userLoans;
  }

  @override
  Future<LoanModel> getLoanById(String loanId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final loan = _loans.firstWhere(
      (loan) => loan.id == loanId,
      orElse: () => throw Exception('Loan not found'),
    );
    
    return loan;
  }

  @override
  Future<LoanModel> requestLoan(LoanModel loan) async {
    await Future.delayed(const Duration(seconds: 1));
    
    final newLoan = LoanModel(
      id: 'loan_${DateTime.now().millisecondsSinceEpoch}',
      memberId: loan.memberId,
      groupId: loan.groupId,
      amount: loan.amount,
      interestRate: loan.interestRate,
      purpose: loan.purpose,
      requestDate: DateTime.now(),
      status: LoanStatus.pending,
      amountPaid: 0,
      amountRemaining: loan.amount * (1 + loan.interestRate / 100),
      repaymentPeriodMonths: loan.repaymentPeriodMonths,
    );
    
    _loans.add(newLoan);
    return newLoan;
  }

  @override
  Future<LoanModel> approveLoan(String loanId, bool approved, String? reason) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final loanIndex = _loans.indexWhere((loan) => loan.id == loanId);
    if (loanIndex == -1) {
      throw Exception('Loan not found');
    }
    
    final loan = _loans[loanIndex];
    final updatedLoan = LoanModel(
      id: loan.id,
      memberId: loan.memberId,
      groupId: loan.groupId,
      amount: loan.amount,
      interestRate: loan.interestRate,
      purpose: loan.purpose,
      requestDate: loan.requestDate,
      approvalDate: approved ? DateTime.now() : null,
      dueDate: approved ? DateTime.now().add(Duration(days: loan.repaymentPeriodMonths * 30)) : null,
      status: approved ? LoanStatus.active : LoanStatus.rejected,
      amountPaid: loan.amountPaid,
      amountRemaining: loan.amountRemaining,
      rejectionReason: approved ? null : reason,
      repaymentPeriodMonths: loan.repaymentPeriodMonths,
    );
    
    _loans[loanIndex] = updatedLoan;
    return updatedLoan;
  }

  @override
  Future<RepaymentModel> makeRepayment(RepaymentModel repayment) async {
    await Future.delayed(const Duration(seconds: 2));
    
    // Find the loan to update
    final loanIndex = _loans.indexWhere((loan) => loan.id == repayment.loanId);
    if (loanIndex == -1) {
      throw Exception('Loan not found');
    }
    
    final loan = _loans[loanIndex];
    
    // Create new repayment
    final newRepayment = RepaymentModel(
      id: 'rep_${DateTime.now().millisecondsSinceEpoch}',
      loanId: repayment.loanId,
      amount: repayment.amount,
      date: repayment.date,
      paymentMethod: repayment.paymentMethod,
      transactionId: 'TXN_${DateTime.now().millisecondsSinceEpoch}',
      notes: repayment.notes,
    );
    
    _repayments.add(newRepayment);
    
    // Update loan
    final newAmountPaid = loan.amountPaid + repayment.amount;
    final newAmountRemaining = loan.amountRemaining - repayment.amount;
    
    final updatedLoan = LoanModel(
      id: loan.id,
      memberId: loan.memberId,
      groupId: loan.groupId,
      amount: loan.amount,
      interestRate: loan.interestRate,
      purpose: loan.purpose,
      requestDate: loan.requestDate,
      approvalDate: loan.approvalDate,
      dueDate: loan.dueDate,
      status: newAmountRemaining <= 0 ? LoanStatus.completed : loan.status,
      amountPaid: newAmountPaid,
      amountRemaining: newAmountRemaining > 0 ? newAmountRemaining : 0,
      rejectionReason: loan.rejectionReason,
      repaymentPeriodMonths: loan.repaymentPeriodMonths,
    );
    
    _loans[loanIndex] = updatedLoan;
    
    return newRepayment;
  }

  @override
  Future<List<RepaymentModel>> getLoanRepayments(String loanId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    
    final loanRepayments = _repayments.where(
      (repayment) => repayment.loanId == loanId,
    ).toList();
    
    // Sort by date (newest first)
    loanRepayments.sort((a, b) => b.date.compareTo(a.date));
    
    return loanRepayments;
  }

  @override
  Future<List<LoanModel>> getPendingLoans(String adminUserId) async {
    await Future.delayed(const Duration(milliseconds: 700));
    
    // Mock: Get pending loans for groups where user is admin
    final pendingLoans = _loans.where((loan) => 
        loan.status == LoanStatus.pending
    ).toList();
    
    // Sort by request date (oldest first for admin review)
    pendingLoans.sort((a, b) => a.requestDate.compareTo(b.requestDate));
    
    return pendingLoans;
  }
}
