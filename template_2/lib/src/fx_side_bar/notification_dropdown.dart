import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:service_layer/service_layer.dart' as service;
import 'package:get/get.dart';
import 'package:core_app/src/controllers/notifications_controller.dart';
import 'package:core_app/src/theme/theme_handler.dart';
import 'package:fx_components/features/notifications/notification_tile.dart'
    as tile;
import 'package:fx_components/fx_components.dart';
import 'package:core_app/core_app.dart' show FontCore;

class NotificationDropdown extends StatefulWidget {
  final VoidCallback onClose;

  const NotificationDropdown({
    super.key,
    required this.onClose,
  });

  @override
  State<NotificationDropdown> createState() => _NotificationDropdownState();
}

class _NotificationDropdownState extends State<NotificationDropdown> {
  NotificationsController? _controller;
  Worker? _worker;
  List<service.NotificationModel> _notifications = [];
  final ScrollController _scrollController = ScrollController();

  /// Get NotificationsController from GetX
  NotificationsController? _getController() {
    try {
      if (Get.isRegistered<NotificationsController>()) {
        return Get.find<NotificationsController>();
      }
    } catch (e) {
      debugPrint(
          'NotificationDropdown: Error getting NotificationsController: $e');
    }
    return null;
  }

  void _updateNotifications() {
    if (mounted && _controller != null) {
      setState(() {
        _notifications = _controller!.notifications.take(4).toList();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = _getController();
    if (_controller != null) {
      // Get initial notifications
      _notifications = _controller!.notifications.take(4).toList();

      // Listen to notifications changes using GetX worker
      _worker = ever(_controller!.notifications, (_) {
        _updateNotifications();
      });
    }
  }

  @override
  void dispose() {
    _worker?.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Maps service_layer NotificationType to fx_components NotificationType
  tile.NotificationType _mapNotificationType(
      service.NotificationModel notification) {
    final notificationType =
        notification.data?['notificationType']?.toString().toLowerCase();

    if (notificationType == 'highvaluedeal' ||
        notificationType == 'high_value_deal') {
      return tile.NotificationType.highValueDeal;
    } else if (notificationType == 'dealmoved' ||
        notificationType == 'deal_moved') {
      return tile.NotificationType.dealMoved;
    } else if (notificationType == 'opportunityrisk' ||
        notificationType == 'opportunity_risk') {
      return tile.NotificationType.opportunityRisk;
    } else if (notificationType == 'dailysummary' ||
        notificationType == 'daily_summary') {
      return tile.NotificationType.dailySummary;
    }

    // Default to dailySummary if no type specified
    return tile.NotificationType.dailySummary;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final maxWidth = isMobile ? double.infinity : 400.0;
    final theme = ThemeHandler.currentTheme;
    final navBarColor = theme.navBarColor;
    final headingColor = theme.headingColor;

    return Container(
      constraints: BoxConstraints(maxWidth: maxWidth),
      decoration: BoxDecoration(
        color: navBarColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Notifications list or empty state
          if (_controller == null || _notifications.isEmpty)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  Icon(
                    Icons.notifications_none,
                    size: 48,
                    color: headingColor.withValues(alpha: 0.5),
                  ),
                  const SizedBox(height: 16),
                  FxText(
                    'No notifications yet',
                    color: headingColor.withValues(alpha: 0.7),
                    style: FontCore.bodyStyle(),
                  ),
                ],
              ),
            )
          else
            // Scrollable list with max height
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxHeight: 400, // Max height for scrolling
              ),
              child: Scrollbar(
                controller: _scrollController,
                thumbVisibility: true,
                thickness: 6,
                radius: const Radius.circular(3),
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 8),
                      ..._notifications.map((notification) {
                        return tile.NotificationTile(
                          notification: tile.NotificationModel(
                            description: notification.body.isEmpty
                                ? '(no body)'
                                : notification.body,
                            title: notification.title.isEmpty
                                ? '(no title)'
                                : notification.title,
                            timestamp: notification.timestamp ?? DateTime.now(),
                            type: _mapNotificationType(notification),
                            additionalData: notification.data,
                          ),
                          showActionsAtBottom: true,
                          onTileTap: () {
                            debugPrint(
                                'Notification tapped: ${notification.id}');
                            widget.onClose();
                          },
                        );
                      }),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            ),

          // View all link - always show
          Builder(
            builder: (context) {
              final theme = ThemeHandler.currentTheme;
              final primaryColor = theme.primaryColor;
              final buttonTextColor = theme.buttonTextColor;

              return Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: TextButton(
                  onPressed: () {
                    widget.onClose();
                    context.push('/notifications');
                  },
                  child: FxText(
                    'View all notifications',
                    color: primaryColor,
                    size: 14,
                    weight: FontWeight.w500,
                    style: FontCore.bodyStyle(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
