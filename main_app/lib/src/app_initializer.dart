import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get.dart';
import 'routing/app_router.dart';
import 'config/app_config.dart';
import 'config/tenant_config_loader.dart';
import 'package:service_layer/service_layer.dart';
import 'package:core_app/core_app.dart';
import 'package:core_app/src/controllers/notifications_controller.dart';
import 'package:core_app/src/common_handlers/parent_controller.dart';

class AppInitializer {
  final AppConfig config;
  final NotificationService notificationService;
  final TenantConfigLoader _tenantConfigLoader = const TenantConfigLoader();
  TenantConfig? _tenantConfig;

  AppInitializer({AppConfig? config})
      : config = config ?? AppConfig.defaultConfig,
        notificationService = NotificationService() {
    debugPrint('AppInitializer: Created NotificationService instance');
  }

  TenantConfig? get tenantConfig => _tenantConfig;

  /// Initialize all app services
  /// This is called at app startup in main.dart
  Future<void> initializeServices() async {
    debugPrint('AppInitializer: Starting service initialization...');
    
    try {
      // Initialize NotificationService (FCM token generation happens here)
      debugPrint('AppInitializer: Initializing NotificationService...');
      await notificationService.initialize();
      
      if (notificationService.isInitialized) {
        debugPrint('AppInitializer: NotificationService initialized successfully');
        final token = notificationService.fcmToken;
        if (token != null) {
          debugPrint('AppInitializer: FCM Token available: $token');
        } else {
          debugPrint('AppInitializer: FCM Token will be generated asynchronously (iOS may need APNS token first)');
        }
      } else {
        debugPrint('AppInitializer: Warning - NotificationService initialization completed but isInitialized is false');
      }
      
      // Register NotificationsController globally (singleton pattern)
      // This ensures notifications persist across navigation
      if (!Get.isRegistered<NotificationsController>()) {
        debugPrint('AppInitializer: Registering NotificationsController globally...');
        final input = ParentControllerInput(templateName: config.templateName ?? 'default');
        final notificationsController = NotificationsController(input);
        Get.put(notificationsController, permanent: true);
        debugPrint('AppInitializer: NotificationsController registered successfully');
      } else {
        debugPrint('AppInitializer: NotificationsController already registered');
      }
    } catch (e, stackTrace) {
      debugPrint('AppInitializer: Error initializing services: ${e.toString()}');
      debugPrint('AppInitializer: Stack trace: ${stackTrace.toString()}');
      // Don't rethrow - allow app to continue even if notification service fails
      // The service will handle retries internally for FCM token generation
    }
    
    debugPrint('AppInitializer: Service initialization completed');
  }

  AppRouter createRouter() => AppRouter(
        templateName: config.templateName,
        tenantConfig: _tenantConfig,
      );
}
