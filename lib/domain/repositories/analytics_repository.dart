import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/analytics_entity.dart';

abstract class AnalyticsRepository {
  Future<Either<Failure, AnalyticsEntity>> getBuyerAnalytics(String buyerId);
}
