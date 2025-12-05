import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'notification_dropdown.dart';
import 'package:get/get.dart';
import 'package:core_app/core_app.dart';
import 'notification_badge_widget.dart';
import 'package:fx_components/fx_components.dart';

class GlobalHeader extends StatefulWidget implements PreferredSizeWidget {
  final String? progressText;
  final String? progressPercentage;
  final Color? backgroundColor;
  final double elevation;
  final Widget? topActionIcons;

  const GlobalHeader({
    super.key,
    this.progressText,
    this.progressPercentage,
    this.backgroundColor,
    this.elevation = 0,
    this.topActionIcons,
  });

  @override
  State<GlobalHeader> createState() => _GlobalHeaderState();

  @override
  Size get preferredSize => const Size.fromHeight(64);
}

class _GlobalHeaderState extends State<GlobalHeader> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  bool _isDropdownOpen = false;

  @override
  void dispose() {
    // Remove overlay without calling setState since widget is being disposed
    _overlayEntry?.remove();
    _overlayEntry = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final colorScheme = Theme.of(context).colorScheme;

    return AppBar(
      backgroundColor: widget.backgroundColor ?? colorScheme.surface,
      elevation: widget.elevation,
      automaticallyImplyLeading: false,
      toolbarHeight: 64,
      title: Row(
        children: [
          // Left: Logo
          _buildLogo(),

          const Spacer(),

          // Right: Action icons and progress
          _buildActions(context, isMobile: isMobile),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Builder(
      builder: (context) {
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
            style: FontCore.headingStyle().copyWith(
              letterSpacing: 1.2,
            ),
          ),
        );
      },
    );
  }

  Widget _buildActions(BuildContext context, {required bool isMobile}) {
    // Check if we're currently on the notifications screen
    final currentRoute = GoRouterState.of(context).uri.path;
    final isOnNotificationsScreen = currentRoute == '/notifications';

    // Both mobile and web: Show dropdown with "View all" button to navigate
    VoidCallback? onNotificationTap;
    if (!isOnNotificationsScreen) {
      // Show dropdown for both mobile and web
      onNotificationTap = _toggleNotificationDropdown;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Notification bell with CompositedTransformTarget for positioning
        CompositedTransformTarget(
          link: _layerLink,
          child: _buildNotificationButton(
            context: context,
            isActive: isOnNotificationsScreen,
            onTap: onNotificationTap,
          ),
        ),
        SizedBox(width: isMobile ? 8 : 12),

        // Profile avatar
        _buildProfileAvatar(),
      ],
    );
  }

  void _toggleNotificationDropdown() {
    if (_isDropdownOpen) {
      _removeDropdown();
    } else {
      _showDropdown();
    }
  }

  void _showDropdown() {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    setState(() => _isDropdownOpen = true);
  }

  void _removeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    // Only call setState if widget is still mounted
    if (mounted) {
      setState(() => _isDropdownOpen = false);
    }
  }

  OverlayEntry _createOverlayEntry() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Transparent barrier to detect clicks outside
          Positioned.fill(
            child: GestureDetector(
              onTap: _removeDropdown,
              behavior: HitTestBehavior.translucent,
              child: Container(color: Colors.transparent),
            ),
          ),
          // Positioned dropdown - responsive positioning
          if (isMobile)
            // Mobile: Center aligned dropdown with padding
            Positioned(
              left: 16,
              right: 16,
              top: 72, // Just below the header
              child: Material(
                color: Colors.transparent,
                child: NotificationDropdown(
                  onClose: _removeDropdown,
                ),
              ),
            )
          else
            // Desktop/Tablet: Anchored to notification bell
            Positioned(
              child: CompositedTransformFollower(
                link: _layerLink,
                targetAnchor: Alignment.bottomRight,
                followerAnchor: Alignment.topRight,
                offset: const Offset(0, 8),
                child: Material(
                  color: Colors.transparent,
                  child: NotificationDropdown(
                    onClose: _removeDropdown,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNotificationButton({
    required BuildContext context,
    required bool isActive,
    required VoidCallback? onTap,
  }) {
    // Get NotificationsController from GetX
    NotificationsController? controller;
    try {
      if (Get.isRegistered<NotificationsController>()) {
        controller = Get.find<NotificationsController>();
      }
    } catch (e) {
      debugPrint('GlobalHeader: Error getting NotificationsController: $e');
    }

    final colorScheme = Theme.of(context).colorScheme;
    // If controller is not available, show badge with 0 count
    if (controller == null) {
      return NotificationBadge(
        count: 0,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isActive
                  ? colorScheme.primary.withValues(alpha: 0.15)
                  : colorScheme.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.notifications_outlined,
                size: 20, color: colorScheme.onSurfaceVariant),
          ),
        ),
      );
    }

    return Obx(() {
      final count = controller!.unreadCountValue;
      // Check if we're currently on the notifications screen
      final currentRoute = GoRouterState.of(context).uri.path;
      final isOnNotificationsScreen = currentRoute == '/notifications';

      return NotificationBadge(
        count: count,
        child: InkWell(
          onTap: isOnNotificationsScreen ? null : onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isActive
                  ? colorScheme.primary.withValues(alpha: 0.15)
                  : colorScheme.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.notifications_outlined,
                size: 20, color: colorScheme.onSurfaceVariant),
          ),
        ),
      );
    });
  }

  Widget _buildProfileAvatar() {
    return Builder(
      builder: (context) {
        final colorScheme = Theme.of(context).colorScheme;
        return InkWell(
          onTap: () {
            debugPrint('Profile clicked');
          },
          borderRadius: BorderRadius.circular(18),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: colorScheme.surfaceContainerHighest,
            child: Icon(Icons.person,
                size: 20, color: colorScheme.onSurfaceVariant),
          ),
        );
      },
    );
  }
}
