import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform, debugPrint;
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/notifications/notification_model.dart';
import 'base_service.dart';
import 'notification_cache_service.dart';

// Conditional import for web notifications
import 'web_notification_stub.dart'
    if (dart.library.html) 'web_notification_web.dart' as web_notification;

/// Background message handler (must be top-level function)
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background message
  final messageId = message.messageId ?? 'unknown';
  debugPrint('Handling background message: $messageId');
  debugPrint('Background message title: ${message.notification?.title}');
  debugPrint('Background message body: ${message.notification?.body}');

  // Increment unread count in background (using SharedPreferences)
  // This runs in a separate isolate, so we can't access the NotificationService instance
  try {
    final prefs = await SharedPreferences.getInstance();
    final currentCount = prefs.getInt('notification_unread_count') ?? 0;
    await prefs.setInt('notification_unread_count', currentCount + 1);
    debugPrint(
        'Background handler: Incremented unread count to ${currentCount + 1}');
  } catch (e) {
    debugPrint(
        'Background handler: Error incrementing unread count: ${e.toString()}');
  }

  // For iOS: When app is in background, Firebase automatically shows the notification
  // in the notification center IF the FCM payload includes a 'notification' field
  // (not just 'data'). The notification will appear in the iOS notification center.
  //
  // For Android: When app is in background, Firebase automatically shows the notification
  // We don't need to manually show it here, but we can log it for debugging
  // The notification will be shown automatically by the system
}

