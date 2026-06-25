import 'package:equatable/equatable.dart';

class EnquiryEntity extends Equatable {
  final String id;
  final String buyerId;
  final String productId;
  final int quantity;
  final String? message;
  final String status;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const EnquiryEntity({
    required this.id,
    required this.buyerId,
    required this.productId,
    required this.quantity,
    this.message,
    required this.status,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        buyerId,
        productId,
        quantity,
        message,
        status,
        createdAt,
        updatedAt,
      ];
}
