import 'route_names.dart';

class AppRoutes {
  // Auth routes
  static const String splash = RouteNames.splash;
  static const String languageSelection = RouteNames.languageSelection;
  static const String login = RouteNames.login;
  static const String otpVerification = RouteNames.otpVerification;
  static const String accountType = RouteNames.accountType;
  static const String buyerProfileSetup = RouteNames.buyerProfileSetup;

  // Home routes
  static const String home = RouteNames.home;
  static const String categoryBrowsing = RouteNames.categoryBrowsing;
  static const String subcategoryListing = RouteNames.subcategoryListing;
  static const String trendingProducts = RouteNames.trendingProducts;
  static const String recommendedSellers = RouteNames.recommendedSellers;
  static const String recentSearches = RouteNames.recentSearches;
  static const String savedSearches = RouteNames.savedSearches;

  // Search routes
  static const String searchResults = RouteNames.searchResults;
  static const String advancedFilters = RouteNames.advancedFilters;
  static const String sortOptions = RouteNames.sortOptions;
  static const String locationBasedSearch = RouteNames.locationBasedSearch;
  static const String supplierTypeFilter = RouteNames.supplierTypeFilter;
  static const String priceMoqFilter = RouteNames.priceMoqFilter;

  // Product routes
  static const String productListing = RouteNames.productListing;
  static const String productDetail = RouteNames.productDetail;
  static const String productMedia = RouteNames.productMedia;
  static const String productSpecification = RouteNames.productSpecification;
  static const String relatedProducts = RouteNames.relatedProducts;
  static const String compareProducts = RouteNames.compareProducts;
  static const String addToEnquiry = RouteNames.addToEnquiry;

  // Seller routes
  static const String sellerList = RouteNames.sellerList;
  static const String sellerProfile = RouteNames.sellerProfile;
  static const String sellerCatalog = RouteNames.sellerCatalog;
  static const String sellerCertifications = RouteNames.sellerCertifications;
  static const String sellerReviews = RouteNames.sellerReviews;
  static const String similarSellers = RouteNames.similarSellers;

  // Enquiry routes
  static const String createEnquiry = RouteNames.createEnquiry;
  static const String bulkRfq = RouteNames.bulkRfq;
  static const String enquiryConfirmation = RouteNames.enquiryConfirmation;
  static const String myEnquiries = RouteNames.myEnquiries;
  static const String enquiryDetail = RouteNames.enquiryDetail;
  static const String enquiryTimeline = RouteNames.enquiryTimeline;
  static const String sellerResponses = RouteNames.sellerResponses;
  static const String closeEnquiry = RouteNames.closeEnquiry;

  // Chat routes
  static const String chatInbox = RouteNames.chatInbox;
  static const String sellerChat = RouteNames.sellerChat;
  static const String mediaPreview = RouteNames.mediaPreview;
  static const String productBasedChat = RouteNames.productBasedChat;
  static const String quickMessageTemplates = RouteNames.quickMessageTemplates;
  static const String chatSettings = RouteNames.chatSettings;

  // Favorites routes
  static const String savedProducts = RouteNames.savedProducts;
  static const String savedSellers = RouteNames.savedSellers;
  static const String recentlyViewed = RouteNames.recentlyViewed;
  static const String removeShortlist = RouteNames.removeShortlist;

  // Analytics routes
  static const String enquiryActivity = RouteNames.enquiryActivity;
  static const String responseTime = RouteNames.responseTime;
  static const String priceComparison = RouteNames.priceComparison;
  static const String savedSearchAlerts = RouteNames.savedSearchAlerts;

  // Settings routes
  static const String buyerProfile = RouteNames.buyerProfile;
  static const String editProfile = RouteNames.editProfile;
  static const String changeMobileEmail = RouteNames.changeMobileEmail;
  static const String privacySecurity = RouteNames.privacySecurity;
  static const String helpSupport = RouteNames.helpSupport;
  static const String raiseTicket = RouteNames.raiseTicket;
  static const String faq = RouteNames.faq;
  static const String logoutDeactivate = RouteNames.logoutDeactivate;

  // Error routes
  static const String noInternet = RouteNames.noInternet;
  static const String emptyState = RouteNames.emptyState;
  static const String serverError = RouteNames.serverError;
  static const String appUpdateRequired = RouteNames.appUpdateRequired;
}
