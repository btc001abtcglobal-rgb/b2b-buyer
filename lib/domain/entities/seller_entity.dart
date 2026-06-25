import 'package:equatable/equatable.dart';

class SellerEntity extends Equatable {
  final String id;
  final String companyName;
  final String? description;
  final String? logoUrl;
  final String? address;
  final String? city;
  final String? state;
  final double rating;
  final int totalProducts;
  final bool isVerified;
  final List<String>? certifications;

  const SellerEntity({
    required this.id,
    required this.companyName,
    this.description,
    this.logoUrl,
    this.address,
    this.city,
    this.state,
    this.rating = 0.0,
    this.totalProducts = 0,
    this.isVerified = false,
    this.certifications,
  });

  @override
  List<Object?> get props => [
        id,
        companyName,
        description,
        logoUrl,
        address,
        city,
        state,
        rating,
        totalProducts,
        isVerified,
        certifications,
      ];
}
