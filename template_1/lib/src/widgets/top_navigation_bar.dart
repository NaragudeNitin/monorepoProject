import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:core_app/core_app.dart';
import 'package:get/get.dart';
import 'package:template_1/src/services/navigation_service.dart';
import 'package:template_1/src/widgets/notification_badge_widget.dart';
import 'package:fx_components/fx_components.dart';

/// Logo asset path for template_1
const String kTemplate1LogoPath = 'assets/images/logo.png';

/// Top navigation bar widget for template_1
/// Displays navigation items as tabs in a horizontal bar
class TopNavigationBar extends StatefulWidget implements PreferredSizeWidget {
  final Color? backgroundColor;
  final double elevation;

  const TopNavigationBar({
    super.key,
    this.backgroundColor,
    this.elevation = 0,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  State<TopNavigationBar> createState() => _TopNavigationBarState();
}

class _TopNavigationBarState extends State<TopNavigationBar> {
  final NavigationService _navigationService = const NavigationService();
  List<NavigationItem> _navItems = const [];
  bool _loading = true;

  static const List<NavigationItem> _fallbackNavItems = [
    NavigationItem(route: '/home', label: 'Dashboard', icon: Icons.dashboard),
    NavigationItem(route: '/wallets', label: 'Wallets', icon: Icons.wallet),
    NavigationItem(route: '/settings', label: 'Settings', icon: Icons.tune),
    NavigationItem(
      route: '/notifications',
      label: 'Notifications',
      icon: Icons.notifications_active,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadNavItems();
  }

  Future<void> _loadNavItems() async {
    try {
      final items = await _navigationService.fetchNavItems();
      if (!mounted) return;
      setState(() {
        _navItems = items;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _navItems = _fallbackNavItems;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentRoute = GoRouterState.of(context).uri.path;
    final theme = ThemeHandler.currentTheme;
    final primaryColor = theme.primaryColor;
    final navItems = _navItems.isNotEmpty ? _navItems : _fallbackNavItems;

    return Container(
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? colorScheme.surface,
        boxShadow: widget.elevation > 0
            ? [
                BoxShadow(
                  color: colorScheme.shadow.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              _buildLogo(context),
              const SizedBox(width: 100),
              Expanded(
                child: _loading && _navItems.isEmpty
                    ? const Center(
                        child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ))
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: navItems.map((item) {
                            final isActive = currentRoute == item.route ||
                                currentRoute.startsWith('${item.route}/');
                            return _NavTab(
                              item: item,
                              isActive: isActive,
                              activeColor: primaryColor,
                              onTap: () => context.go(item.route),
                            );
                          }).toList(),
                        ),
                      ),
              ),
              const SizedBox(width: 24),
              _buildActions(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Image.asset(
        kTemplate1LogoPath,
        height: 32,
        width: 32,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          log(error.toString());
          // Fallback to text if image is not found
          final colorScheme = Theme.of(context).colorScheme;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: BorderRadius.circular(6),
            ),
            child: FxText(
              'FYNXT',
              color: colorScheme.onPrimary,
              size: 18,
              weight: FontWeight.bold,
              style: FontCore.headingStyle().copyWith(letterSpacing: 1.2),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentRoute = GoRouterState.of(context).uri.path;
    final isOnNotificationsScreen = currentRoute == '/notifications';

    // Get NotificationsController from GetX
    NotificationsController? controller;
    try {
      if (Get.isRegistered<NotificationsController>()) {
        controller = Get.find<NotificationsController>();
      }
    } catch (e) {
      debugPrint('TopNavigationBar: Error getting NotificationsController: $e');
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Notification icon with badge
        if (controller == null)
          NotificationBadge(
            count: 0,
            child: IconButton(
              icon: Icon(
                Icons.notifications_outlined,
                color: isOnNotificationsScreen
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
              onPressed: () => context.go('/notifications'),
            ),
          )
        else
          Obx(() {
            final count = controller!.unreadCountValue;
            return NotificationBadge(
              count: count,
              child: IconButton(
                icon: Icon(
                  Icons.notifications_outlined,
                  color: isOnNotificationsScreen
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                ),
                onPressed: () => context.go('/notifications'),
              ),
            );
          }),
        const SizedBox(width: 8),
        // Profile avatar
        CircleAvatar(
          radius: 16,
          backgroundColor: colorScheme.surfaceContainerHighest,
          child: Icon(
            Icons.person,
            size: 18,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _NavTab extends StatelessWidget {
  final NavigationItem item;
  final bool isActive;
  final Color activeColor;
  final VoidCallback onTap;

  const _NavTab({
    required this.item,
    required this.isActive,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: isActive
              ? activeColor.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              item.icon,
              size: 20,
              color: isActive ? activeColor : colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            FxText(
              item.label,
              size: 14,
              weight: isActive ? FontWeight.w600 : FontWeight.normal,
              color: isActive ? activeColor : colorScheme.onSurfaceVariant,
              style: FontCore.bodyStyle(),
            ),
          ],
        ),
      ),
    );
  }
}
