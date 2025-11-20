class AppConfig {
  static const String appName = 'Digital Tontine';
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';
  
  // Mock API Configuration
  static const String baseUrl = 'https://api.digitaltontine.com';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // App Configuration
  static const String defaultCurrency = 'BIF';
  static const String defaultLocale = 'en_US';
  static const int maxLoginAttempts = 3;
  static const int sessionTimeout = 3600; // 1 hour in seconds
  
  // Loan Configuration
  static const double defaultInterestRate = 5.0;
  static const int maxLoanTermMonths = 12;
  static const double maxLoanToSavingsRatio = 0.8;
  
  // Group Configuration
  static const int maxGroupMembers = 50;
  static const int minContributionAmount = 1000; // BIF
}
