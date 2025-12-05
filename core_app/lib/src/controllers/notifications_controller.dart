import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../common_handlers/parent_controller.dart';
import 'package:service_layer/service_layer.dart';

class NotificationsController extends ParentController {
  NotificationsController(super.input) {
    print(
        'NotificationsController: NEW INSTANCE CREATED - templateName: ${input.templateName}');
    print('NotificationsController: Instance hash code: ${hashCode}');
  }

  late final NotificationService _notificationService = NotificationService();
  late final RefreshService _refreshService = RefreshService();
  late final ActionService _actionService = ActionService();

  final RxList<NotificationModel> notifications = <NotificationModel>[].obs;
  final RxnString fcmToken = RxnString();
  final RxBool isInitialized = false.obs;
  final RxBool isTokenExpanded = false.obs;

  StreamSubscription<NotificationModel>? _notificationSubscription;
  Timer? _tokenCheckTimer;

  // Refresh functionality
  final RxInt refreshCount = 0.obs;

  // Unread count tracking (separate from notifications list)
  // This tracks how many notifications are unread, not the total count
  final RxInt _unreadCount = 0.obs;

  /// Get unread count as int value (reactive)
  /// This is a separate counter that increments when new notifications arrive
  /// and resets when user opens notifications screen
  int get unreadCountValue => _unreadCount.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    print('NotificationsController: onInit called');

    // NotificationService should already be initialized at app startup via AppInitializer
    // FCM token generation happens during app initialization
    // We just read the current state - no waiting or retrying here
    if (!_notificationService.isInitialized) {
      print(
          'NotificationsController: Warning - NotificationService not initialized yet');
      print(
          'NotificationsController: This should not happen - service is initialized at app startup');
      // Don't wait or retry - the service initialization happens at app startup
      // If it's not initialized, there was an error during startup
    } else {
      print(
          'NotificationsController: NotificationService is initialized (as expected)');
    }

    // Load cached notifications first (notifications received while on other screens)
    _loadCachedNotifications();

    // Setup listener and update status (non-blocking, just reads current state)
    _setupNotificationListener();
    _updateInitializationStatus(); // Don't await - just update UI with current state

