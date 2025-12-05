import 'package:flutter/material.dart';
import 'package:sdui_models/sdui_models.dart';

/// Registry for mapping component types to their widget builders
class WidgetRegistry {
  static final Map<String, Widget Function(Map<String, dynamic>)> _registry = {};

  /// Register a component type with its builder function
  static void register(
    String type,
    Widget Function(Map<String, dynamic>) builder,
  ) {
    _registry[type] = builder;
  }

  /// Build a widget from component JSON data
  static Widget build(Map<String, dynamic> componentJson) {
    final type = componentJson['type'] as String?;
    if (type == null || !_registry.containsKey(type)) {
      return _buildUnknownComponentFallback(type ?? 'unknown');
    }

    try {
      return _registry[type]!(componentJson);
    } catch (e, stackTrace) {
      debugPrint('Error building component of type "$type": $e');
      debugPrint('Stack trace: $stackTrace');
      return _buildErrorWidget(e, type);
    }
  }

  /// Build a widget from ComponentData
  static Widget buildFromComponentData(ComponentData componentData) {
    return build(componentData.toJson());
  }

  /// Check if a component type is registered
  static bool isRegistered(String type) {
    return _registry.containsKey(type);
  }

  /// Get all registered component types
  static List<String> getRegisteredTypes() {
    return _registry.keys.toList();
  }

  /// Clear all registrations (useful for testing)
  static void clear() {
    _registry.clear();
  }

  static Widget _buildUnknownComponentFallback(String type) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        border: Border.all(color: Colors.orange),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.warning, color: Colors.orange.shade700),
          const SizedBox(height: 8),
          Text(
            'Unknown Component',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.orange.shade900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Type: $type',
            style: TextStyle(
              fontSize: 12,
              color: Colors.orange.shade800,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildErrorWidget(Object error, String type) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.red.shade100,
        border: Border.all(color: Colors.red),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error, color: Colors.red.shade700),
          const SizedBox(height: 8),
          Text(
            'Component Error',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red.shade900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Type: $type',
            style: TextStyle(
              fontSize: 12,
              color: Colors.red.shade800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            error.toString(),
            style: TextStyle(
              fontSize: 10,
              color: Colors.red.shade700,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

