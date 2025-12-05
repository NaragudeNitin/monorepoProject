import 'package:core_app/src/controllers/notifications_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:core_app/src/common_handlers/parent_controller.dart';

abstract class NotificationBase extends StatefulWidget {
  const NotificationBase({super.key});

  /// Get or create NotificationsController from GetX
  /// This ensures a single instance persists across navigation
  NotificationsController get controller {
    print('NotificationsController: controller getter accessed - checking for existing instance...');
    // Try to find existing controller
    if (Get.isRegistered<NotificationsController>()) {
      print('NotificationsController: Using Get.find() - Found existing registered instance');
      NotificationsController f = Get.find();
      print('NotificationsController: Successfully retrieved instance via Get.find()');
      print('NotificationsController: Retrieved instance hash code: ${f.hashCode}');
      return f;
    }
    
    // If not found, create and register it
    // Use default input - notifications are app-wide, not template-specific
    print('NotificationsController: Not registered yet, creating new instance');
    final input = ParentControllerInput(templateName: 'default');
    final controller = NotificationsController(input);
    Get.put(controller, permanent: true);
    print('NotificationsController: New instance created and registered');
    return controller;

    
  }
}
