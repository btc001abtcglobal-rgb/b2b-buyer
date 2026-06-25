import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/chat_entity.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<ChatEntity>>> getChats(String buyerId);
  Future<Either<Failure, ChatEntity>> getChatById(String id);
  Future<Either<Failure, void>> sendMessage(String chatId, String message);
}
