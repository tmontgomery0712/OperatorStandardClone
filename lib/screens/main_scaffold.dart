import 'package:flutter/material.dart';
import 'home/home_screen.dart';
import 'execution/execution_screen.dart';
import 'media/media_screen.dart';
import 'social/social_screen.dart';
import 'crews/crews_screen.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    ExecutionScreen(),
    MediaScreen(),
    SocialScreen(),
    CrewsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          // Removes the splash effect to look cleaner
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          backgroundColor: const Color(0xFF0D0D0D), // Very dark background
          indicatorColor: Colors.transparent, // No pill shape indicator
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          height: 65,
          onDestinationSelected: (int index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          destinations: [
            _buildNavItem(Icons.home_filled, "Home", 0),
            _buildNavItem(Icons.assignment_turned_in, "Execution", 1),
            _buildNavItem(Icons.ondemand_video, "Media", 2),
            _buildNavItem(Icons.people_alt, "Social", 3),
            _buildNavItem(Icons.sports_kabaddi, "Crews", 4), // Crossed items icon
          ],
        ),
      ),
    );
  }

  NavigationDestination _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return NavigationDestination(
      icon: Icon(
        icon, 
        color: isSelected ? const Color(0xFFD32F2F) : Colors.grey, // Red if active
        size: 28,
      ),
      label: label,
    );
  }
}

PreferredSizeWidget _buildAppBar() {
    return AppBar(
      titleSpacing: 16,
      title: Row(
        children: [
          // Placeholder for the Buffalo Logo
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: Colors
                  .transparent, // Or replace with Image.asset('assets/logo.png')
            ),
            child: const Icon(
              Icons.catching_pokemon,
              color: Colors.red,
              size: 36,
            ), // Temp Icon
          ),
        ],
      ),
      actions: [
        IconButton(icon: const Icon(Icons.star_border), onPressed: () {}),
        IconButton(
          icon: const Icon(Icons.chat_bubble_outline),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.notifications_none),
          onPressed: () {},
        ),
        IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        const SizedBox(width: 8),
      ],
    );
  }