import 'package:flutter/material.dart';
import 'package:sdui_models/sdui_models.dart';
import '../action_handler.dart';

/// Wraps a widget with action listeners based on ActionBindings
class ActionWrapper extends StatelessWidget {
  final Widget child;
  final List<ActionBinding> actions;
  final ActionHandler actionHandler;

  const ActionWrapper({
    super.key,
    required this.child,
    required this.actions,
    required this.actionHandler,
  });

  @override
  Widget build(BuildContext context) {
    Widget wrapped = child;

    // Apply actions in reverse order so the first action is the outermost wrapper
    for (final binding in actions.reversed) {
      wrapped = _wrapWithAction(context, wrapped, binding);
    }

    return wrapped;
  }

  Widget _wrapWithAction(
    BuildContext context,
    Widget child,
    ActionBinding binding,
  ) {
    switch (binding.trigger) {
      case 'onTap':
        return GestureDetector(
          onTap: () => actionHandler.handleAction(context, binding.action),
          child: child,
        );
      case 'onLongPress':
        return GestureDetector(
          onLongPress: () =>
              actionHandler.handleAction(context, binding.action),
          child: child,
        );
      case 'onDoubleTap':
        return GestureDetector(
          onDoubleTap: () =>
              actionHandler.handleAction(context, binding.action),
          child: child,
        );
      case 'onSubmit':
        // For form submissions, the child widget should handle this
        // This is a placeholder - actual form widgets should handle onSubmit
        return child;
      default:
        // For unknown triggers, wrap with a generic tap handler
        debugPrint('Unknown action trigger: ${binding.trigger}');
        return GestureDetector(
          onTap: () => actionHandler.handleAction(context, binding.action),
          child: child,
        );
    }
  }
}
