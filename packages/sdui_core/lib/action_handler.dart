import 'package:flutter/material.dart';
import 'package:sdui_models/sdui_models.dart';

/// Base class for handling actions triggered by SDUI components
///
/// Each template should implement its own ActionHandler that:
/// - Delegates navigation to existing routing system
/// - Uses existing controllers from core_app
/// - Respects template-specific business logic
abstract class ActionHandler {
  /// Handle an action triggered by a component
  ///
  /// [context] - BuildContext for navigation and theme access
  /// [action] - The action data to execute
  Future<void> handleAction(BuildContext context, ActionData action);

  /// Handle multiple actions (useful for batch operations)
  Future<void> handleActions(
    BuildContext context,
    List<ActionData> actions,
  ) async {
    for (final action in actions) {
      await handleAction(context, action);
    }
  }
}

