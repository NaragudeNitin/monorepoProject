import 'package:core_app/core_app.dart';
import 'package:flutter/material.dart';
import 'package:service_layer/service_layer.dart';
import 'package:fx_components/fx_components.dart' hide NotificationModel;

class NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  final NotificationsController controller;
  final TenantThemeData theme;

  const NotificationCard({
    required this.notification,
    required this.controller,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final timestamp = notification.timestamp ?? DateTime.now();
    final formattedTime = controller.formatNotificationTime(timestamp);
    final icon = controller.getNotificationIcon(notification);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.headingColor.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: theme.bodyTextColor.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => controller.onNotificationTap(notification),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon container
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: theme.primaryColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title and time
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: FxText(
                              notification.title.isEmpty
                                  ? '(no title)'
                                  : notification.title,
                              size: 16,
                              weight: FontWeight.w600,
                              color: theme.headingColor,
                              style: const TextStyle(
                                overflow: TextOverflow.ellipsis,
                              ),
                              maxLines: 2,
                            ),
                          ),
                          const SizedBox(width: 8),
                          FxText(
                            formattedTime,
                            size: 12,
                            color: theme.bodyTextColor.withValues(alpha: 0.7),
                            style: FontCore.bodyStyle(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Body text
                      FxText(
                        notification.body.isEmpty
                            ? '(no body)'
                            : notification.body,
                        size: 14,
                        color: theme.bodyTextColor,
                        style: const TextStyle(
                          height: 1.4,
                          overflow: TextOverflow.ellipsis,
                        ),
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
