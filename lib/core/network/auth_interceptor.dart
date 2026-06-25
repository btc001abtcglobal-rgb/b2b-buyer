import 'package:dio/dio.dart';
import '../services/secure_storage_service.dart';
import '../../config/app_constants.dart';

class AuthInterceptor extends Interceptor {
  final SecureStorageService _secureStorage = SecureStorageService.instance;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Add access token to request headers
    final accessToken = await _secureStorage.read(AppConstants.keyAccessToken);

    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle 401 Unauthorized errors
    if (err.response?.statusCode == 401) {
      // Token expired or invalid
      // Trigger refresh token flow or logout
      _handleUnauthorized();
    }

    super.onError(err, handler);
  }

  Future<void> _handleUnauthorized() async {
    // Clear tokens and navigate to login
    await _secureStorage.delete(AppConstants.keyAccessToken);
    await _secureStorage.delete(AppConstants.keyRefreshToken);
    // TODO: Navigate to login screen
  }
}
