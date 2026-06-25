import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class ChatSettingsScreen extends StatelessWidget {
  const ChatSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Settings'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: ListView(
        children: [
          SwitchListTile(
            value: true,
            onChanged: (val) {},
            title: const Text('Notifications'),
          ),
          SwitchListTile(
            value: true,
            onChanged: (val) {},
            title: const Text('Show Online Status'),
          ),
          const ListTile(
            title: Text('Blocked Contacts'),
            trailing: Icon(Icons.chevron_right),
          ),
          const ListTile(
            title: Text('Chat Backup'),
            trailing: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