class NotificationService extends BaseService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  final NotificationCacheService _cacheService = NotificationCacheService();

  final StreamController<NotificationModel> _notificationController =
      StreamController<NotificationModel>.broadcast();

  Stream<NotificationModel> get notificationStream =>
      _notificationController.stream;

  // Unread count tracking
  final RxInt _unreadCount = 0.obs;
  final StreamController<int> _unreadCountController =
      StreamController<int>.broadcast();

  /// Get unread count as RxInt (for GetX/SafeObx)
  RxInt get unreadCount => _unreadCount;

  /// Get unread count as int
  int get unreadCountValue => _unreadCount.value;

  /// Stream of unread count changes (for non-GetX usage)
  Stream<int> get unreadCountStream => _unreadCountController.stream;

  static const String _unreadCountKey = 'notification_unread_count';

  String? _fcmToken;
  bool _isInitialized = false;
  int _notificationIdCounter = 0;
  Timer? _syncTimer;

  String? get fcmToken => _fcmToken;
  bool get isInitialized => _isInitialized;

  /// Get the notification cache service
  NotificationCacheService get cacheService => _cacheService;

  /// Add notification to stream and cache it
  /// This ensures all notifications are cached for later retrieval
  void _addNotificationToStreamAndCache(NotificationModel notification) {
    debugPrint(
        'NotificationService: _addNotificationToStreamAndCache called - title: ${notification.title}');
    // Cache the notification - DISABLED
    // _cacheService.addNotification(notification);
    // Emit to stream
    debugPrint('NotificationService: Adding notification to stream...');
    _notificationController.add(notification);
    debugPrint(
        'NotificationService: Notification added to stream, incrementing count...');
    // Increment unread count
    _incrementUnreadCount();
    debugPrint('NotificationService: ✅ Notification processing complete');
  }

  /// Generate a safe 32-bit integer ID for notifications
  /// Android requires notification IDs to fit in a 32-bit integer
  int _generateSafeNotificationId() {
    // Use a counter that wraps around to stay within 32-bit range
    _notificationIdCounter = (_notificationIdCounter + 1) % 2147483647;
    return _notificationIdCounter;
  }

  /// Convert a string ID or timestamp to a safe 32-bit integer
  int _parseSafeNotificationId(String? id) {
    if (id == null || id.isEmpty) {
      return _generateSafeNotificationId();
    }

    // Try to parse as integer first
    final parsed = int.tryParse(id);
    if (parsed != null && parsed >= -2147483648 && parsed <= 2147483647) {
      return parsed;
    }

    // If it's a timestamp or too large, use hash/modulo to fit in 32-bit range
    // Use absolute value and modulo to ensure it's positive and within range
    final hash = id.hashCode;
    return (hash.abs() % 2147483647);
  }

  /// Initialize notification service
  /// This is called at app startup via AppInitializer
  /// FCM token generation happens during this initialization
  Future<void> initialize() async {
    if (_isInitialized) {
      debugPrint('NotificationService: Already initialized, skipping');
      return;
    }

    try {
      debugPrint('NotificationService: Starting initialization...');

      // Wait a brief moment to ensure Firebase is fully initialized
      // (Firebase is initialized in main.dart before this is called)
      await Future.delayed(const Duration(milliseconds: 100));

      // Check if Firebase Messaging is available
      try {
        // This will throw if Firebase isn't ready, but we'll catch and continue
        await FirebaseMessaging.instance.getToken();
        debugPrint('NotificationService: Firebase Messaging is available');
      } catch (e) {
        // Safely handle errors - convert to string to avoid JavaScript object issues
        debugPrint(
            'NotificationService: Warning - Firebase Messaging check failed: ${e.toString()}');
        debugPrint(
            'NotificationService: Continuing initialization anyway (may work after Firebase init)');
        // Continue anyway - Firebase might still be initializing
      }

      // Initialize Firebase Messaging
      debugPrint('NotificationService: Initializing Firebase Messaging...');
      await _initializeFirebaseMessaging();

      // Initialize Local Notifications
      debugPrint('NotificationService: Initializing Local Notifications...');
      await _initializeLocalNotifications();

      // Request permissions
      debugPrint('NotificationService: Requesting permissions...');
      await requestPermissions();

      // Get FCM token (this may take time on iOS if APNS token isn't ready)
      debugPrint('NotificationService: Getting FCM token...');
      await _getFCMToken();

      // Setup message handlers
      debugPrint('NotificationService: Setting up message handlers...');
      _setupMessageHandlers();

      // Load unread count from persistence
      await _loadUnreadCount();

      // Also sync count periodically in case background notifications arrived
      // This ensures count is up to date when app resumes
      _syncUnreadCountPeriodically();

      _isInitialized = true;
      debugPrint('NotificationService: ✅ Initialized successfully');

      // Log FCM token status
      if (_fcmToken != null) {
        debugPrint('NotificationService: FCM Token: $_fcmToken');
      } else {
        debugPrint(
            'NotificationService: FCM Token not available yet (may be generated asynchronously, especially on iOS)');
      }
    } catch (e, stackTrace) {
      // Safely handle errors - convert to string to avoid JavaScript object issues
      final errorMessage = e.toString();
      final stackMessage = stackTrace.toString();
      debugPrint(
          'NotificationService: ❌ Error during initialization: $errorMessage');
      if (stackMessage.isNotEmpty) {
        debugPrint('NotificationService: Stack trace: $stackMessage');
      }
      // Don't set _isInitialized to true if there was an error
      // The service will handle retries internally for FCM token generation
    }
  }

  Future<void> _initializeFirebaseMessaging() async {
    // Set background message handler (only for non-web platforms)
    // Web uses service worker for background messages
    if (!kIsWeb) {
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    }

    // Configure settings
    await _firebaseMessaging.setAutoInitEnabled(true);

    // For web, set the VAPID key if available
    if (kIsWeb) {
      try {
        // The VAPID key should be configured in Firebase Console
        // Firebase Messaging will automatically use it from the service worker
        debugPrint(
            'Web push notifications initialized - service worker should handle background messages');
      } catch (e) {
        // Safely handle errors - convert to string to avoid JavaScript object issues
        debugPrint(
            'Note: VAPID key configuration may be needed in Firebase Console: ${e.toString()}');
      }
    }
  }

  Future<void> _initializeLocalNotifications() async {
    // Skip local notifications initialization on web
    // Web uses browser notifications via Firebase Messaging
    if (kIsWeb) {
      debugPrint('Skipping local notifications initialization on web');
      return;
    }

    try {
      debugPrint('Initializing local notifications...');
      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      // iOS notification categories with actions will be registered when showing notifications
      // using categoryIdentifier in DarwinNotificationDetails
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      final initialized = await _localNotifications.initialize(
        initSettings,
        onDidReceiveNotificationResponse: _onNotificationTapped,
      );
      debugPrint('Local notifications initialized: $initialized');

      // Create notification channel for Android
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
        debugPrint('Creating Android notification channel...');
        const androidChannel = AndroidNotificationChannel(
          'high_importance_channel',
          'High Importance Notifications',
          description: 'This channel is used for important notifications.',
          importance: Importance.high,
        );

        final androidImplementation =
            _localNotifications.resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>();

        if (androidImplementation != null) {
          await androidImplementation.createNotificationChannel(androidChannel);
          debugPrint('Android notification channel created successfully');
        } else {
          debugPrint('Warning: Android implementation not available');
        }
      }

      // Register iOS notification categories with actions
      // Note: iOS categories are registered through the initialization settings
      // The categoryIdentifier in DarwinNotificationDetails will reference these categories
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        debugPrint(
            'iOS notification categories will be registered via categoryIdentifier');
        // Categories are automatically handled when using categoryIdentifier
        // in DarwinNotificationDetails when showing notifications
      }
    } catch (e, stackTrace) {
      debugPrint('Error initializing local notifications: ${e.toString()}');
      debugPrint('Stack trace: ${stackTrace.toString()}');
      rethrow;
    }
  }

  Future<void> requestPermissions() async {
    if (kIsWeb) {
      // For web, request notification permission explicitly
      try {
        final settings = await _firebaseMessaging.requestPermission(
          alert: true,
          badge: true,
          sound: true,
          provisional: false,
        );

        if (settings.authorizationStatus == AuthorizationStatus.authorized) {
          debugPrint('User granted notification permission for web');
        } else if (settings.authorizationStatus ==
            AuthorizationStatus.provisional) {
          debugPrint(
              'User granted provisional notification permission for web');
        } else {
          debugPrint('User declined notification permission for web');
        }
      } catch (e) {
        // Safely handle errors - convert to string to avoid JavaScript object issues
        debugPrint(
            'Error requesting web notification permission: ${e.toString()}');
      }
      return;
    }

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      // Request permissions from Firebase Messaging (for remote notifications)
      final settings = await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        debugPrint('User granted notification permission');
      } else if (settings.authorizationStatus ==
          AuthorizationStatus.provisional) {
        debugPrint('User granted provisional notification permission');
      } else {
        debugPrint('User declined notification permission');
      }

      // Also request permissions from local notifications plugin (for local notifications)
      // This ensures notifications show in the notification center
      final iosImplementation =
          _localNotifications.resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();

      if (iosImplementation != null) {
        final requested = await iosImplementation.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        debugPrint('iOS local notification permissions requested: $requested');
      }
    }

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      final androidImplementation =
          _localNotifications.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      await androidImplementation?.requestNotificationsPermission();
    }
  }

  Future<void> _getFCMToken() async {
    try {
      // On iOS, we need to get the APNS token first before getting FCM token
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        debugPrint('NotificationService: iOS - Getting APNS token first...');
        String? apnsToken;

        // At app startup, try harder to get APNS token
        // Retry up to 20 times with increasing delays (total ~2 minutes max wait)
        for (int i = 0; i < 20; i++) {
          apnsToken = await _firebaseMessaging.getAPNSToken();
          if (apnsToken != null) {
            debugPrint(
                'NotificationService: iOS - APNS token obtained: ${apnsToken.substring(0, 20)}...');
            break;
          }
          // Wait a bit and retry (exponential backoff, max 6 seconds per retry)
          final delayMs = 500 * (i + 1);
          final delay = Duration(milliseconds: delayMs > 6000 ? 6000 : delayMs);
          debugPrint(
              'NotificationService: iOS - APNS token not available yet, retrying in ${delay.inMilliseconds}ms (attempt ${i + 1}/20)');
          await Future.delayed(delay);
        }

        if (apnsToken == null) {
          debugPrint(
              'NotificationService: iOS - APNS token not available after retries, will retry FCM token asynchronously');
          // Schedule a retry after a longer delay (this happens in background)
          Future.delayed(Duration(seconds: 5), () {
            _getFCMTokenWithRetry();
          });
          // Don't return - try to get FCM token anyway, it might work
          debugPrint(
              'NotificationService: Attempting to get FCM token without APNS token (may fail on iOS)');
        }
      }

      // Get FCM token (works for all platforms, but iOS needs APNS token first)
      debugPrint('NotificationService: Attempting to get FCM token...');
      _fcmToken = await _firebaseMessaging.getToken();
      if (_fcmToken != null) {
        debugPrint(
            'NotificationService: ✅ FCM Token obtained at app startup: $_fcmToken');
      } else {
        debugPrint(
            'NotificationService: FCM Token is null - may need Firebase configuration or APNS token (iOS)');
        // On iOS, if we still don't have token, schedule retry
        if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
          debugPrint(
              'NotificationService: Scheduling FCM token retry for iOS...');
          Future.delayed(Duration(seconds: 5), () {
            _getFCMTokenWithRetry();
          });
        }
      }

      // Listen for token refresh (this will update _fcmToken when it becomes available)
      _firebaseMessaging.onTokenRefresh.listen((newToken) {
        _fcmToken = newToken;
        debugPrint('NotificationService: FCM Token refreshed: $newToken');
        // You can send this token to your backend here
      });
    } catch (e, stackTrace) {
      // Safely handle errors - convert to string to avoid JavaScript object issues
      final errorMessage = e.toString();
      final stackMessage = stackTrace.toString();
      debugPrint('NotificationService: Error getting FCM token: $errorMessage');
      if (stackMessage.isNotEmpty) {
        debugPrint('NotificationService: Stack trace: $stackMessage');
      }

      // On iOS, if APNS token error, retry after a delay
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        debugPrint(
            'NotificationService: iOS - APNS token error, will retry in 5 seconds');
        Future.delayed(Duration(seconds: 5), () {
          _getFCMTokenWithRetry();
        });
      }
      // This might fail if Firebase is not properly configured, but we can still use local notifications
    }
  }

  /// Retry getting FCM token (used for iOS when APNS token becomes available later)
  Future<void> _getFCMTokenWithRetry() async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      // Check if APNS token is now available
      final apnsToken = await _firebaseMessaging.getAPNSToken();
      if (apnsToken == null) {
        debugPrint(
            'iOS: APNS token still not available, will retry again later');
        Future.delayed(Duration(seconds: 10), () {
          _getFCMTokenWithRetry();
        });
        return;
      }
      debugPrint('iOS: APNS token now available, getting FCM token...');
    }

    try {
      _fcmToken = await _firebaseMessaging.getToken();
      if (_fcmToken != null) {
        debugPrint(
            'NotificationService: FCM Token obtained after retry: $_fcmToken');
      }
    } catch (e) {
      debugPrint('Error getting FCM token after retry: ${e.toString()}');
      // Retry again after longer delay if still failing
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        Future.delayed(Duration(seconds: 10), () {
          _getFCMTokenWithRetry();
        });
      }
    }
  }

  void _setupMessageHandlers() {
    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final messageId = message.messageId ?? 'unknown';
      debugPrint('Received foreground message: $messageId');
      debugPrint('Foreground message title: ${message.notification?.title}');
      debugPrint('Foreground message body: ${message.notification?.body}');
      debugPrint('Foreground message data: ${message.data}');
      _handleForegroundMessage(message);
    });

    // Handle notification tap when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      final messageId = message.messageId ?? 'unknown';
      debugPrint('Notification tapped (background): $messageId');
      _handleNotificationTap(message);
    });

    // Handle notification tap when app is terminated
    _firebaseMessaging.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        final messageId = message.messageId ?? 'unknown';
        debugPrint('Notification tapped (terminated): $messageId');
        _handleNotificationTap(message);
      }
    }).catchError((e) {
      // Safely handle errors - convert to string to avoid JavaScript object issues
      debugPrint('Error getting initial message: ${e.toString()}');
    });
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    try {
      debugPrint('_handleForegroundMessage: Processing message...');
      final notification = NotificationModel.fromRemoteMessage({
        'messageId': message.messageId,
        'notification': {
          'title': message.notification?.title,
          'body': message.notification?.body,
        },
        'data': message.data,
      });
      debugPrint(
          '_handleForegroundMessage: Notification model created - title: ${notification.title}, body: ${notification.body}');

      // On web, show browser notification for foreground messages
      if (kIsWeb) {
        debugPrint(
            '_handleForegroundMessage: Web platform, showing browser notification');
        _addNotificationToStreamAndCache(notification);
        await _showWebNotification(
          title: notification.title,
          body: notification.body,
          data: notification.data,
        );
        return;
      }

      // On mobile, show local notification for foreground messages
      // showLocalNotification already adds to the stream, so we don't need to add again
      debugPrint(
          '_handleForegroundMessage: Mobile platform, showing local notification');
      final notificationId = _parseSafeNotificationId(notification.id);
      debugPrint(
          '_handleForegroundMessage: Parsed notification ID: $notificationId');

      // Check if notification should have action buttons
      final hasActions = notification.data?['hasActions'] == 'true' ||
          notification.data?['hasActions'] == true ||
          notification.data?['notificationType'] == 'highValueDeal';

      await showLocalNotification(
        id: notificationId,
        title: notification.title,
        body: notification.body,
        data: notification.data,
        hasActions: hasActions,
      );
      debugPrint('_handleForegroundMessage: Local notification shown');
    } catch (e, stackTrace) {
      debugPrint(
          '_handleForegroundMessage: Error handling foreground message: ${e.toString()}');
      debugPrint(
          '_handleForegroundMessage: Stack trace: ${stackTrace.toString()}');
    }
  }

  void _handleNotificationTap(RemoteMessage message) {
    final notification = NotificationModel.fromRemoteMessage({
      'messageId': message.messageId,
      'notification': {
        'title': message.notification?.title,
        'body': message.notification?.body,
      },
      'data': message.data,
    });

    // Add to stream but don't increment count (background handler already incremented it)
    // Just sync the count from SharedPreferences to ensure it's up to date
    _syncUnreadCountFromStorage();
    _notificationController.add(notification);
    // You can add navigation logic here based on notification data
  }

  /// Sync unread count from SharedPreferences (useful after app resumes from background)
  Future<void> _syncUnreadCountFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCount = prefs.getInt(_unreadCountKey) ?? 0;
      if (savedCount != _unreadCount.value) {
        _unreadCount.value = savedCount;
        if (!_unreadCountController.isClosed) {
          _unreadCountController.add(savedCount);
        }
        debugPrint(
            'NotificationService: Synced unread count from storage: $savedCount');
      }
    } catch (e) {
      debugPrint(
          'NotificationService: Error syncing unread count: ${e.toString()}');
    }
  }

  void _onNotificationTapped(NotificationResponse response) {
    debugPrint(
        'Local notification tapped: id=${response.id}, actionId=${response.actionId}, payload=${response.payload}');

    // Handle action button clicks
    if (response.actionId != null && response.actionId!.isNotEmpty) {
      debugPrint('Action button clicked: ${response.actionId}');

      // Parse payload to get notification data
      Map<String, dynamic>? notificationData;
      if (response.payload != null && response.payload!.isNotEmpty) {
        try {
          // Payload might be a JSON string or a data map
          notificationData = <String, dynamic>{'action': response.actionId};
        } catch (e) {
          debugPrint('Error parsing notification payload: ${e.toString()}');
        }
      }

      // Create notification model with action
      final notification = NotificationModel(
        id: response.id?.toString() ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        title: 'Action: ${response.actionId}',
        body: 'User selected: ${response.actionId}',
        data: notificationData ?? {'action': response.actionId},
        timestamp: DateTime.now(),
        type: NotificationType.inApp,
      );

      // Emit to stream so UI can handle the action
      _addNotificationToStreamAndCache(notification);
    } else {
      // Regular notification tap (not an action button)
      debugPrint('Notification tapped (regular tap)');
      // You can add navigation logic here
    }
  }

  /// Show a browser notification on web
  Future<void> _showWebNotification({
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    if (!kIsWeb) return;

    try {
      // Check if Notification API is available
      if (!await _checkWebNotificationPermission()) {
        debugPrint('Web notification permission not granted');
        return;
      }

      // Create notification options
      final notificationOptions = {
        'body': body,
        'icon': '/icons/Icon-192.png',
        'badge': '/icons/Icon-192.png',
        'tag': data?['messageId']?.toString() ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        'data': data ?? {},
        'requireInteraction': false,
        'silent': false,
      };

      // Show notification using browser API
      // Note: This uses dart:html which is only available on web
      // We'll use a platform channel or JS interop approach
      await _showBrowserNotification(title, notificationOptions);

      debugPrint('Web browser notification shown: $title');
    } catch (e) {
      debugPrint('Error showing web browser notification: ${e.toString()}');
    }
  }

  /// Check if web notification permission is granted
  Future<bool> _checkWebNotificationPermission() async {
    if (!kIsWeb) return false;

    try {
      // Use dynamic to access browser APIs
      final permission = await _getNotificationPermission();
      return permission == 'granted';
    } catch (e) {
      debugPrint('Error checking web notification permission: ${e.toString()}');
      return false;
    }
  }

  /// Get notification permission status (web only)
  Future<String> _getNotificationPermission() async {
    if (!kIsWeb) return 'denied';

    try {
      // Use web notification helper to check permission
      final permission = await web_notification.getNotificationPermission();
      return permission;
    } catch (e) {
      debugPrint('Error getting notification permission: ${e.toString()}');
      return 'denied';
    }
  }

  /// Show browser notification using JS interop
  Future<void> _showBrowserNotification(
      String title, Map<String, dynamic> options) async {
    if (!kIsWeb) return;

    try {
      await web_notification.showBrowserNotification(title, options);
    } catch (e) {
      debugPrint('Error in _showBrowserNotification: ${e.toString()}');
    }
  }

  /// Show a local/in-app notification
  /// [hasActions] - If true, adds Accept/Reject action buttons
  Future<void> showLocalNotification({
    required int id,
    required String title,
    required String body,
    Map<String, dynamic>? data,
    bool hasActions = false,
  }) async {
    // On web, use browser notifications API
    if (kIsWeb) {
      try {
        // Emit to stream first
        final notificationModel = NotificationModel.fromLocalNotification(
          id: id.toString(),
          title: title,
          body: body,
          data: data,
        );
        _addNotificationToStreamAndCache(notificationModel);

        // Show browser notification
        await _showWebNotification(
          title: title,
          body: body,
          data: data,
        );
      } catch (e) {
        // Safely handle errors - convert to string to avoid JavaScript object issues
        debugPrint('Error showing web notification: ${e.toString()}');
      }
      return;
    }

    try {
      // Check if local notifications are initialized
      if (!_isInitialized) {
        debugPrint(
            'Warning: Local notifications not initialized, attempting to initialize...');
        await _initializeLocalNotifications();
      }

      // Define action buttons for Accept and Reject
      const acceptAction = AndroidNotificationAction(
        'accept',
        'Accept',
        titleColor: Color(0xFF4CAF50),
        showsUserInterface: false,
      );

      const rejectAction = AndroidNotificationAction(
        'reject',
        'Reject',
        titleColor: Color(0xFFF44336),
        showsUserInterface: false,
      );

      final androidDetails = AndroidNotificationDetails(
        'high_importance_channel',
        'High Importance Notifications',
        channelDescription: 'This channel is used for important notifications.',
        importance: Importance.high,
        priority: Priority.high,
        showWhen: true,
        actions: hasActions ? [acceptAction, rejectAction] : null,
      );

      // iOS action buttons
      // For iOS, notifications will show in notification center if permissions are granted
      // presentAlert: true ensures the notification appears as an alert/banner
      final iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        categoryIdentifier: hasActions ? 'DEAL_APPROVAL' : null,
      );

      final notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      debugPrint(
          'Showing local notification: id=$id, title=$title, body=$body');
      await _localNotifications.show(
        id,
        title,
        body,
        notificationDetails,
        payload: data?.toString(),
      );
      debugPrint('Local notification shown successfully');

      // Emit to stream
      final notification = NotificationModel.fromLocalNotification(
        id: id.toString(),
        title: title,
        body: body,
        data: data,
      );
      _addNotificationToStreamAndCache(notification);
    } catch (e, stackTrace) {
      debugPrint('Error showing local notification: ${e.toString()}');
      debugPrint('Stack trace: ${stackTrace.toString()}');
      // Still emit to stream even if showing fails
      try {
        final notification = NotificationModel.fromLocalNotification(
          id: id.toString(),
          title: title,
          body: body,
          data: data,
        );
        _addNotificationToStreamAndCache(notification);
      } catch (streamError) {
        debugPrint(
            'Error adding notification to stream: ${streamError.toString()}');
      }
    }
  }

  /// Subscribe to a topic
  Future<void> subscribeToTopic(String topic) async {
    try {
      await _firebaseMessaging.subscribeToTopic(topic);
      debugPrint('Subscribed to topic: $topic');
    } catch (e) {
      // Safely handle errors - convert to string to avoid JavaScript object issues
      debugPrint('Error subscribing to topic: ${e.toString()}');
    }
  }

  /// Unsubscribe from a topic
  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic(topic);
      debugPrint('Unsubscribed from topic: $topic');
    } catch (e) {
      // Safely handle errors - convert to string to avoid JavaScript object issues
      debugPrint('Error unsubscribing from topic: ${e.toString()}');
    }
  }

  /// Delete FCM token
  Future<void> deleteToken() async {
    try {
      await _firebaseMessaging.deleteToken();
      _fcmToken = null;
      debugPrint('FCM token deleted');
    } catch (e) {
      // Safely handle errors - convert to string to avoid JavaScript object issues
      debugPrint('Error deleting FCM token: ${e.toString()}');
    }
  }

  /// Load unread count from SharedPreferences
  Future<void> _loadUnreadCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCount = prefs.getInt(_unreadCountKey) ?? 0;
      _unreadCount.value = savedCount;
      // Emit initial value to stream so listeners get the current count
      if (!_unreadCountController.isClosed) {
        _unreadCountController.add(savedCount);
      }
      debugPrint(
          'NotificationService: Loaded unread count from storage: $savedCount');
    } catch (e) {
      debugPrint(
          'NotificationService: Error loading unread count: ${e.toString()}');
      _unreadCount.value = 0;
      if (!_unreadCountController.isClosed) {
        _unreadCountController.add(0);
      }
    }
  }

  /// Save unread count to SharedPreferences
  Future<void> _saveUnreadCount(int count) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_unreadCountKey, count);
      debugPrint('NotificationService: Saved unread count to storage: $count');
    } catch (e) {
      debugPrint(
          'NotificationService: Error saving unread count: ${e.toString()}');
    }
  }

  /// Increment unread count
  void _incrementUnreadCount() {
    _unreadCount.value++;
    if (!_unreadCountController.isClosed) {
      _unreadCountController.add(_unreadCount.value);
    }
    _saveUnreadCount(_unreadCount.value);
    debugPrint(
        'NotificationService: ✅ Unread count incremented to: ${_unreadCount.value}');
  }

  /// Reset unread count to zero
  void resetUnreadCount() {
    _unreadCount.value = 0;
    if (!_unreadCountController.isClosed) {
      _unreadCountController.add(0);
    }
    _saveUnreadCount(0);
    debugPrint('NotificationService: Unread count reset to 0');
  }

  /// Decrement unread count (if needed for marking individual notifications as read)
  void decrementUnreadCount() {
    if (_unreadCount.value > 0) {
      _unreadCount.value--;
      if (!_unreadCountController.isClosed) {
        _unreadCountController.add(_unreadCount.value);
      }
      _saveUnreadCount(_unreadCount.value);
      debugPrint(
          'NotificationService: Unread count decremented to: ${_unreadCount.value}');
    }
  }

  /// Periodically sync unread count from storage (in case background notifications arrived)
  void _syncUnreadCountPeriodically() {
    // Sync every 2 seconds to catch background notifications
    _syncTimer?.cancel();
    _syncTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (!_isInitialized) {
        timer.cancel();
        return;
      }
      _syncUnreadCountFromStorage();
    });
  }

  void dispose() {
    _syncTimer?.cancel();
    _notificationController.close();
    _unreadCountController.close();
  }
}
