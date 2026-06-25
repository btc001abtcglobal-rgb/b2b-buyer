import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class EnquiryTimelineScreen extends StatelessWidget {
  const EnquiryTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enquiry Timeline'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildTimelineItem(
              'Enquiry Posted', 'Jan 05, 2026 - 10:30 AM', true, true),
          _buildTimelineItem(
              'Approved by Admin', 'Jan 05, 2026 - 11:00 AM', true, true),
          _buildTimelineItem(
              'Quotations Received', '3 Quotes received', true, true),
          _buildTimelineItem('Enquiry Closed', 'Pending', false, false),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(
      String title, String subtitle, bool isCompleted, bool showLine) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: isCompleted ? Colors.green : Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
            ),
            if (showLine)
              Container(
                width: 2,
                height: 50,
                color: Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isCompleted ? Colors.black : Colors.grey)),
            Text(subtitle,
                style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 32),
          ],
        ),
      ],
    );
  }
}
