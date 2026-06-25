import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class PriceComparisonScreen extends StatelessWidget {
  const PriceComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Price Comparison'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: const Center(child: Text('Price Trend Graph Placeholder')),
    );
  }
}
