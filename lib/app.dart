import 'package:flutter/material.dart';
import 'core/constants/app_icons.dart';
import 'features/home/presentation/views/home_screen.dart';

class MainAppShell extends StatefulWidget {
  const MainAppShell({super.key});

  @override
  State<MainAppShell> createState() => _MainAppShellState();
}

class _MainAppShellState extends State<MainAppShell> {
  int _selectedIndex = 0;

  // Pages for the navigation bar
  final List<Widget> _pages = [
    const HomeScreen(),
    const Center(child: Text('Search')),
    const Center(child: Text('Add Post')),
    const Center(child: Text('Reels')),
    const Center(child: Text('Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),

        // Using LucideIcons with consistent 24px sizing
        items: const [
          BottomNavigationBarItem(icon: Icon(AppIcons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(AppIcons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(AppIcons.add), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(AppIcons.reels), label: 'Reels'),
          BottomNavigationBarItem(
            icon: Icon(AppIcons.profile),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
