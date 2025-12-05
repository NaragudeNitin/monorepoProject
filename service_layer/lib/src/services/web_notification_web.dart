/// Web implementation using dart:html
/// This file is only imported when dart.library.html is available

import 'dart:html' as html;

Future<void> showBrowserNotification(String title, Map<String, dynamic> options) async {
  if (!html.Notification.supported) {
    return;
  }

  // Create notification using the Dart html Notification API.
  // Not all JS options are exposed here; we map commonly used ones.
  final notification = html.Notification(
    title,
    body: options['body'] as String?,
    icon: options['icon'] as String?,
    tag: options['tag'] as String?,
  );

  // Handle notification click
  notification.onClick.listen((event) {
    // Best-effort: some browsers restrict focusing windows from notification clicks
    // We simply close the notification here.
    notification.close();
  });
}

Future<String> getNotificationPermission() async {
  if (!html.Notification.supported) {
    return 'denied';
  }

  switch (html.Notification.permission) {
    case 'granted':
      return 'granted';
    case 'denied':
      return 'denied';
    case 'default':
      // Request permission
      final permission = await html.Notification.requestPermission();
      return permission;
    default:
      return 'denied';
  }
}

