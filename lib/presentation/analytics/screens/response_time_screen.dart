import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class ResponseTimeScreen extends StatelessWidget {
  const ResponseTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Avg. Response Time'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: const Center(child: Text('Response Time Analytics Placeholder')),
    );
  }
}
