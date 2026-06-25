#!/bin/bash

# B2B Buyer App - Complete File Structure Generator
# This script creates all placeholder files with proper templates

PROJECT_DIR="/Users/btc001a/Downloads/Flutter/b2b_buyer"
cd "$PROJECT_DIR"

echo "🚀 Starting B2B Buyer file structure generation..."

# ============================================
# DOMAIN LAYER - ENTITIES
# ============================================
echo "📦 Creating Domain Entities..."

cat > lib/domain/entities/user_entity.dart << 'EOF'
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? profileImage;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.profileImage,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, name, email, phone, profileImage, createdAt];
}
EOF

cat > lib/domain/entities/buyer_entity.dart << 'EOF'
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
EOF

cat > lib/domain/entities/category_entity.dart << 'EOF'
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
EOF

cat > lib/domain/entities/product_entity.dart << 'EOF'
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
EOF

cat > lib/domain/entities/seller_entity.dart << 'EOF'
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
EOF

cat > lib/domain/entities/enquiry_entity.dart << 'EOF'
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
EOF

cat > lib/domain/entities/chat_entity.dart << 'EOF'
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
EOF

cat > lib/domain/entities/analytics_entity.dart << 'EOF'
import 'package:equatable/equatable.dart';

class AnalyticsEntity extends Equatable {
  final String id;
  final String buyerId;
  final int totalEnquiries;
  final int activeEnquiries;
  final int completedEnquiries;
  final Map<String, dynamic>? metrics;

  const AnalyticsEntity({
    required this.id,
    required this.buyerId,
    this.totalEnquiries = 0,
    this.activeEnquiries = 0,
    this.completedEnquiries = 0,
    this.metrics,
  });

  @override
  List<Object?> get props => [
        id,
        buyerId,
        totalEnquiries,
        activeEnquiries,
        completedEnquiries,
        metrics,
      ];
}
EOF

echo "✅ Domain entities created (8 files)"

# ============================================
# DOMAIN LAYER - REPOSITORIES (Interfaces)
# ============================================
echo "📦 Creating Domain Repository Interfaces..."

cat > lib/domain/repositories/auth_repository.dart << 'EOF'
import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login(String phone);
  Future<Either<Failure, UserEntity>> verifyOtp(String phone, String otp);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, UserEntity>> getCurrentUser();
}
EOF

cat > lib/domain/repositories/buyer_repository.dart << 'EOF'
import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/buyer_entity.dart';

abstract class BuyerRepository {
  Future<Either<Failure, BuyerEntity>> getBuyerProfile(String buyerId);
  Future<Either<Failure, BuyerEntity>> updateBuyerProfile(BuyerEntity buyer);
  Future<Either<Failure, void>> deleteBuyerProfile(String buyerId);
}
EOF

cat > lib/domain/repositories/category_repository.dart << 'EOF'
import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/category_entity.dart';

abstract class CategoryRepository {
  Future<Either<Failure, List<CategoryEntity>>> getCategories();
  Future<Either<Failure, CategoryEntity>> getCategoryById(String id);
  Future<Either<Failure, List<CategoryEntity>>> getSubcategories(String parentId);
}
EOF

cat > lib/domain/repositories/product_repository.dart << 'EOF'
import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/product_entity.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    String? categoryId,
    int page = 1,
    int limit = 20,
  });
  Future<Either<Failure, ProductEntity>> getProductById(String id);
  Future<Either<Failure, List<ProductEntity>>> searchProducts(String query);
}
EOF

cat > lib/domain/repositories/seller_repository.dart << 'EOF'
import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/seller_entity.dart';

abstract class SellerRepository {
  Future<Either<Failure, List<SellerEntity>>> getSellers({int page = 1});
  Future<Either<Failure, SellerEntity>> getSellerById(String id);
  Future<Either<Failure, List<SellerEntity>>> searchSellers(String query);
}
EOF

cat > lib/domain/repositories/enquiry_repository.dart << 'EOF'
import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/enquiry_entity.dart';

abstract class EnquiryRepository {
  Future<Either<Failure, EnquiryEntity>> createEnquiry(EnquiryEntity enquiry);
  Future<Either<Failure, List<EnquiryEntity>>> getMyEnquiries(String buyerId);
  Future<Either<Failure, EnquiryEntity>> getEnquiryById(String id);
  Future<Either<Failure, void>> closeEnquiry(String id);
}
EOF

cat > lib/domain/repositories/chat_repository.dart << 'EOF'
import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/chat_entity.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<ChatEntity>>> getChats(String buyerId);
  Future<Either<Failure, ChatEntity>> getChatById(String id);
  Future<Either<Failure, void>> sendMessage(String chatId, String message);
}
EOF

cat > lib/domain/repositories/analytics_repository.dart << 'EOF'
import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/analytics_entity.dart';

abstract class AnalyticsRepository {
  Future<Either<Failure, AnalyticsEntity>> getBuyerAnalytics(String buyerId);
}
EOF

cat > lib/domain/repositories/notification_repository.dart << 'EOF'
import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';

abstract class NotificationRepository {
  Future<Either<Failure, List<Map<String, dynamic>>>> getNotifications(String userId);
  Future<Either<Failure, void>> markAsRead(String notificationId);
}
EOF

echo "✅ Domain repository interfaces created (9 files)"

echo "🎉 Phase 1 Complete: Domain layer created!"
echo "📊 Progress: 17/170 files created"
EOF

chmod +x create_files_part1.sh
bash create_files_part1.sh
