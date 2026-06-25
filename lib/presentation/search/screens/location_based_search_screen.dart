import 'package:flutter/material.dart';
import '../../../../config/app_colors.dart';

class LocationBasedSearchScreen extends StatelessWidget {
  const LocationBasedSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search by Location'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Enter city or region',
                prefixIcon: const Icon(Icons.location_on),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.place, color: Colors.grey),
                  title: Text('City/Region ${index + 1}'),
                  onTap: () {
                    // Filter results by this location
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
