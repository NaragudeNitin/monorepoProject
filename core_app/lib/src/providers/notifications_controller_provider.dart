import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:core_app/src/common_handlers/parent_controller.dart';
import 'package:core_app/src/controllers/notifications_controller.dart';

class NotificationsControllerProvider extends StatefulWidget {
  final ParentControllerInput input;
  final Widget Function(NotificationsController) builder;

  const NotificationsControllerProvider({
    super.key,
    required this.input,
    required this.builder,
  });

  @override
  State<NotificationsControllerProvider> createState() => _NotificationsControllerProviderState();
}

class _NotificationsControllerProviderState extends State<NotificationsControllerProvider> {
  late final NotificationsController _controller = _getOrCreateController();
  late final Future<void> _loadFuture = _controller.load();

  NotificationsController _getOrCreateController() {
    print('NotificationsControllerProvider: Checking for existing instance...');
    
    // Try to find existing controller first
    if (Get.isRegistered<NotificationsController>()) {
      print('NotificationsControllerProvider: Found existing registered instance via Get.find()');
      final existingController = Get.find<NotificationsController>();
      print('NotificationsControllerProvider: Using existing instance with hash code: ${existingController.hashCode}');
      return existingController;
    }
    
    // If not found, create and register it
    print('NotificationsControllerProvider: No existing instance found, creating new one');
    print('NotificationsControllerProvider: Template name: ${widget.input.templateName}');
    final newController = NotificationsController(widget.input);
    Get.put(newController, permanent: true);
    print('NotificationsControllerProvider: New instance created and registered with hash code: ${newController.hashCode}');
    return newController;
  }

  @override
  void dispose() {
    // Don't dispose if it's a permanent registered instance
    // Only dispose if we created a temporary one (which we don't in this case)
    // Since we're using permanent: true, GetX will manage the lifecycle
    print('NotificationsControllerProvider: dispose called - controller is permanent, not disposing');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loadFuture,
      builder: (_, __) => Obx(() {
        // Depend on controller.uiVersion so provider rebuilds the subtree
        // ignore: unused_local_variable
        final _ = _controller.uiVersion.value;
        return widget.builder(_controller);
      }),
    );
  }
}


