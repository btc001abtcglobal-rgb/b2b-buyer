import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class BuyerProfileScreen extends StatelessWidget {
  const BuyerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'John Doe',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text('Procurement Manager at ABC Corp',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),
            _buildInfoRow(
                Icons.email_outlined, 'Email', 'john.doe@abccorp.com'),
            _buildInfoRow(Icons.phone_outlined, 'Mobile', '+91 98765 43210'),
            _buildInfoRow(
                Icons.location_on_outlined, 'Location', 'Mumbai, India'),
            _buildInfoRow(
                Icons.business_outlined, 'Company', 'ABC Corporation Pvt Ltd'),
            _buildInfoRow(Icons.category_outlined, 'Industry', 'Manufacturing'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
                Text(value,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
