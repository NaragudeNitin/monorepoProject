import 'package:service_layer/service_layer.dart';

/// Helper class for working with notifications in the app
/// This follows the existing architecture pattern
class NotificationHelper {
  final NotificationService _notificationService;

  NotificationHelper() : _notificationService = NotificationService();

  /// Listen to notifications and handle them
  /// This can be used in controllers to react to notifications
  Stream<NotificationModel> get notifications => _notificationService.notificationStream;

  /// Get the current FCM token
  /// Use this to send the token to your backend
  String? get fcmToken => _notificationService.fcmToken;

  /// Show a local notification
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    await _notificationService.showLocalNotification(
      id: id,
      title: title,
      body: body,
      data: data,
    );
  }

  /// Subscribe to a notification topic
  Future<void> subscribeToTopic(String topic) async {
    await _notificationService.subscribeToTopic(topic);
  }

  /// Unsubscribe from a notification topic
  Future<void> unsubscribeFromTopic(String topic) async {
    await _notificationService.unsubscribeFromTopic(topic);
  }

  /// Check if notifications are initialized
  bool get isInitialized => _notificationService.isInitialized;
}

