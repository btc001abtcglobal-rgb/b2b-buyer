import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class PriceMoqFilterScreen extends StatefulWidget {
  const PriceMoqFilterScreen({super.key});

  @override
  State<PriceMoqFilterScreen> createState() => _PriceMoqFilterScreenState();
}

class _PriceMoqFilterScreenState extends State<PriceMoqFilterScreen> {
  RangeValues _priceRange = const RangeValues(100, 10000);
  double _minMoq = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Price & MOQ'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('APPLY',
                style: TextStyle(
                    color: AppColors.primary, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Price Range',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 16),
            RangeSlider(
              values: _priceRange,
              min: 0,
              max: 50000,
              divisions: 100,
              activeColor: AppColors.primary,
              labels: RangeLabels('\$${_priceRange.start.round()}',
                  '\$${_priceRange.end.round()}'),
              onChanged: (values) {
                setState(() => _priceRange = values);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Min: \$${_priceRange.start.round()}'),
                Text('Max: \$${_priceRange.end.round()}'),
              ],
            ),
            const Divider(height: 48),
            const Text('Minimum Order Quantity (MOQ)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 16),
            Slider(
              value: _minMoq,
              min: 1,
              max: 1000,
              divisions: 100,
              activeColor: AppColors.primary,
              label: '${_minMoq.round()} Units',
              onChanged: (value) {
                setState(() => _minMoq = value);
              },
            ),
            Text('Minimum: ${_minMoq.round()} Units'),
          ],
        ),
      ),
    );
  }
}
