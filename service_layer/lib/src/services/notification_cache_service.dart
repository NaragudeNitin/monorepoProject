import 'package:flutter/foundation.dart' show debugPrint;
import '../models/notifications/notification_model.dart';
import 'base_service.dart';

/// Service to cache notifications in memory until app restart
/// Notifications are stored when received and can be retrieved when needed
class NotificationCacheService extends BaseService {
  static final NotificationCacheService _instance = NotificationCacheService._internal();
  factory NotificationCacheService() => _instance;
  NotificationCacheService._internal();

  // In-memory cache - persists until app restart
  final List<NotificationModel> _cachedNotifications = <NotificationModel>[];
  
  // Maximum number of notifications to cache (to prevent memory issues)
  static const int _maxCacheSize = 100;

  /// Add a notification to the cache
  /// Automatically removes oldest notifications if cache exceeds max size
  void addNotification(NotificationModel notification) {
    // Check if notification with same ID already exists (avoid duplicates)
    final existingIndex = _cachedNotifications.indexWhere((n) => n.id == notification.id);
    if (existingIndex != -1) {
      // Update existing notification
      _cachedNotifications[existingIndex] = notification;
      debugPrint('NotificationCacheService: Updated existing notification: ${notification.id}');
    } else {
      // Add new notification at the beginning (most recent first)
      _cachedNotifications.insert(0, notification);
      debugPrint('NotificationCacheService: Added notification to cache: ${notification.id}');
      
      // Remove oldest notifications if cache exceeds max size
      if (_cachedNotifications.length > _maxCacheSize) {
        final removed = _cachedNotifications.removeLast();
        debugPrint('NotificationCacheService: Removed oldest notification from cache: ${removed.id}');
      }
    }
    
    debugPrint('NotificationCacheService: Cache size: ${_cachedNotifications.length}');
  }

  /// Get all cached notifications (most recent first)
  List<NotificationModel> getAllNotifications() {
    debugPrint('NotificationCacheService: Retrieved ${_cachedNotifications.length} cached notifications');
    return List.unmodifiable(_cachedNotifications);
  }

  /// Get a specific notification by ID
  NotificationModel? getNotificationById(String id) {
    try {
      return _cachedNotifications.firstWhere((n) => n.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Clear all cached notifications
  void clearCache() {
    final count = _cachedNotifications.length;
    _cachedNotifications.clear();
    debugPrint('NotificationCacheService: Cleared $count notifications from cache');
  }

  /// Remove a specific notification by ID
  bool removeNotification(String id) {
    final index = _cachedNotifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _cachedNotifications.removeAt(index);
      debugPrint('NotificationCacheService: Removed notification from cache: $id');
      return true;
    }
    return false;
  }

  /// Get the number of cached notifications
  int get cacheSize => _cachedNotifications.length;

  /// Check if cache is empty
  bool get isEmpty => _cachedNotifications.isEmpty;
}





