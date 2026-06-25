import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/buyer_entity.dart';

abstract class BuyerRepository {
  Future<Either<Failure, BuyerEntity>> getBuyerProfile(String buyerId);
  Future<Either<Failure, BuyerEntity>> updateBuyerProfile(BuyerEntity buyer);
  Future<Either<Failure, void>> deleteBuyerProfile(String buyerId);
}
