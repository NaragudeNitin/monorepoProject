class NotificationModel {
  final String id;
  final String title;
  final String body;
  final Map<String, dynamic>? data;
  final DateTime? timestamp;
  final NotificationType type;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    this.data,
    this.timestamp,
    this.type = NotificationType.push,
  });

  factory NotificationModel.fromRemoteMessage(Map<String, dynamic> message) {
    final notification = message['notification'] as Map<String, dynamic>?;
    final data = message['data'] as Map<String, dynamic>?;

    return NotificationModel(
      id: message['messageId']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: notification?['title']?.toString() ?? '',
      body: notification?['body']?.toString() ?? '',
      data: data,
      timestamp: DateTime.now(),
      type: NotificationType.push,
    );
  }

  factory NotificationModel.fromLocalNotification({
    required String id,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) {
    return NotificationModel(
      id: id,
      title: title,
      body: body,
      data: data,
      timestamp: DateTime.now(),
      type: NotificationType.inApp,
    );
  }

  /// Convert to JSON for caching
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'data': data,
      'timestamp': timestamp?.toIso8601String(),
      'type': type.name,
    };
  }

  /// Create from JSON for cache retrieval
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      data: json['data'] as Map<String, dynamic>?,
      timestamp: json['timestamp'] != null 
          ? DateTime.parse(json['timestamp'] as String)
          : null,
      type: NotificationType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => NotificationType.push,
      ),
    );
  }
}

enum NotificationType {
  push,
  inApp,
}


