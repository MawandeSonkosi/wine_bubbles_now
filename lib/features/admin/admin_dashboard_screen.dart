import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:wine_bubbles_now/features/admin/ad_banner_management.dart';
import 'package:wine_bubbles_now/features/admin/admin_provider.dart' as admin_provider; // Use alias
import 'package:wine_bubbles_now/features/admin/components/admin_drawer.dart';
import 'package:wine_bubbles_now/features/admin/components/stats_card.dart';
import 'package:wine_bubbles_now/features/admin/user_management_screen.dart';
import 'package:wine_bubbles_now/features/admin/booking_management_screen.dart';


class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final List<Widget> _tabs = [
    const UserManagementScreen(),
    const BookingManagementScreen(),
    const AdBannerManagementScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<admin_provider.AdminProvider>(context, listen: false).loadInitialData(); // Use alias
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<admin_provider.AdminProvider>(context); // Use alias

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: provider.loadInitialData,
          ),
        ],
      ),
      drawer: const AdminDrawer(),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Stats Overview
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      StatsCard(title: 'Users', value: '124'),
                      SizedBox(width: 16),
                      StatsCard(title: 'Bookings', value: '56'),
                      SizedBox(width: 16),
                      StatsCard(title: 'Revenue', value: '\$2,450'),
                    ],
                  ),
                ),

                // Tab Content
                Expanded(
                  child: IndexedStack(
                    index: provider.selectedTabIndex,
                    children: _tabs,
                  ),
                ),
              ],
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: provider.selectedTabIndex,
        onTap: provider.setTabIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Users',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ad_units),
            label: 'Banners',
          ),
        ],
      ),
    );
  }
}