import 'package:core_app/core_app.dart';
import 'package:flutter/material.dart';
import 'package:service_layer/service_layer.dart';
import 'package:fx_components/features/notifications/notification_tile.dart'
    as tile;

class SafeNotificationTile extends StatelessWidget {
  final NotificationModel notification;
  final NotificationsController controller;

  const SafeNotificationTile({
    required this.notification,
    required this.controller,
  });

  /// Maps notification type to fx_components NotificationType
  /// This is template-specific logic for fx_components
  tile.NotificationType _mapNotificationType() {
    final notificationType = controller.getNotificationTypeString(notification);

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

    return tile.NotificationType.dailySummary;
  }

  @override
  Widget build(BuildContext context) {
    return tile.NotificationTile(
      notification: tile.NotificationModel(
        description:
            notification.body.isEmpty ? '(no body)' : notification.body,
        title: notification.title.isEmpty ? '(no title)' : notification.title,
        timestamp: notification.timestamp ?? DateTime.now(),
        type: _mapNotificationType(),
        additionalData: notification.data,
      ),
      showActionsAtBottom: true,
      onTileTap: () => controller.onNotificationTap(notification),
    );
  }
}

class NotchedContainer extends StatelessWidget {
  final Widget child;
  final double notchWidth;
  final double notchHeight;
  final double borderRadius;
  final double? notchPosition; // Position from left, if null then center

  const NotchedContainer({
    super.key,
    required this.child,
    this.notchWidth = 100,
    this.notchHeight = 20,
    this.borderRadius = 16,
    this.notchPosition,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeHandler.currentTheme;
    return CustomPaint(
      painter: NotchedContainerPainter(
        notchWidth: notchWidth,
        notchHeight: notchHeight,
        borderRadius: borderRadius,
        notchPosition: notchPosition,
        surfaceColor: theme.backgroundColor,
        shadowColor: theme.headingColor,
        borderColor: theme.bodyTextColor.withValues(alpha: 0.3),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: child,
      ),
    );
  }
}

class NotchedContainerPainter extends CustomPainter {
  final double notchWidth;
  final double notchHeight;
  final double borderRadius;
  final double? notchPosition;
  final Color surfaceColor;
  final Color shadowColor;
  final Color borderColor;

  NotchedContainerPainter({
    required this.notchWidth,
    required this.notchHeight,
    required this.borderRadius,
    this.notchPosition,
    required this.surfaceColor,
    required this.shadowColor,
    required this.borderColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = surfaceColor
      ..style = PaintingStyle.fill;

    final path = Path();

    // Start from top-left, after the corner radius
    path.moveTo(0, borderRadius);

    // Top-left corner
    path.quadraticBezierTo(0, 0, borderRadius, 0);

    // Line to before the notch
    // If notchPosition is provided, use it from left, otherwise center
    final notchStart = notchPosition ?? (size.width - notchWidth) / 2;
    path.lineTo(notchStart, 0);

    // Create the triangular notch
    // Left edge of triangle going up
    path.lineTo(notchStart + notchWidth / 2, -notchHeight);

    // Right edge of triangle going back down
    path.lineTo(notchStart + notchWidth, 0);

    // Line to top-right corner
    path.lineTo(size.width - borderRadius, 0);

    // Top-right corner
    path.quadraticBezierTo(size.width, 0, size.width, borderRadius);

    // Right side
    path.lineTo(size.width, size.height - borderRadius);

    // Bottom-right corner
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - borderRadius,
      size.height,
    );

    // Bottom side
    path.lineTo(borderRadius, size.height);

    // Bottom-left corner
    path.quadraticBezierTo(0, size.height, 0, size.height - borderRadius);

    // Left side back to start
    path.close();

    // Draw shadow
    canvas.drawShadow(path, shadowColor.withValues(alpha: 0.1), 8, true);

    // Draw the container
    canvas.drawPath(path, paint);

    // Draw border
    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
