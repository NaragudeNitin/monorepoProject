import 'package:flutter/material.dart';
import 'package:core_app/src/theme/theme_handler.dart';

/// Navigation item for bottom navigation bar
class FyBottomNavItem {
  final String route;
  final IconData icon;
  final String label;

  const FyBottomNavItem({
    required this.route,
    required this.icon,
    required this.label,
  });
}

/// Shows the first 5 items from sidebar: Dashboard, Wallets, Trading Account, Statements, Partners
class FyBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const FyBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  // Fixed list of bottom nav items (first 5 from sidebar)
  static const List<FyBottomNavItem> _items = [
    FyBottomNavItem(
      route: '/home',
      icon: Icons.dashboard_outlined,
      label: 'Dashboard',
    ),
    FyBottomNavItem(
      route: '/wallets',
      icon: Icons.account_balance_wallet_outlined,
      label: 'Wallets',
    ),
    FyBottomNavItem(
      route: '/trading-account',
      icon: Icons.bar_chart_outlined,
      label: 'Trading',
    ),
    FyBottomNavItem(
      route: '/statements',
      icon: Icons.description_outlined,
      label: 'Statements',
    ),
    FyBottomNavItem(
      route: '/settings',
      icon: Icons.settings_outlined,
      label: 'Settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ThemeHandler.currentTheme;
    final primaryColor = theme.primaryColor;
    final navBarColor = theme.navBarColor;
    final headingColor = theme.headingColor;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: BottomNavigationBar(
          currentIndex: currentIndex.clamp(0, _items.length - 1),
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: navBarColor,
          selectedItemColor: primaryColor,
          unselectedItemColor: Colors.grey[600],
          selectedFontSize: 12,
          unselectedFontSize: 11,
          elevation: 0,
          items: _items.map((item) {
            return BottomNavigationBarItem(
              icon: Icon(item.icon),
              label: item.label,
            );
          }).toList(),
        ),
      ),
    );
  }

  /// Get the current index based on route path
  static int indexFromRoute(String location) {
    // Find exact match first
    for (int i = 0; i < _items.length; i++) {
      if (location == _items[i].route) {
        return i;
      }
    }

    // Check if route starts with any of the nav routes
    for (int i = 0; i < _items.length; i++) {
      if (location.startsWith('${_items[i].route}/')) {
        return i;
      }
    }

    // Return -1 for routes not in bottom nav (e.g., /notifications, /settings)
    // This will be handled by clamping in the widget
    return -1;
  }

  /// Get the route path for a given index
  static String routeForIndex(int index) {
    if (index >= 0 && index < _items.length) {
      return _items[index].route;
    }
    return _items[0].route; // Default to Dashboard
  }
}
