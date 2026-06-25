import 'package:flutter/material.dart';
import '../../../../config/app_colors.dart';

class AdvancedFiltersScreen extends StatelessWidget {
  const AdvancedFiltersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filters'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
        actions: [
          TextButton(
            onPressed: () {},
            child:
                const Text('Reset', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Price Range',
              style: TextStyle(fontWeight: FontWeight.bold)),
          RangeSlider(
            values: const RangeValues(100, 5000),
            min: 0,
            max: 10000,
            onChanged: null,
          ),
          const SizedBox(height: 20),
          const Text('Supplier Type',
              style: TextStyle(fontWeight: FontWeight.bold)),
          CheckboxListTile(
            value: true,
            title: const Text('Verified Supplier'),
            onChanged: (val) {},
            contentPadding: EdgeInsets.zero,
          ),
          CheckboxListTile(
            value: false,
            title: const Text('Trade Assurance'),
            onChanged: (val) {},
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 20),
          const Text('Location', style: TextStyle(fontWeight: FontWeight.bold)),
          // Add location dropdown/selector here
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: const Text('Apply Filters'),
        ),
      ),
    );
  }
}
