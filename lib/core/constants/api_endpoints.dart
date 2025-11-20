class ApiEndpoints {
  static const String baseUrl = 'https://api.digitaltontine.com/v1';
  
  // Authentication
  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';
  static const String logout = '$baseUrl/auth/logout';
  static const String refreshToken = '$baseUrl/auth/refresh';
  static const String forgotPassword = '$baseUrl/auth/forgot-password';
  
  // User
  static const String profile = '$baseUrl/user/profile';
  static const String updateProfile = '$baseUrl/user/profile';
  
  // Groups
  static const String groups = '$baseUrl/groups';
  static String groupDetails(String groupId) => '$baseUrl/groups/$groupId';
  static String groupMembers(String groupId) => '$baseUrl/groups/$groupId/members';
  static String groupTransactions(String groupId) => '$baseUrl/groups/$groupId/transactions';
  
  // Savings
  static const String contributions = '$baseUrl/savings/contributions';
  static const String savingsStats = '$baseUrl/savings/stats';
  static String contributionHistory(String memberId) => '$baseUrl/savings/contributions/$memberId';
  
  // Loans
  static const String loans = '$baseUrl/loans';
  static String loanDetails(String loanId) => '$baseUrl/loans/$loanId';
  static const String loanRequests = '$baseUrl/loans/requests';
  static String approveLoan(String loanId) => '$baseUrl/loans/$loanId/approve';
  static String rejectLoan(String loanId) => '$baseUrl/loans/$loanId/reject';
  static String loanRepayments(String loanId) => '$baseUrl/loans/$loanId/repayments';
}
