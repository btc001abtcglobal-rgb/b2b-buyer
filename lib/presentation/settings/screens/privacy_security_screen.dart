import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy & Security'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: ListView(
        children: [
          const ListTile(
            title: Text('Change Password'),
            trailing: Icon(Icons.chevron_right),
          ),
          const Divider(),
          SwitchListTile(
            value: true,
            activeTrackColor: AppColors.primary,
            onChanged: (val) {},
            title: const Text('Biometric Login'),
            subtitle: const Text('Use FaceID / TouchID to login'),
          ),
          SwitchListTile(
            value: true,
            activeTrackColor: AppColors.primary,
            onChanged: (val) {},
            title: const Text('Profile Visibility'),
            subtitle: const Text('Visible to verified sellers only'),
          ),
          const Divider(),
          const ListTile(
            title: Text('Terms of Service'),
            trailing: Icon(Icons.chevron_right),
          ),
          const ListTile(
            title: Text('Privacy Policy'),
            trailing: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
