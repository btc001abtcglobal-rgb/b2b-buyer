import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final String categoryId;
  final String sellerId;
  final double price;
  final int moq;
  final String unit;
  final List<String> images;
  final Map<String, dynamic>? specifications;
  final bool isAvailable;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.categoryId,
    required this.sellerId,
    required this.price,
    required this.moq,
    required this.unit,
    this.images = const [],
    this.specifications,
    this.isAvailable = true,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        categoryId,
        sellerId,
        price,
        moq,
        unit,
        images,
        specifications,
        isAvailable,
      ];
}
