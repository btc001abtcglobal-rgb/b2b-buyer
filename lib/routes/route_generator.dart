import 'package:flutter/material.dart';
import 'route_names.dart';
import '../presentation/auth/screens/splash_screen.dart';
import '../presentation/auth/screens/language_selection_screen.dart';
import '../presentation/auth/screens/login_screen.dart';
import '../presentation/auth/screens/registration_screen.dart';
import '../presentation/auth/screens/otp_verification_screen.dart';
import '../presentation/auth/screens/forgot_password_screen.dart';
import '../presentation/auth/screens/reset_password_screen.dart';
import '../presentation/auth/screens/account_type_screen.dart';
import '../presentation/auth/screens/buyer_profile_setup_screen.dart';
import '../presentation/home/screens/buyer_home_dashboard.dart';
import '../presentation/home/screens/category_browsing_screen.dart';
import '../presentation/home/screens/subcategory_listing_screen.dart';
import '../presentation/home/screens/trending_products_screen.dart';
import '../presentation/home/screens/recommended_sellers_screen.dart';
import '../presentation/search/screens/search_results_screen.dart';
import '../presentation/search/screens/advanced_filters_screen.dart';
import '../presentation/search/screens/location_based_search_screen.dart';
import '../presentation/search/screens/price_moq_filter_screen.dart';
import '../presentation/product/screens/product_detail_screen.dart';
import '../presentation/product/screens/product_listing_screen.dart';
import '../presentation/product/screens/product_media_screen.dart';
import '../presentation/product/screens/product_specification_screen.dart';
import '../presentation/product/screens/related_products_screen.dart';
import '../presentation/product/screens/compare_products_screen.dart';
import '../presentation/product/screens/add_to_enquiry_screen.dart';
import 'package:b2b_buyer/presentation/seller/screens/seller_list_screen.dart';
import 'package:b2b_buyer/presentation/seller/screens/seller_profile_screen.dart';
import 'package:b2b_buyer/presentation/seller/screens/seller_catalog_screen.dart';
import 'package:b2b_buyer/presentation/seller/screens/seller_certifications_screen.dart';
import 'package:b2b_buyer/presentation/seller/screens/seller_reviews_screen.dart';
import 'package:b2b_buyer/presentation/seller/screens/similar_sellers_screen.dart';
import 'package:b2b_buyer/presentation/order/screens/my_orders_screen.dart';
import 'package:b2b_buyer/presentation/order/screens/order_history_screen.dart';
import 'package:b2b_buyer/presentation/enquiry/screens/my_enquiries_screen.dart';
import 'package:b2b_buyer/presentation/enquiry/screens/create_enquiry_screen.dart';
import 'package:b2b_buyer/presentation/enquiry/screens/bulk_rfq_screen.dart';
import 'package:b2b_buyer/presentation/enquiry/screens/enquiry_detail_screen.dart';
import 'package:b2b_buyer/presentation/enquiry/screens/enquiry_timeline_screen.dart';
import 'package:b2b_buyer/presentation/enquiry/screens/seller_responses_screen.dart';
import 'package:b2b_buyer/presentation/enquiry/screens/close_enquiry_screen.dart';
import 'package:b2b_buyer/presentation/enquiry/screens/enquiry_confirmation_screen.dart';
import 'package:b2b_buyer/presentation/chat/screens/chat_inbox_screen.dart';
import 'package:b2b_buyer/presentation/chat/screens/chat_screen.dart';
import 'package:b2b_buyer/presentation/chat/screens/media_preview_screen.dart';
import 'package:b2b_buyer/presentation/chat/screens/product_based_chat_screen.dart';
import 'package:b2b_buyer/presentation/chat/screens/quick_message_templates_screen.dart';
import 'package:b2b_buyer/presentation/chat/screens/chat_settings_screen.dart';
import 'package:b2b_buyer/presentation/analytics/screens/enquiry_activity_screen.dart';
import 'package:b2b_buyer/presentation/analytics/screens/response_time_screen.dart';
import 'package:b2b_buyer/presentation/analytics/screens/price_comparison_screen.dart';
import 'package:b2b_buyer/presentation/analytics/screens/saved_search_alerts_screen.dart';
import 'package:b2b_buyer/presentation/favorites/screens/saved_products_screen.dart';
import 'package:b2b_buyer/presentation/settings/screens/settings_main_screen.dart';
import 'package:b2b_buyer/presentation/settings/screens/help_support_screen.dart';
import 'package:b2b_buyer/presentation/settings/screens/buyer_profile_screen.dart';
import 'package:b2b_buyer/presentation/settings/screens/edit_profile_screen.dart';
import 'package:b2b_buyer/presentation/settings/screens/change_mobile_email_screen.dart';
import 'package:b2b_buyer/presentation/settings/screens/privacy_security_screen.dart';
import 'package:b2b_buyer/presentation/settings/screens/raise_ticket_screen.dart';
import 'package:b2b_buyer/presentation/settings/screens/faq_screen.dart';
import 'package:b2b_buyer/presentation/settings/screens/logout_deactivate_screen.dart';
import 'package:b2b_buyer/presentation/favorites/screens/saved_sellers_screen.dart';
import 'package:b2b_buyer/presentation/favorites/screens/recently_viewed_screen.dart';
import 'package:b2b_buyer/presentation/favorites/screens/remove_shortlist_screen.dart';
import 'package:b2b_buyer/presentation/home/screens/notifications_screen.dart';
import 'package:b2b_buyer/presentation/error/no_internet_screen.dart';
import 'package:b2b_buyer/presentation/error/empty_state_screen.dart';
import 'package:b2b_buyer/presentation/error/server_error_screen.dart';
import 'package:b2b_buyer/presentation/error/app_update_required_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Extract arguments
    final args = settings.arguments;

    switch (settings.name) {
      // Auth routes
      case RouteNames.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case RouteNames.languageSelection:
        return MaterialPageRoute(
            builder: (_) => const LanguageSelectionScreen());

      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case RouteNames.registration:
        return MaterialPageRoute(builder: (_) => const RegistrationScreen());

      case RouteNames.otpVerification:
        if (args is Map<String, dynamic>) {
          return MaterialPageRoute(
            builder: (_) => OtpVerificationScreen(arguments: args),
          );
        }
        return _errorRoute();

      case RouteNames.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      case RouteNames.resetPassword:
        return MaterialPageRoute(
          builder: (_) {
            final email = args is Map<String, dynamic>
                ? (args['email'] as String? ?? '')
                : '';
            return ResetPasswordScreen(email: email);
          },
        );

      case RouteNames.accountType:
        return MaterialPageRoute(builder: (_) => const AccountTypeScreen());

      case RouteNames.buyerProfileSetup:
        return MaterialPageRoute(
            builder: (_) => const BuyerProfileSetupScreen());

      // Home routes
      case RouteNames.buyerHomeDashboard:
        return MaterialPageRoute(builder: (_) => const BuyerHomeDashboard());

      case RouteNames.categoryBrowsing:
        return MaterialPageRoute(
            builder: (_) => const CategoryBrowsingScreen());

      case RouteNames.subcategoryListing:
        return MaterialPageRoute(
            builder: (_) => const SubcategoryListingScreen());

      case RouteNames.trendingProducts:
        return MaterialPageRoute(
            builder: (_) => const TrendingProductsScreen());

      case RouteNames.recommendedSellers:
        return MaterialPageRoute(
            builder: (_) => const RecommendedSellersScreen());

      // Search routes
      case RouteNames.searchResults:
        return MaterialPageRoute(builder: (_) => const SearchResultsScreen());

      case RouteNames.advancedFilters:
        return MaterialPageRoute(builder: (_) => const AdvancedFiltersScreen());

      case RouteNames.locationBasedSearch:
        return MaterialPageRoute(
            builder: (_) => const LocationBasedSearchScreen());

      case RouteNames.priceMoqFilter:
        return MaterialPageRoute(builder: (_) => const PriceMoqFilterScreen());

      // Product routes
      case RouteNames.productDetail:
        return MaterialPageRoute(builder: (_) => const ProductDetailScreen());

      case RouteNames.productListing:
        return MaterialPageRoute(builder: (_) => const ProductListingScreen());

      case RouteNames.productMedia:
        return MaterialPageRoute(builder: (_) => const ProductMediaScreen());

      case RouteNames.productSpecification:
        return MaterialPageRoute(
            builder: (_) => const ProductSpecificationScreen());

      case RouteNames.relatedProducts:
        return MaterialPageRoute(builder: (_) => const RelatedProductsScreen());

      case RouteNames.compareProducts:
        return MaterialPageRoute(builder: (_) => const CompareProductsScreen());

      case RouteNames.addToEnquiry:
        return MaterialPageRoute(
          builder: (_) => const AddToEnquiryScreen(),
          fullscreenDialog: true,
        );

      // Seller routes
      case RouteNames.sellerList:
        return MaterialPageRoute(builder: (_) => const SellerListScreen());

      case RouteNames.sellerProfile:
        return MaterialPageRoute(builder: (_) => const SellerProfileScreen());

      case RouteNames.sellerCatalog:
        return MaterialPageRoute(builder: (_) => const SellerCatalogScreen());

      case RouteNames.sellerCertifications:
        return MaterialPageRoute(
            builder: (_) => const SellerCertificationsScreen());

      case RouteNames.sellerReviews:
        return MaterialPageRoute(builder: (_) => const SellerReviewsScreen());

      case RouteNames.similarSellers:
        return MaterialPageRoute(builder: (_) => const SimilarSellersScreen());

      // Order routes
      case RouteNames.myOrders:
        return MaterialPageRoute(builder: (_) => const MyOrdersScreen());

      case RouteNames.orderHistory:
        return MaterialPageRoute(builder: (_) => const OrderHistoryScreen());

      // Enquiry routes
      case RouteNames.myEnquiries:
        return MaterialPageRoute(builder: (_) => const MyEnquiriesScreen());

      case RouteNames.createEnquiry:
        return MaterialPageRoute(
          builder: (_) => const CreateEnquiryScreen(),
          fullscreenDialog: true,
        );

      case RouteNames.bulkRfq:
        return MaterialPageRoute(builder: (_) => const BulkRfqScreen());

      case RouteNames.enquiryDetail:
        return MaterialPageRoute(builder: (_) => const EnquiryDetailScreen());

      case RouteNames.enquiryTimeline:
        return MaterialPageRoute(builder: (_) => const EnquiryTimelineScreen());

      case RouteNames.sellerResponses:
        return MaterialPageRoute(builder: (_) => const SellerResponsesScreen());

      case RouteNames.closeEnquiry:
        return MaterialPageRoute(builder: (_) => const CloseEnquiryScreen());

      case RouteNames.enquiryConfirmation:
        return MaterialPageRoute(
            builder: (_) => const EnquiryConfirmationScreen());

      case RouteNames.chatInbox:
        return MaterialPageRoute(builder: (_) => const ChatInboxScreen());

      case RouteNames.sellerChat:
        return MaterialPageRoute(builder: (_) => const ChatScreen());

      case RouteNames.enquiryChatThread:
        return MaterialPageRoute(builder: (_) => const ChatScreen());

      case RouteNames.mediaPreview:
        return MaterialPageRoute(builder: (_) => const MediaPreviewScreen());

      case RouteNames.productBasedChat:
        return MaterialPageRoute(
            builder: (_) => const ProductBasedChatScreen());

      case RouteNames.quickMessageTemplates:
        return MaterialPageRoute(
            builder: (_) => const QuickMessageTemplatesScreen());

      case RouteNames.chatSettings:
        return MaterialPageRoute(builder: (_) => const ChatSettingsScreen());

      // Analytics routes
      case RouteNames.enquiryActivity:
        return MaterialPageRoute(builder: (_) => const EnquiryActivityScreen());

      case RouteNames.responseTime:
        return MaterialPageRoute(builder: (_) => const ResponseTimeScreen());

      case RouteNames.priceComparison:
        return MaterialPageRoute(builder: (_) => const PriceComparisonScreen());

      case RouteNames.savedSearchAlerts:
        return MaterialPageRoute(
            builder: (_) => const SavedSearchAlertsScreen());
      case RouteNames.savedProducts:
        return MaterialPageRoute(builder: (_) => const SavedProductsScreen());

      case RouteNames.notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());

      // Settings routes
      case RouteNames.settings:
        return MaterialPageRoute(builder: (_) => const SettingsMainScreen());

      case RouteNames.buyerProfile:
        return MaterialPageRoute(builder: (_) => const BuyerProfileScreen());

      case RouteNames.editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());

      case RouteNames.changeMobileEmail:
        return MaterialPageRoute(
            builder: (_) => const ChangeMobileEmailScreen());

      case RouteNames.privacySecurity:
        return MaterialPageRoute(builder: (_) => const PrivacySecurityScreen());

      case RouteNames.helpSupport:
        return MaterialPageRoute(builder: (_) => const HelpSupportScreen());

      case RouteNames.raiseTicket:
        return MaterialPageRoute(builder: (_) => const RaiseTicketScreen());

      case RouteNames.faq:
        return MaterialPageRoute(builder: (_) => const FaqScreen());

      case RouteNames.logoutDeactivate:
        return MaterialPageRoute(
            builder: (_) => const LogoutDeactivateScreen());

      // Favorites routes (continued)
      case RouteNames.savedSellers:
        return MaterialPageRoute(builder: (_) => const SavedSellersScreen());

      case RouteNames.recentlyViewed:
        return MaterialPageRoute(builder: (_) => const RecentlyViewedScreen());

      case RouteNames.removeShortlist:
        return MaterialPageRoute(builder: (_) => const RemoveShortlistScreen());

      // Error routes
      case RouteNames.noInternet:
        return MaterialPageRoute(builder: (_) => const NoInternetScreen());

      case RouteNames.emptyState:
        return MaterialPageRoute(builder: (_) => const EmptyStateScreen());

      case RouteNames.serverError:
        return MaterialPageRoute(builder: (_) => const ServerErrorScreen());

      case RouteNames.appUpdateRequired:
        return MaterialPageRoute(
            builder: (_) => const AppUpdateRequiredScreen());

      // Default route (404)
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Route not found')),
      ),
    );
  }
}
