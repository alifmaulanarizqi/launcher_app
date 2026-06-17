import 'package:flutter/material.dart';
import 'package:flutter_app/flutter_app_widget.dart';
import 'home_screen.dart';
import 'kotlin_app_screen.dart';

class LauncherScreen extends StatefulWidget {
  const LauncherScreen({super.key});

  @override
  State<LauncherScreen> createState() => _LauncherScreenState();
}

class _LauncherScreenState extends State<LauncherScreen> {
  int _currentIndex = 0;

  final List<_TabItem> _tabs = const [
    _TabItem(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
    ),
    _TabItem(
      label: 'Flutter App',
      icon: Icons.flutter_dash,
      activeIcon: Icons.flutter_dash,
    ),
    _TabItem(
      label: 'Kotlin App',
      icon: Icons.android_outlined,
      activeIcon: Icons.android,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          HomeScreen(),         // Tab 1: Home launcher
          HomeScreen(),         // Tab 2: Flutter App (pakai HomeScreen dari flutter_app package)
          KotlinAppScreen(),    // Tab 3: Kotlin App via PlatformView
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111128),
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.08),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_tabs.length, (index) {
              final isActive = _currentIndex == index;
              final tab = _tabs[index];
              return _NavItem(
                icon: isActive ? tab.activeIcon : tab.icon,
                label: tab.label,
                isActive: isActive,
                activeColor: _tabColor(index),
                onTap: () => setState(() => _currentIndex = index),
              );
            }),
          ),
        ),
      ),
    );
  }

  Color _tabColor(int index) {
    switch (index) {
      case 0:
        return const Color(0xFF6C63FF);
      case 1:
        return const Color(0xFF00D4AA);
      case 2:
        return const Color(0xFFFF6B6B);
      default:
        return const Color(0xFF6C63FF);
    }
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final Color activeColor;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: isActive ? activeColor : const Color(0xFF4A4A6A),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                color: isActive ? activeColor : const Color(0xFF4A4A6A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  const _TabItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });
}
