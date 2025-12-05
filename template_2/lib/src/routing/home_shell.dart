import 'dart:convert';

import 'package:core_app/core_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:flutter/material.dart';
import 'package:template_2/src/fx_side_bar/fx_side_bar_base.dart';
import 'package:template_2/src/fx_side_bar/fx_side_bar.dart';
import 'package:template_2/src/fx_side_bar/global_header.dart';
import 'package:flutter/services.dart';

/// Shell widget that provides the permanent layout (sidebar, header, banner)
/// Child routes are rendered inside this shell
@an.HomeShell()
class HomeShell extends StatefulWidget {
  final Widget child;

  const HomeShell({
    super.key,
    required this.child,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late final FySideBarController _sidebarController;

  List<SidebarItemModel> _sidebarItems = [];
  final Map<int, ValueNotifier<bool>> _hoverStates = {};

  @override
  void initState() {
    super.initState();
    // FySideBarController will be initialized by FySideBar widget
    _loadSidebarData();
    _sidebarController = FySideBarController();
  }

  Future<void> _loadSidebarData() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/sidebar_tabs.json',
      );
      final List<dynamic> jsonData = jsonDecode(jsonString);

      setState(() {
        _sidebarItems = jsonData
            .map((item) => SidebarItemModel.fromJson(item))
            .where((item) => item.enabled)
            .toList();

        // Initialize hover states
        for (int i = 0; i < _sidebarItems.length; i++) {
          _hoverStates[i] = ValueNotifier(false);
        }
      });
    } catch (e) {
      debugPrint('Error loading sidebar data: $e');
    }
  }

  /// Build sidebar navigation items based on routes
  // List<FySideBarChildren> _buildSidebarItems() {
  //   return [
  //     FySideBarNavigationMenu(
  //       items: [
  //         FyNavigationItem(
  //           routePath: '/home',
  //           iconData: Icons.home_outlined,
  //           title: 'Home',
  //           activeColor: Colors.blue,
  //           activeBgColor: Colors.blue,
  //         ),
  //         /*   FyNavigationItem(
  //           routePath: '/profile',
  //           iconData: Icons.person_outline,
  //           title: 'Profile',
  //           activeColor: Colors.blue,
  //           activeBgColor: Colors.blue,
  //         ),*/
  //         FyNavigationItem(
  //           routePath: '/settings',
  //           iconData: Icons.settings_outlined,
  //           title: 'Settings',
  //           activeColor: Colors.blue,
  //           activeBgColor: Colors.blue,
  //         ),
  //       ],
  //     ),
  //   ];
  // }
  List<FySideBarChildren> _buildSidebarItems() {
    final primaryColor = ThemeHandler.currentTheme.primaryColor;

    return [
      FySideBarNavigationMenu(
        items: [
          FyNavigationItem(
            routePath: '/home',
            iconData: Icons.dashboard_outlined,
            title: 'Dashboard',
            activeColor: primaryColor,
            activeBgColor: primaryColor.withValues(alpha: 0.1),
          ),
          FyNavigationItem(
            routePath: '/wallets',
            iconData: Icons.account_balance_wallet_outlined,
            title: 'Wallets',
            activeColor: primaryColor,
            activeBgColor: primaryColor.withValues(alpha: 0.1),
          ),
          FyNavigationItem(
            routePath: '/trading-account',
            iconData: Icons.bar_chart_outlined,
            title: 'Trading account',
            activeColor: primaryColor,
            activeBgColor: primaryColor.withValues(alpha: 0.1),
          ),
          FyNavigationItem(
            routePath: '/statements',
            iconData: Icons.description_outlined,
            title: 'Statements',
            activeColor: primaryColor,
            activeBgColor: primaryColor.withValues(alpha: 0.1),
          ),
          FyNavigationItem(
            routePath: '/partners',
            iconData: Icons.handshake_outlined,
            title: 'Partners',
            activeColor: primaryColor,
            activeBgColor: primaryColor.withValues(alpha: 0.1),
          ),
          FyNavigationItem(
            routePath: '/fund-management',
            iconData: Icons.account_balance_outlined,
            title: 'Fund Management',
            activeColor: primaryColor,
            activeBgColor: primaryColor.withValues(alpha: 0.1),
          ),
          FyNavigationItem(
            routePath: '/trading-services',
            iconData: Icons.show_chart_outlined,
            title: 'Trading Services',
            activeColor: primaryColor,
            activeBgColor: primaryColor.withValues(alpha: 0.1),
          ),
          FyNavigationItem(
            routePath: '/settings',
            iconData: Icons.settings_outlined,
            title: 'Settings',
            activeColor: primaryColor,
            activeBgColor: primaryColor,
          ),
          FyNavigationItem(
            routePath: '/notifications',
            iconData: Icons.notifications_outlined,
            title: 'Notifications',
            activeColor: primaryColor,
            activeBgColor: primaryColor,
          ),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeHandler.currentTheme;
    final navBarColor = theme.navBarColor;
    final backgroundColor = theme.backgroundColor;

    return SafeArea(
      child: FySideBarBase(
        fySideBarController: _sidebarController,
        navBarColor: navBarColor,
        navBarChildren: _buildSidebarItems(),
        backgroundColor: backgroundColor,
        headerAppBar: GlobalHeader(
          backgroundColor: navBarColor,
          elevation: 0,
        ),
        child: widget.child,
      ),
    );
  }
}
