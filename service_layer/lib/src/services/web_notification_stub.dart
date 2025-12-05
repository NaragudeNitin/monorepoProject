/// Stub implementation for non-web platforms
/// This file is used when dart.library.html is not available

Future<void> showBrowserNotification(String title, Map<String, dynamic> options) async {
  // No-op for non-web platforms
}

Future<String> getNotificationPermission() async {
  return 'denied';
}

