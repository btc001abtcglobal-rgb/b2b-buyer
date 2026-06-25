import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class SellerReviewsScreen extends StatelessWidget {
  const SellerReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ratings & Reviews'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 10,
        separatorBuilder: (_, __) => const Divider(height: 32),
        itemBuilder: (context, index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Michael Brown',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Verified Buyer',
                          style: TextStyle(color: Colors.green, fontSize: 12)),
                    ],
                  ),
                  const Spacer(),
                  const Text('2 days ago',
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 8),
              const Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 16),
                  Icon(Icons.star, color: Colors.amber, size: 16),
                  Icon(Icons.star, color: Colors.amber, size: 16),
                  Icon(Icons.star, color: Colors.amber, size: 16),
                  Icon(Icons.star, color: Colors.amber, size: 16),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Excellent supplier. The machines arrived on time and in perfect condition. Support team was very helpful during installation.',
                style: TextStyle(height: 1.5),
              ),
            ],
          );
        },
      ),
    );
  }
}
