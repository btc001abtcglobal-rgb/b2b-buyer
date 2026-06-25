import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class RemoveShortlistScreen extends StatelessWidget {
  const RemoveShortlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Shortlist'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
        actions: [
          TextButton(
              onPressed: () {},
              child:
                  const Text('Clear All', style: TextStyle(color: Colors.red))),
        ],
      ),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return Dismissible(
            key: Key('item_$index'),
            background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                child: const Icon(Icons.delete, color: Colors.white)),
            child: ListTile(
              title: Text('Shortlisted Item ${index + 1}'),
              trailing:
                  IconButton(icon: const Icon(Icons.close), onPressed: () {}),
            ),
          );
        },
      ),
    );
  }
}
