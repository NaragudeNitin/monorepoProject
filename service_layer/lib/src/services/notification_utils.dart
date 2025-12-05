/// Utility functions for notifications
class NotificationUtils {
  /// Format timestamp for display
  /// Returns relative time (e.g., "2h ago", "Just now") or formatted date
  static String formatTimestamp(DateTime timestamp) {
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

  /// Extract notification type string from notification data
  /// Returns the notificationType value from data payload, or null if not found
  static String? getNotificationTypeString(Map<String, dynamic>? data) {
    if (data == null) return null;
    return data['notificationType']?.toString().toLowerCase();
  }
}

