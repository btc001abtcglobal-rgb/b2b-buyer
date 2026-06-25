class ApiEndpoints {
  // Auth endpoints
  static const String login = '/auth/login';
  static const String verifyOtp = '/auth/verify-otp';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  // Buyer endpoints
  static const String buyerProfile = '/buyer/profile';
  static const String updateBuyerProfile = '/buyer/profile/update';
  static const String buyerPreferences = '/buyer/preferences';

  // Category endpoints
  static const String categories = '/categories';
  static const String categoryById = '/categories/{id}';
  static const String subcategories = '/categories/{id}/subcategories';
  static const String trendingCategories = '/categories/trending';

  // Product endpoints
  static const String products = '/products';
  static const String productById = '/products/{id}';
  static const String productSearch = '/products/search';
  static const String trendingProducts = '/products/trending';
  static const String recommendedProducts = '/products/recommended';
  static const String relatedProducts = '/products/{id}/related';
  static const String compareProducts = '/products/compare';
  static const String saveProduct = '/products/{id}/save';
  static const String unsaveProduct = '/products/{id}/unsave';
  static const String savedProducts = '/products/saved';

  // Seller endpoints
  static const String sellers = '/sellers';
  static const String sellerById = '/sellers/{id}';
  static const String sellerCatalog = '/sellers/{id}/catalog';
  static const String sellerReviews = '/sellers/{id}/reviews';
  static const String sellerCertifications = '/sellers/{id}/certifications';
  static const String recommendedSellers = '/sellers/recommended';
  static const String similarSellers = '/sellers/{id}/similar';
  static const String saveSeller = '/sellers/{id}/save';
  static const String unsaveSeller = '/sellers/{id}/unsave';
  static const String savedSellers = '/sellers/saved';

  // Enquiry endpoints
  static const String enquiries = '/enquiries';
  static const String createEnquiry = '/enquiries/create';
  static const String enquiryById = '/enquiries/{id}';
  static const String updateEnquiry = '/enquiries/{id}/update';
  static const String closeEnquiry = '/enquiries/{id}/close';
  static const String enquiryResponses = '/enquiries/{id}/responses';
  static const String bulkRfq = '/enquiries/bulk-rfq';

  // Chat endpoints
  static const String chatRooms = '/chat/rooms';
  static const String chatRoomById = '/chat/rooms/{id}';
  static const String sendMessage = '/chat/rooms/{id}/messages';
  static const String chatMessages = '/chat/rooms/{id}/messages';
  static const String markAsRead = '/chat/rooms/{id}/mark-read';

  // Notification endpoints
  static const String notifications = '/notifications';
  static const String notificationById = '/notifications/{id}';
  static const String markNotificationRead = '/notifications/{id}/read';
  static const String markAllNotificationsRead = '/notifications/read-all';
  static const String notificationSettings = '/notifications/settings';

  // Analytics endpoints
  static const String buyerAnalytics = '/analytics/buyer';
  static const String enquiryActivity = '/analytics/enquiry-activity';
  static const String responseTime = '/analytics/response-time';
  static const String priceComparison = '/analytics/price-comparison';

  // Search endpoints
  static const String search = '/search';
  static const String recentSearches = '/search/recent';
  static const String savedSearches = '/search/saved';
  static const String saveSearch = '/search/save';
  static const String deleteSearch = '/search/{id}/delete';

  // Utility method to replace path parameters
  static String replacePathParams(String endpoint, Map<String, String> params) {
    String result = endpoint;
    params.forEach((key, value) {
      result = result.replaceAll('{$key}', value);
    });
    return result;
  }
}
