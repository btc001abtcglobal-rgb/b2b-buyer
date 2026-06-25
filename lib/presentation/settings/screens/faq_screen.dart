import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQs'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildFaqItem(
              'How do I create an enquiry?', 'Go to Home > Create Enquiry...'),
          _buildFaqItem('Is my data secure?',
              'Yes, we use industry standard encryption...'),
          _buildFaqItem('How to contact sellers?',
              'You can use the Chat feature or call directly...'),
          _buildFaqItem('Can I cancel an order?',
              'Orders can be cancelled before shipment...'),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer) {
    return ExpansionTile(
      title:
          Text(question, style: const TextStyle(fontWeight: FontWeight.w600)),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Text(answer, style: const TextStyle(color: Colors.grey)),
        ),
      ],
    );
  }
}
