import 'package:flutter/material.dart';
import '../../../../config/app_colors.dart';
import '../tabs/home_tab.dart';
import '../tabs/categories_tab.dart';
import '../tabs/products_tab.dart';
import '../tabs/profile_tab.dart';
import '../../ai/screens/ai_assistant_screen.dart';
import '../../../../routes/route_names.dart';

class BuyerHomeDashboard extends StatefulWidget {
  const BuyerHomeDashboard({super.key});

  @override
  State<BuyerHomeDashboard> createState() => _BuyerHomeDashboardState();
}

class _BuyerHomeDashboardState extends State<BuyerHomeDashboard> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
  }

  void _onTabChange(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor:
          const Color(0xFFF8F9FD), // Light grey background like reference
      drawer: _buildDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          toolbarHeight: 80,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(30),
            ),
          ),
          title: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.menu_rounded, color: Colors.black87),
                  onPressed: () {
                    _scaffoldKey.currentState?.openDrawer();
                  },
                ),
              ),
              const SizedBox(width: 16),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Buyer Dashboard',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      height: 1.2,
                    ),
                  ),
                  Text(
                    'Good Morning!',
                    style: TextStyle(
                      color: AppColors.textTertiary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                onPressed: () =>
                    Navigator.pushNamed(context, RouteNames.notifications),
                icon: const Icon(Icons.notifications_outlined,
                    color: Colors.black87),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                onPressed: () =>
                    Navigator.pushNamed(context, RouteNames.chatInbox),
                icon: const Icon(Icons.chat_bubble_outline_rounded,
                    color: Colors.black87),
              ),
            ),
            const SizedBox(width: 20),
          ],
        ),
      ),
      body: Stack(
        children: [
          _buildTabContent(),
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: _buildFloatingNavBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
            decoration: const BoxDecoration(
              color: AppColors.primary,
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Center(
                    child:
                        Icon(Icons.person, size: 40, color: AppColors.primary),
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Admin User',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'admin@example.com',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                _buildDrawerItem(
                    Icons.explore_outlined, 'Discover', () => _onTabChange(0)),
                _buildDrawerItem(
                    Icons.search_rounded, 'Search', () => _onTabChange(1)),
                _buildDrawerItem(
                    Icons.compare_arrows_rounded,
                    'Compare',
                    () => Navigator.pushNamed(
                        context, RouteNames.compareProducts)),
                _buildDrawerItem(Icons.description_outlined, 'Enquiries',
                    () => Navigator.pushNamed(context, RouteNames.myEnquiries)),
                _buildDrawerItem(Icons.chat_bubble_outline_rounded, 'Chat',
                    () => Navigator.pushNamed(context, RouteNames.chatInbox)),
                _buildDrawerItem(
                    Icons.favorite_border_rounded,
                    'Favorites',
                    () =>
                        Navigator.pushNamed(context, RouteNames.savedProducts)),
                _buildDrawerItem(
                    Icons.bookmark_border_rounded,
                    'Saved & Alerts',
                    () => Navigator.pushNamed(
                        context, RouteNames.savedSearchAlerts)),
                _buildDrawerItem(
                    Icons.insights_rounded,
                    'Insights',
                    () => Navigator.pushNamed(
                        context, RouteNames.enquiryActivity)),
                _buildDrawerItem(
                    Icons.notifications_outlined,
                    'Notifications',
                    () =>
                        Navigator.pushNamed(context, RouteNames.notifications)),
                const Divider(indent: 20, endIndent: 20, height: 32),
                _buildDrawerItem(Icons.settings_outlined, 'Settings & Support',
                    () => Navigator.pushNamed(context, RouteNames.settings)),
                _buildDrawerItem(
                    Icons.logout_rounded,
                    'Logout',
                    () => Navigator.pushNamed(
                        context, RouteNames.logoutDeactivate),
                    isDestructive: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap,
      {bool isDestructive = false}) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : AppColors.textPrimary,
        size: 24,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? Colors.red : AppColors.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: () {
        Navigator.pop(context); // Close drawer
        onTap();
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      horizontalTitleGap: 12,
    );
  }

  Widget _buildTabContent() {
    switch (_currentIndex) {
      case 0:
        return HomeTab(onTabChange: _onTabChange);
      case 1:
        return const CategoriesTab();
      case 2:
        return const AiAssistantScreen();
      case 3:
        return const ProductsTab();
      case 4:
        return const ProfileTab();
      default:
        return HomeTab(onTabChange: _onTabChange);
    }
  }

  Widget _buildFloatingNavBar() {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, Icons.dashboard_rounded, 'Home'),
          _buildNavItem(1, Icons.folder_rounded, 'Categories'),
          Transform.translate(
            offset: const Offset(0, -8),
            child: GestureDetector(
              onTap: () {
                _onTabChange(2);
              },
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, Color(0xFF1E40AF)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.smart_toy_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ),
          _buildNavItem(3, Icons.inventory_2_rounded, 'Products'),
          _buildNavItem(4, Icons.person_rounded, 'Profile'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textTertiary,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.textTertiary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
