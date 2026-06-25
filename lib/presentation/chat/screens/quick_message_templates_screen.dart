import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class QuickMessageTemplatesScreen extends StatelessWidget {
  const QuickMessageTemplatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Templates'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: ListView(
        children: [
          _buildTemplateItem(context, 'Hi, is this product available?'),
          _buildTemplateItem(context, 'What is the MOQ for this item?'),
          _buildTemplateItem(context, 'Can you send me the catalog?'),
          _buildTemplateItem(context, 'Do you ship to Mumbai?'),
        ],
      ),
    );
  }

  Widget _buildTemplateItem(BuildContext context, String text) {
    return ListTile(
      title: Text(text),
      trailing: const Icon(Icons.copy, size: 20, color: Colors.grey),
      onTap: () {
        Navigator.pop(context, text);
      },
    );
  }
}
