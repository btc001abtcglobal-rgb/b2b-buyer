import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';
import 'package:b2b_buyer/routes/route_names.dart';

class LogoutDeactivateScreen extends StatelessWidget {
  const LogoutDeactivateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Actions'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.blue),
              title: const Text('Log Out'),
              subtitle: const Text('Sign out of your account on this device'),
              onTap: () {
                _showDialog(
                    context, 'Logout', 'Are you sure you want to logout?', () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, RouteNames.login, (route) => false);
                });
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.delete_forever, color: Colors.red),
              title: const Text('Deactivate Account',
                  style: TextStyle(color: Colors.red)),
              subtitle: const Text('Temporarily disable your account'),
              onTap: () {
                _showDialog(context, 'Deactivate',
                    'Your account will be disabled. Proceed?', () {});
              },
            ),
            ListTile(
              leading: const Icon(Icons.warning_amber, color: Colors.red),
              title: const Text('Delete Account',
                  style: TextStyle(color: Colors.red)),
              subtitle: const Text('Permanently delete all data'),
              onTap: () {
                _showDialog(context, 'Delete',
                    'This action cannot be undone. Delete?', () {});
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showDialog(BuildContext context, String title, String content,
      VoidCallback onConfirm) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
              onPressed: onConfirm,
              child:
                  const Text('Confirm', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
  }
}
