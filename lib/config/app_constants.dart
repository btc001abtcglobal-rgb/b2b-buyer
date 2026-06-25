class AppConstants {
  // App Info
  static const String appName = 'B2B Buyer';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // Storage Keys
  static const String keyAccessToken = 'access_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyUserId = 'user_id';
  static const String keyUserData = 'user_data';
  static const String keyLanguage = 'language';
  static const String keyThemeMode = 'theme_mode';
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyRecentSearches = 'recent_searches';
  static const String keySavedSearches = 'saved_searches';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Timeouts
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  static const int sendTimeout = 30000; // 30 seconds

  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 32;
  static const int otpLength = 6;
  static const int otpResendTime = 60; // seconds

  // File Upload
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const int maxVideoSize = 50 * 1024 * 1024; // 50MB
  static const int maxDocumentSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedImageFormats = [
    'jpg',
    'jpeg',
    'png',
    'webp',
  ];
  static const List<String> allowedVideoFormats = ['mp4', 'mov', 'avi'];
  static const List<String> allowedDocumentFormats = [
    'pdf',
    'doc',
    'docx',
    'xls',
    'xlsx',
  ];

  // Search
  static const int maxRecentSearches = 10;
  static const int searchDebounceMilliseconds = 500;

  // Chat
  static const int maxMessageLength = 1000;
  static const int chatPageSize = 50;

  // Enquiry
  static const int minEnquiryQuantity = 1;
  static const int maxEnquiryQuantity = 1000000;

  // Rating
  static const double minRating = 1.0;
  static const double maxRating = 5.0;

  // Currency
  static const String defaultCurrency = 'INR';
  static const String currencySymbol = '₹';

  // Date Formats
  static const String dateFormat = 'dd MMM yyyy';
  static const String timeFormat = 'hh:mm a';
  static const String dateTimeFormat = 'dd MMM yyyy, hh:mm a';

  // Error Messages
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorNetwork =
      'No internet connection. Please check your network.';
  static const String errorTimeout = 'Request timeout. Please try again.';
  static const String errorUnauthorized =
      'Session expired. Please login again.';
  static const String errorServerError =
      'Server error. Please try again later.';

  // Success Messages
  static const String successGeneric = 'Operation completed successfully.';
  static const String successSaved = 'Saved successfully.';
  static const String successDeleted = 'Deleted successfully.';
  static const String successUpdated = 'Updated successfully.';
}
