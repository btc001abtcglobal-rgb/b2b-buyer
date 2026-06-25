import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class CompareProductsScreen extends StatelessWidget {
  const CompareProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Compare Products',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Labels Column
            SizedBox(
              width: 140,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 220), // Spacer for image
                  _buildLabel('Price'), // Spacer for Name
                  _buildLabel('MOQ'),
                  _buildLabel('Availability'),
                  _buildLabel('Supplier Rating'),
                  _buildLabel('Warranty'),
                  _buildLabel('Material'),
                  _buildLabel('Certification'),
                ],
              ),
            ),
            // Product 1
            _buildProductColumn('CNC Machining Center', '\$25,000',
                'assets/images/product_cnc.png',
                features: [
                  '1 Unit',
                  'In Stock',
                  '4.8/5',
                  '2 Years',
                  'Steel, Aluminum',
                  'ISO 9001',
                ]),
            // Product 2
            _buildProductColumn('Industrial Lathe 5000', '\$18,500',
                'assets/images/product_lathe.png',
                features: [
                  '2 Units',
                  'Pre-Order',
                  '4.5/5',
                  '1 Year',
                  'Iron, Steel',
                  'CE Certified',
                ]),
            // Product 3
            _buildProductColumn('Precision Miller X1', '\$32,000',
                'assets/images/product_miller.png',
                features: [
                  '1 Unit',
                  'In Stock',
                  '4.9/5',
                  '3 Years',
                  'Titanium Alloy',
                  'ISO 9001, CE',
                ]),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Container(
      height: 60,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textTertiary,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildProductColumn(String name, String price, String imagePath,
      {required List<String> features}) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(left: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header (Image + Name + Price)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.inventory_2_outlined,
                      size: 48, color: Colors.grey.shade400),
                ),
                const SizedBox(height: 12),
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // Features
          ...features.map((feature) => Container(
                height: 60,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
                ),
                child: Text(
                  feature,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              )),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                minimumSize: const Size(double.infinity, 36),
                elevation: 0,
              ),
              child: const Text('View Details', style: TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}
