import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String? imageUrl;
  final int productCount;
  final List<String>? subcategories;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.description,
    this.imageUrl,
    this.productCount = 0,
    this.subcategories,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        imageUrl,
        productCount,
        subcategories,
      ];
}
