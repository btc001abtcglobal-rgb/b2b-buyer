import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class ChangeMobileEmailScreen extends StatelessWidget {
  const ChangeMobileEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Change Details'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(
              labelColor: AppColors.primary,
              unselectedLabelColor: Colors.grey,
              indicatorColor: AppColors.primary,
              tabs: [
                Tab(text: 'Change Mobile'),
                Tab(text: 'Change Email'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildForm(context, 'New Mobile Number',
                      'Enter new mobile number', Icons.phone),
                  _buildForm(context, 'New Email Address',
                      'Enter new email address', Icons.email),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm(
      BuildContext context, String label, String hint, IconData icon) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: label,
              hintText: hint,
              border: const OutlineInputBorder(),
              prefixIcon: Icon(icon),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Verification Code Sent'))),
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white),
              child: const Text('Verify & Update'),
            ),
          ),
        ],
      ),
    );
  }
}
