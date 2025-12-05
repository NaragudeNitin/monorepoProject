import 'package:flutter/material.dart';
import 'package:sdui_models/sdui_models.dart';
import '../widget_registry.dart';
import '../action_handler.dart';
import 'action_wrapper.dart';

/// Builds a widget from ComponentData, handling children and actions
class DynamicComponentBuilder extends StatelessWidget {
  final ComponentData componentData;
  final ActionHandler actionHandler;

  const DynamicComponentBuilder({
    super.key,
    required this.componentData,
    required this.actionHandler,
  });

  @override
  Widget build(BuildContext context) {
    // Build the base widget from the registry
    final baseWidget = WidgetRegistry.buildFromComponentData(componentData);

    // If there are children, we need to handle them specially
    // Most components will handle their own children, but we provide a fallback
    Widget widget = baseWidget;

    // If component has children and the base widget doesn't handle them,
    // wrap in a Column (this is a fallback - components should handle their own children)
    if (componentData.children != null && componentData.children!.isNotEmpty) {
      // Check if the widget is a Container or similar that can have a child
      // For now, we'll let components handle their own children structure
      // This is a placeholder for future enhancement
    }

    // Wrap with actions if present
    if (componentData.actions != null && componentData.actions!.isNotEmpty) {
      widget = ActionWrapper(
        actions: componentData.actions!,
        actionHandler: actionHandler,
        child: widget,
      );
    }

    return widget;
  }
}
