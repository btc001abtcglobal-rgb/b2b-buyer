import 'package:flutter/material.dart';
import '../../../../config/app_colors.dart';
import '../../../../routes/route_names.dart';

class SubcategoryListingScreen extends StatelessWidget {
  const SubcategoryListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Electronics'), // Example title
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: ListView.separated(
        itemCount: 8,
        padding: const EdgeInsets.all(16),
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Subcategory ${index + 1}'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            onTap: () =>
                Navigator.pushNamed(context, RouteNames.productListing),
          );
        },
      ),
    );
  }
}
