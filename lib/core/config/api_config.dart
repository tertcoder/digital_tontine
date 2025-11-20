class ApiConfig {
  // static const String baseUrl = 'http://localhost:3000/api';
  static const String localUrl =
      'http://10.192.62.126:3000/api'; // ip addr show | grep -E "inet.*192\.|inet.*10\.|inet.*172\." | grep -v 127.0.0.1
  static const String onlineUrl =
      'https://digital-tontine-backend.onrender.com/api';

  /// Option 1: Simple command
  /// hostname -I

  /// Option 2: More detailed
  /// ip route get 1.1.1.1 | grep -oP 'src \K\S+'

  /// Option 3: Show all network interfaces
  /// ifconfig | grep "inet " | grep -v 127.0.0.1

  // Auth endpoints
  static const String login = '$onlineUrl/auth/login';
  static const String register = '$onlineUrl/auth/register';
  static const String profile = '$onlineUrl/auth/profile';
  static const String changePassword = '$onlineUrl/auth/change-password';

  // Groups endpoints
  static const String groups = '$onlineUrl/groups';
  static String groupById(String id) => '$onlineUrl/groups/$id';
  static String groupMembers(String id) => '$onlineUrl/groups/$id/members';
  static String removeMember(String groupId, String memberId) =>
      '$onlineUrl/groups/$groupId/members/$memberId';
  static String groupContributions(String id) =>
      '$onlineUrl/groups/$id/contributions';

  // Contributions endpoints
  static const String contributions = '$onlineUrl/contributions';
  static const String contributionsSummary = '$onlineUrl/contributions/summary';
  static String contributionStatus(String id) =>
      '$onlineUrl/contributions/$id/status';

  // Loans endpoints
  static const String loans = '$onlineUrl/loans';
  static const String pendingLoans = '$onlineUrl/loans/pending';
  static String loanById(String id) => '$onlineUrl/loans/$id';
  static String approveLoan(String id) => '$onlineUrl/loans/$id/approve';
  static String loanRepayments(String id) => '$onlineUrl/loans/$id/repayments';

  // Request timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Headers
  static Map<String, String> get defaultHeaders => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  static Map<String, String> authHeaders(String token) => {
        ...defaultHeaders,
        'Authorization': 'Bearer $token',
      };
}
