import 'package:flutter/material.dart';
import 'package:fx_components/features/notifications/notification_tile.dart';

/// Builds the type-specific icon with appropriate colors and styling
/// based on the notification type.

class NotificationTypeIcon extends StatelessWidget {
  const NotificationTypeIcon({
    super.key,
    this.backgroundColor,
    this.iconData,
    this.iconColor,
    required this.notificationType,
  });

  final Color? backgroundColor; 
  final IconData? iconData;
  final Color? iconColor;
  final NotificationType notificationType;

  @override
  Widget build(BuildContext context) {
    IconData iconData;
    Color iconColor;
    Color backgroundColor;

    /// This colors and icons values can be dynamically fetched from the api or theme
    switch (notificationType) {
      case NotificationType.highValueDeal:
        iconData = Icons.warning_amber_rounded;
        iconColor = const Color(0xFFF59E0B);
        backgroundColor = const Color(0xFFFEF3C7);
        break;
      case NotificationType.dealMoved:
        iconData = Icons.bolt;
        iconColor = const Color(0xFF6366F1);
        backgroundColor = const Color(0xFFE0E7FF);
        break;
      case NotificationType.opportunityRisk:
        iconData = Icons.error_outline;
        iconColor = const Color(0xFFEF4444);
        backgroundColor = const Color(0xFFFEE2E2);
        break;
      case NotificationType.dailySummary:
        iconData = Icons.check_circle_outline;
        iconColor = const Color(0xFF10B981);
        backgroundColor = const Color(0xFFD1FAE5);
        break;
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(iconData, color: iconColor, size: 24),
    );
  }
}
