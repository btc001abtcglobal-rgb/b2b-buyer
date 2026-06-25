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
