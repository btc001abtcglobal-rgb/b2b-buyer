import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';

abstract class NotificationRepository {
  Future<Either<Failure, List<Map<String, dynamic>>>> getNotifications(String userId);
  Future<Either<Failure, void>> markAsRead(String notificationId);
}
