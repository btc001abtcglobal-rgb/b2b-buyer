import 'package:dio/dio.dart';
import 'exceptions.dart';
import 'failure.dart';
import '../../config/app_constants.dart';

class ErrorMapper {
  static Failure mapExceptionToFailure(Exception exception) {
    if (exception is DioException) {
      return _mapDioExceptionToFailure(exception);
    } else if (exception is ServerException) {
      return ServerFailure(message: exception.message, code: exception.code);
    } else if (exception is NetworkException) {
      return NetworkFailure(message: exception.message);
    } else if (exception is CacheException) {
      return CacheFailure(message: exception.message);
    } else if (exception is ValidationException) {
      return ValidationFailure(message: exception.message);
    } else if (exception is AuthenticationException) {
      return AuthenticationFailure(message: exception.message);
    } else if (exception is UnauthorizedException) {
      return UnauthorizedFailure(message: exception.message);
    } else if (exception is NotFoundException) {
      return NotFoundFailure(message: exception.message);
    } else if (exception is TimeoutException) {
      return TimeoutFailure(message: exception.message);
    } else {
      return UnknownFailure(message: exception.toString());
    }
  }

  static Failure _mapDioExceptionToFailure(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutFailure(message: AppConstants.errorTimeout);

      case DioExceptionType.connectionError:
        return NetworkFailure(message: AppConstants.errorNetwork);

      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        final responseData = exception.response?.data;
        final message = (responseData is Map &&
                responseData.containsKey('message'))
            ? responseData['message'].toString()
            : (exception.response?.statusMessage ?? AppConstants.errorGeneric);

        if (statusCode == 401) {
          return UnauthorizedFailure(
            message: AppConstants.errorUnauthorized,
            code: statusCode,
          );
        } else if (statusCode == 404) {
          return NotFoundFailure(message: message, code: statusCode);
        } else if (statusCode != null && statusCode >= 500) {
          return ServerFailure(
            message: AppConstants.errorServerError,
            code: statusCode,
          );
        } else if (statusCode == 422) {
          return ValidationFailure(message: message, code: statusCode);
        } else {
          return ServerFailure(message: message, code: statusCode);
        }

      case DioExceptionType.cancel:
        return UnknownFailure(message: 'Request cancelled');

      case DioExceptionType.badCertificate:
        return NetworkFailure(message: 'Bad certificate');

      case DioExceptionType.unknown:
      default:
        return UnknownFailure(
          message: exception.message ?? AppConstants.errorGeneric,
        );
    }
  }
}
