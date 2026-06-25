import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/enquiry_entity.dart';

abstract class EnquiryRepository {
  Future<Either<Failure, EnquiryEntity>> createEnquiry(EnquiryEntity enquiry);
  Future<Either<Failure, List<EnquiryEntity>>> getMyEnquiries(String buyerId);
  Future<Either<Failure, EnquiryEntity>> getEnquiryById(String id);
  Future<Either<Failure, void>> closeEnquiry(String id);
}
