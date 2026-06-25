import 'package:equatable/equatable.dart';

class BuyerEntity extends Equatable {
  final String id;
  final String userId;
  final String companyName;
  final String? gstNumber;
  final String? address;
  final String? city;
  final String? state;
  final String? pincode;
  final bool isVerified;

  const BuyerEntity({
    required this.id,
    required this.userId,
    required this.companyName,
    this.gstNumber,
    this.address,
    this.city,
    this.state,
    this.pincode,
    this.isVerified = false,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        companyName,
        gstNumber,
        address,
        city,
        state,
        pincode,
        isVerified,
      ];
}