    // Periodically check for FCM token (in case it's generated asynchronously on iOS)
    // This ensures UI updates when token becomes available
    // Stop checking once token is available to avoid unnecessary checks
    _tokenCheckTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      final currentToken = _notificationService.fcmToken;
      if (currentToken != null && currentToken != fcmToken.value) {
        // Token became available, update UI
        fcmToken.value = currentToken;
        isInitialized.value = _notificationService.isInitialized;
        markNeedsBuild();
        debugPrint(
            'NotificationsController: FCM Token became available: $currentToken');
        // Stop checking once we have the token
        timer.cancel();
        _tokenCheckTimer = null;
      } else if (currentToken != null && fcmToken.value != null) {
        // Token is already set, stop checking
        timer.cancel();
        _tokenCheckTimer = null;
      }
    });

    print('NotificationsController: onInit completed');
  }

  @override
  void onClose() {
    _notificationSubscription?.cancel();
    _tokenCheckTimer?.cancel();
    super.onClose();
  }

  /// Load cached notifications from NotificationService
  /// This ensures notifications received while on other screens are visible
  /// DISABLED: Notification caching is disabled
  void _loadCachedNotifications() {
    // Caching disabled - notifications will only appear when received via stream
    print('NotificationsController: Caching is disabled - skipping cache load');
    // try {
    //   final cachedNotifications = _notificationService.cacheService.getAllNotifications();
    //   if (cachedNotifications.isNotEmpty) {
    //     // Add cached notifications to the list (they're already in most recent first order)
    //     notifications.assignAll(cachedNotifications);
    //     print('NotificationsController: Loaded ${cachedNotifications.length} cached notifications');
    //     markNeedsBuild();
    //   } else {
    //     print('NotificationsController: No cached notifications found');
    //   }
    // } catch (e) {
    //   print('NotificationsController: Error loading cached notifications: $e');
    // }
  }

  void _setupNotificationListener() {
    // Cancel existing subscription if any
    _notificationSubscription?.cancel();

    // Set up new listener
    _notificationSubscription = _notificationService.notificationStream.listen(
      (notification) {
        print(
            'NotificationsController: Received notification - ${notification.title}');
        print(
            'NotificationsController: Current list has ${notifications.length} notifications');

        // Check if notification already exists (by ID)
        final existingIndex =
            notifications.indexWhere((n) => n.id == notification.id);
        if (existingIndex != -1) {
          // Update existing notification (same ID, but might have updated data)
          print(
              'NotificationsController: Updating existing notification at index $existingIndex');
          notifications[existingIndex] = notification;
        } else {
          // Append new notification to the beginning of the current list
          // This preserves existing notifications (including dummy ones) and adds the new one at the top
          print(
              'NotificationsController: Appending new notification to existing list (new total: ${notifications.length + 1})');
          notifications.insert(0, notification);
          // Increment unread count for new notifications
          _unreadCount.value++;
        }
        print(
            'NotificationsController: List now has ${notifications.length} notifications');
        markNeedsBuild();
      },
      onError: (error) {
        print('NotificationsController: Error in notification stream: $error');
      },
    );
    print('NotificationsController: Notification listener set up');
  }

  /// Update initialization status from NotificationService
  /// This just reads the current state - doesn't trigger any initialization or waiting
  void _updateInitializationStatus() {
    // Just read current state - no waiting or retrying
    // The service is initialized at app startup, token generation happens there
    isInitialized.value = _notificationService.isInitialized;
    final token = _notificationService.fcmToken;
    fcmToken.value = token;

    // Log FCM token to debugger
    if (token != null && token.isNotEmpty) {
      debugPrint('NotificationsController: FCM Token available: $token');
    } else {
      debugPrint(
          'NotificationsController: FCM Token not available yet (may be generating asynchronously on iOS)');
    }

    markNeedsBuild();
  }

  /// Refresh the screen data
  Future<void> onRefresh() async {
    await _refreshService.refresh<void>(
      load: () async => await load(),
      after: (_) {
        refreshCount.value++;
        markNeedsBuild();
      },
    );
  }

  /// Get the current refresh count for display
  int getRefreshCount() => refreshCount.value;

  /// Clear all notifications
  void clearNotifications() {
    notifications.clear();
    _unreadCount.value = 0;
    markNeedsBuild();
  }

  /// Reset unread count (marks all notifications as read, but keeps them in the list)
  /// This should be called when user opens the notifications screen
  void resetUnreadCount() {
    _unreadCount.value = 0;
    // Don't call markNeedsBuild here - it will be called after build phase
  }

  /// Toggle token expansion
  void toggleTokenExpansion() {
    isTokenExpanded.value = !isTokenExpanded.value;
    markNeedsBuild();
  }

  /// Copy FCM token to clipboard
  Future<void> copyTokenToClipboard() async {
    if (fcmToken.value == null) return;
    // This will be handled in the UI layer with Clipboard.setData
    // Controller just provides the token
    markNeedsBuild();
  }

  /// Send a test notification (regular type - dailySummary)
  Future<void> sendTestNotification() async {
    // Use a safe ID that fits in 32-bit integer range for Android
    // Use modulo to ensure it's within safe range
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final id = (timestamp % 2147483647).toInt(); // Max 32-bit positive integer
    await _notificationService.showLocalNotification(
      id: id,
      title: 'Test notification',
      body: 'This is a regular test notification',
      data: {'notificationType': 'dailySummary'},
    );
    // The notification will be added via the stream listener
    markNeedsBuild();
  }

  /// Send a test notification with action buttons (highValueDeal type)
  Future<void> sendTestNotificationWithActions() async {
    // Use a safe ID that fits in 32-bit integer range for Android
    // Use modulo to ensure it's within safe range
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final id =
        ((timestamp + 1) % 2147483647).toInt(); // Max 32-bit positive integer
    await _notificationService.showLocalNotification(
      id: id,
      title: 'High Value Deal Alert',
      body: 'This notification has action buttons for approval',
      data: {'notificationType': 'highValueDeal'},
      hasActions: true,
    );
    // The notification will be added via the stream listener
    markNeedsBuild();
  }

  /// Execute a notifications action (e.g., FAB button)
  String executeAction() {
    return _actionService.executeCommonAction();
  }

  /// Get notification type string from notification data
  /// Returns the notificationType value from data payload, or null if not found
  String? getNotificationTypeString(NotificationModel notification) {
    return notification.data?['notificationType']?.toString().toLowerCase();
  }

  /// Format timestamp to relative time string (e.g., "5m ago", "2h ago", "Just now")
  String formatNotificationTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }

  /// Get icon data for notification based on its type
  IconData getNotificationIcon(NotificationModel notification) {
    final notificationType = getNotificationTypeString(notification) ?? '';
    switch (notificationType) {
      case 'highvaluedeal':
      case 'high_value_deal':
        return Icons.trending_up_rounded;
      case 'dealmoved':
      case 'deal_moved':
        return Icons.swap_horiz_rounded;
      case 'opportunityrisk':
      case 'opportunity_risk':
        return Icons.warning_rounded;
      default:
        return Icons.notifications_active_rounded;
    }
  }

  /// Add dummy notifications for demo purposes (template_1)
  void addDummyNotifications() {
    if (notifications.isNotEmpty)
      return; // Don't add if notifications already exist

    final now = DateTime.now();
    final dummyNotifications = [
      NotificationModel(
        id: 'demo_1',
        title: 'High Value Deal Alert',
        body:
            'A new high-value deal worth \$50,000 has been created and requires your approval.',
        timestamp: now.subtract(const Duration(minutes: 5)),
        data: {'notificationType': 'highValueDeal'},
      ),
      NotificationModel(
        id: 'demo_2',
        title: 'Daily Summary',
        body:
            'You have 12 new leads, 5 deals in progress, and 3 pending approvals today.',
        timestamp: now.subtract(const Duration(hours: 2)),
        data: {'notificationType': 'dailySummary'},
      ),
      NotificationModel(
        id: 'demo_3',
        title: 'Deal Moved',
        body:
            'Deal #12345 has been moved from "Qualification" to "Proposal" stage.',
        timestamp: now.subtract(const Duration(hours: 5)),
        data: {'notificationType': 'dealMoved'},
      ),
      NotificationModel(
        id: 'demo_4',
        title: 'Opportunity Risk',
        body:
            'Deal #12340 has been in "Negotiation" stage for over 30 days. Consider following up.',
        timestamp: now.subtract(const Duration(days: 1)),
        data: {'notificationType': 'opportunityRisk'},
      ),
      NotificationModel(
        id: 'demo_5',
        title: 'New Lead Assigned',
        body:
            'A new lead "ABC Corporation" has been assigned to you. Review and contact them soon.',
        timestamp: now.subtract(const Duration(days: 2)),
        data: {'notificationType': 'dailySummary'},
      ),
      NotificationModel(
        id: 'demo_6',
        title: 'Payment Received',
        body:
            'Payment of \$15,000 has been received for Deal #12338. Great work!',
        timestamp: now.subtract(const Duration(days: 3)),
        data: {'notificationType': 'dailySummary'},
      ),
    ];

    for (final notification in dummyNotifications) {
      notifications.add(notification);
    }
    markNeedsBuild();
  }

  /// Handle notification tap
  void onNotificationTap(NotificationModel notification) {
    debugPrint('Notification tapped: ${notification.id}');
    // Add any notification tap logic here if needed
  }

  @override
  Future<void> load() async {
    // NotificationService should already be initialized at app startup
    // Just update status (FCM token may be available now if it wasn't before)
    // Re-setup listener in case it wasn't set up properly
    if (_notificationSubscription == null) {
      _setupNotificationListener();
    }

    // Reload cached notifications (in case new ones arrived)
    _loadCachedNotifications();

    // Just update status - no waiting
    _updateInitializationStatus();
    markNeedsBuild();
  }
}
