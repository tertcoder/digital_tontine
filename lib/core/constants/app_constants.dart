class AppConstants {
  // Animation Durations
  static const int shortAnimationDuration = 200;
  static const int mediumAnimationDuration = 300;
  static const int longAnimationDuration = 500;
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultBorderRadius = 12.0;
  static const double cardElevation = 2.0;
  
  // Text Sizes
  static const double headingFontSize = 24.0;
  static const double subheadingFontSize = 18.0;
  static const double bodyFontSize = 16.0;
  static const double captionFontSize = 14.0;
  static const double smallFontSize = 12.0;
  
  // Currency Format
  static const String currencySymbol = 'BIF';
  static const String currencyFormat = '#,##0';
  static const String compactCurrencyFormat = '#,##0.0#M';
  
  // Date Formats
  static const String dateFormat = 'dd MMM yyyy';
  static const String dateTimeFormat = 'dd MMM yyyy HH:mm';
  static const String timeFormat = 'HH:mm';
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 50;
  static const int maxNameLength = 50;
  static const int maxDescriptionLength = 500;
  
  // Mock Delays (in milliseconds)
  static const int mockApiDelay = 1500;
  static const int shortMockDelay = 500;
  
  // Payment Methods
  static const List<String> paymentMethods = [
    'Mobile Money',
    'Bank Transfer',
    'Cash',
    'Digital Wallet'
  ];
  
  // Contribution Frequencies
  static const List<String> contributionFrequencies = [
    'Weekly',
    'Monthly',
    'Quarterly'
  ];
  
  // Loan Purposes
  static const List<String> loanPurposes = [
    'Business expansion',
    'Emergency medical',
    'Education fees',
    'Home improvement',
    'Agricultural investment',
    'Equipment purchase',
    'Other'
  ];
}
