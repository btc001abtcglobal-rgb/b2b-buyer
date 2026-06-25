import 'package:equatable/equatable.dart';

class ChatEntity extends Equatable {
  final String id;
  final String buyerId;
  final String sellerId;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;

  const ChatEntity({
    required this.id,
    required this.buyerId,
    required this.sellerId,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
  });

  @override
  List<Object?> get props => [
        id,
        buyerId,
        sellerId,
        lastMessage,
        lastMessageTime,
        unreadCount,
      ];
}
