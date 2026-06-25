import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class BulkRfqScreen extends StatelessWidget {
  const BulkRfqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bulk RFQ'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.upload_file, size: 80, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            const Text(
              'Upload Excel / CSV for Bulk Enquiry',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Supports up to 50 items at once',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Select File'),
            ),
          ],
        ),
      ),
    );
  }
}
