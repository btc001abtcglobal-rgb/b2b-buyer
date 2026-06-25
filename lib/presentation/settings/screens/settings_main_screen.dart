import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';
import 'package:b2b_buyer/routes/route_names.dart';

class SettingsMainScreen extends StatelessWidget {
  const SettingsMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Settings',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildSection(
              title: 'Account',
              children: [
                _buildSettingItem(context, Icons.person_outline_rounded,
                    'My Profile', RouteNames.buyerProfile),
                _buildSettingItem(context, Icons.edit_outlined, 'Edit Profile',
                    RouteNames.editProfile),
                _buildSettingItem(context, Icons.lock_outline_rounded,
                    'Privacy & Security', RouteNames.privacySecurity),
                _buildSettingItem(context, Icons.phonelink_ring_rounded,
                    'Change Mobile/Email', RouteNames.changeMobileEmail),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              title: 'App Settings',
              children: [
                _buildSettingItem(context, Icons.notifications_none_rounded,
                    'Notifications', ''),
                _buildSettingItem(context, Icons.language_rounded, 'Language',
                    RouteNames.languageSelection),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(
              title: 'Support',
              children: [
                _buildSettingItem(context, Icons.help_outline_rounded,
                    'Help & Support', RouteNames.helpSupport),
                _buildSettingItem(context, Icons.question_answer_outlined,
                    'FAQs', RouteNames.faq),
              ],
            ),
            const SizedBox(height: 24),
            _buildSection(children: [
              _buildSettingItem(context, Icons.logout_rounded,
                  'Logout / Deactivate', RouteNames.logoutDeactivate,
                  isDestructive: true),
            ]),
            const SizedBox(height: 32),
            const Text('Version 1.0.0',
                style: TextStyle(color: AppColors.textTertiary, fontSize: 12)),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({String? title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textTertiary,
              ),
            ),
          ),
        ],
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: children.asMap().entries.map((entry) {
              final index = entry.key;
              final widget = entry.value;
              final isLast = index == children.length - 1;
              return Column(
                children: [
                  widget,
                  if (!isLast)
                    Divider(
                      height: 1,
                      indent: 56,
                      color: Colors.grey.shade100,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem(
      BuildContext context, IconData icon, String title, String route,
      {bool isDestructive = false}) {
    return ListTile(
      onTap: () {
        if (route.isNotEmpty) {
          Navigator.pushNamed(context, route);
        }
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red.withValues(alpha: 0.1)
              : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 20,
          color: isDestructive ? Colors.red : AppColors.primary,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: isDestructive ? Colors.red : AppColors.textPrimary,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded,
          size: 16, color: Colors.grey),
    );
  }
}
