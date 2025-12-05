// Notification types enum
import 'package:flutter/material.dart';
import 'package:fx_components/features/notifications/fx_notification_type_icon.dart';
import 'package:fx_components/fx_components/fx_action_buttons.dart';

/// Enumeration of different notification types with distinct visual representations
/// and behaviors in the notification tile.
enum NotificationType {
  /// High-value deal notifications that require user action
  highValueDeal,

  /// Notifications about deals that have moved or changed status
  dealMoved,

  /// Risk-related opportunity notifications
  opportunityRisk,

  /// Daily summary notifications
  dailySummary,
}

/// Data model representing a notification with all its properties
// /// and metadata for display and interaction.
class NotificationModel {
  /// The type of notification determining its visual appearance
  final NotificationType type;

  /// The main title text displayed prominently
  final String title;

  /// Detailed description text providing context
  final String description;

  /// Timestamp when the notification was created
  final DateTime timestamp;

  /// Additional data for specific notification types (e.g., badge counts)
  final Map<String, dynamic>? additionalData;

  /// Creates a NotificationModel instance.
  ///
  /// All parameters except [additionalData] are required.
  /// The [additionalData] map can contain type-specific information
  /// like badge counts or action parameters.
  NotificationModel({
    required this.type,
    required this.title,
    required this.description,
    required this.timestamp,
    this.additionalData,
  });
}

/// A customizable notification tile widget that displays notification information
/// with type-specific icons, colors, and optional action buttons.
///
/// This widget automatically adapts its appearance based on the notification type,
/// showing appropriate icons, colors, and interactive elements like action buttons
/// or badges for specific notification types.
///

class NotificationTile extends StatelessWidget {
  /// The notification data to display
  final NotificationModel notification;

  /// Callback function executed when the tile is tapped
  final VoidCallback? onTileTap;

  /// Whether to show action buttons at the bottom of the tile
  /// (when false, buttons appear on the right side)
  final bool showActionsAtBottom;

  /// Creates a NotificationTile widget.
  ///
  /// The [notification] parameter is required and contains all the data
  /// needed to render the tile. The [onTileTap] callback is optional and
  /// provides tap interaction. The [showActionsAtBottom] parameter
  /// controls the layout of action buttons.
  ///
  /// Example:
  /// ```dart
  /// NotificationTile(
  ///   notification: NotificationModel(
  ///     type: NotificationType.highValueDeal,
  ///     title: 'High Value Deal Alert',
  ///     description: 'A deal worth \$1M requires your approval',
  ///     timestamp: DateTime.now(),
  ///   ),
  ///   onTap: () => _navigateToDeal(),
  /// )
  /// ```
  const NotificationTile({
    super.key,
    required this.notification,
    this.onTileTap,
    this.showActionsAtBottom = true,
  });

  /// Builds the notification tile with appropriate layout and styling
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTileTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              NotificationTypeIcon(notificationType: notification.type),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F1F1F),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      notification.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _formatTimestamp(notification.timestamp),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    if (_shouldShowActions() && showActionsAtBottom) ...[
                      const SizedBox(height: 16),
                      FxActionButtons(),
                    ],
                  ],
                ),
              ),
              if (_shouldShowActions() && !showActionsAtBottom) ...[
                const SizedBox(width: 16),
                Align(alignment: Alignment.center, child: FxActionButtons()),
              ],
              if (_shouldShowBadge()) ...[
                const SizedBox(width: 12),
                Align(alignment: Alignment.center, child: _buildBadge()),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Determines whether action buttons should be displayed
  /// based on the notification type.
  bool _shouldShowActions() {
    return notification.type == NotificationType.highValueDeal;
  }

  /// Determines whether a badge should be displayed
  /// based on the notification type and additional data.
  bool _shouldShowBadge() {
    return notification.type == NotificationType.dealMoved &&
        notification.additionalData?['badgeCount'] != null;
  }

  /// Builds a badge widget showing count information
  /// with a dropdown arrow indicator.
  Widget _buildBadge() {
    final count = notification.additionalData?['badgeCount'] ?? 0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey.shade800,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            count.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade600, size: 20),
      ],
    );
  }

  /// Formats the timestamp into a human-readable string
  /// showing relative time (e.g., "2h ago", "Just now") or
  /// absolute date/time for older notifications.
  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${timestamp.day.toString().padLeft(2, '0')}/${timestamp.month.toString().padLeft(2, '0')}/${timestamp.year} | ${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')} ${timestamp.hour >= 12 ? 'PM' : 'AM'}';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
