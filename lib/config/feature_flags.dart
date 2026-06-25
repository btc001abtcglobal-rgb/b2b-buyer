class FeatureFlags {
  // Authentication Features
  static const bool enableBiometricAuth = true;
  static const bool enableSocialLogin = false;
  static const bool enableEmailLogin = true;
  static const bool enablePhoneLogin = true;

  // Product Features
  static const bool enableProductComparison = true;
  static const bool enableProductReviews = true;
  static const bool enableWishlist = true;
  static const bool enableRecentlyViewed = true;

  // Search Features
  static const bool enableAdvancedFilters = true;
  static const bool enableVoiceSearch = false;
  static const bool enableImageSearch = false;
  static const bool enableSavedSearches = true;

  // Chat Features
  static const bool enableChatAttachments = true;
  static const bool enableVoiceMessages = false;
  static const bool enableVideoCall = false;
  static const bool enableChatTranslation = false;

  // Enquiry Features
  static const bool enableBulkRFQ = true;
  static const bool enableEnquiryTemplates = true;
  static const bool enableEnquiryScheduling = false;

  // Analytics Features
  static const bool enableBuyerAnalytics = true;
  static const bool enablePriceTracking = true;
  static const bool enableMarketInsights = false;

  // Notification Features
  static const bool enablePushNotifications = true;
  static const bool enableEmailNotifications = true;
  static const bool enableSMSNotifications = false;
  static const bool enableInAppNotifications = true;

  // Payment Features
  static const bool enableOnlinePayment = false;
  static const bool enableWallet = false;

  // UI Features
  static const bool enableDarkMode = true;
  static const bool enableAnimations = true;
  static const bool enableHapticFeedback = true;

  // Experimental Features
  static const bool enableARProductView = false;
  static const bool enableAIRecommendations = false;
  static const bool enableBlockchain = false;

  // Debug Features
  static const bool enableDebugMode = true;
  static const bool enablePerformanceMonitoring = true;
  static const bool enableCrashReporting = true;
}
