import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/seller_entity.dart';

abstract class SellerRepository {
  Future<Either<Failure, List<SellerEntity>>> getSellers({int page = 1});
  Future<Either<Failure, SellerEntity>> getSellerById(String id);
  Future<Either<Failure, List<SellerEntity>>> searchSellers(String query);
}
