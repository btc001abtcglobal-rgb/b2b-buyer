import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';
import 'package:b2b_buyer/routes/route_names.dart';

class SavedSellersScreen extends StatelessWidget {
  const SavedSellersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Sellers'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            contentPadding: const EdgeInsets.all(12),
            leading: Container(
              width: 50,
              height: 50,
              color: Colors.grey.shade100,
              child: const Icon(Icons.store),
            ),
            title: const Text('Best Suppliers Ltd',
                style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Electronics • Mumbai'),
            trailing: IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: () {},
            ),
            onTap: () => Navigator.pushNamed(context, RouteNames.sellerProfile),
          );
        },
      ),
    );
  }
}
