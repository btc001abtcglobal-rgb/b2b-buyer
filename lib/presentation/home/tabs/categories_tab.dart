import 'package:flutter/material.dart';
import '../../../../config/app_colors.dart';
import '../../../../routes/route_names.dart';

class CategoriesTab extends StatelessWidget {
  const CategoriesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'name': 'Electronics',
        'icon': Icons.devices_rounded,
        'color': const Color(0xFF2196F3),
        'count': '1,234'
      },
      {
        'name': 'Machinery',
        'icon': Icons.precision_manufacturing_rounded,
        'color': const Color(0xFFFF9800),
        'count': '856'
      },
      {
        'name': 'Textiles',
        'icon': Icons.checkroom_rounded,
        'color': const Color(0xFFE91E63),
        'count': '2,145'
      },
      {
        'name': 'Chemicals',
        'icon': Icons.science_rounded,
        'color': const Color(0xFF9C27B0),
        'count': '567'
      },
      {
        'name': 'Food & Beverages',
        'icon': Icons.restaurant_rounded,
        'color': const Color(0xFF4CAF50),
        'count': '3,421'
      },
      {
        'name': 'Construction',
        'icon': Icons.construction_rounded,
        'color': const Color(0xFFFF5722),
        'count': '1,098'
      },
      {
        'name': 'Automotive',
        'icon': Icons.directions_car_rounded,
        'color': const Color(0xFF607D8B),
        'count': '789'
      },
      {
        'name': 'Healthcare',
        'icon': Icons.local_hospital_rounded,
        'color': const Color(0xFFF44336),
        'count': '456'
      },
      {
        'name': 'Agriculture',
        'icon': Icons.agriculture_rounded,
        'color': const Color(0xFF8BC34A),
        'count': '2,345'
      },
      {
        'name': 'Packaging',
        'icon': Icons.inventory_rounded,
        'color': const Color(0xFF00BCD4),
        'count': '678'
      },
      {
        'name': 'Furniture',
        'icon': Icons.chair_rounded,
        'color': const Color(0xFF795548),
        'count': '890'
      },
      {
        'name': 'Sports',
        'icon': Icons.sports_soccer_rounded,
        'color': const Color(0xFF3F51B5),
        'count': '234'
      },
    ];

    return Column(
      children: [
        // Search Bar
        Container(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
          color: Colors.white,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.grey.shade200,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.search_rounded,
                    color: Colors.grey.shade500, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Search categories...',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Categories Grid
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 140),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85, // Optimized for taller cards
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => Navigator.pushNamed(
                        context, RouteNames.subcategoryListing),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: (category['color'] as Color)
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              category['icon'] as IconData,
                              color: category['color'] as Color,
                              size: 36,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            category['name'] as String,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: AppColors.textPrimary,
                              letterSpacing: 0.3,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${category['count']} Products',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
