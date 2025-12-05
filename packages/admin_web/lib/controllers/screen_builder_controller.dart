import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:sdui_models/sdui_models.dart';
import 'package:service_layer/service_layer.dart';

/// Controller for managing screen builder state
class ScreenBuilderController extends ChangeNotifier {
  List<ComponentData> components = [];
  ComponentData? selectedComponent;
  String? screenId;
  String? tenantId;
  String version = '1.0';

  /// Add a new component to the screen
  void addComponent(String type, {Map<String, dynamic>? defaultProps}) {
    final component = ComponentData(
      id: 'comp_${DateTime.now().millisecondsSinceEpoch}',
      type: type,
      props: defaultProps ?? {},
    );
    components.add(component);
    selectedComponent = component;
    notifyListeners();
  }

  /// Remove a component by ID
  void removeComponent(String id) {
    components.removeWhere((comp) => comp.id == id);
    if (selectedComponent?.id == id) {
      selectedComponent = null;
    }
    notifyListeners();
  }

  /// Update a component's property
  void updateComponentProperty(String componentId, String key, dynamic value) {
    final component = components.firstWhere(
      (comp) => comp.id == componentId,
      orElse: () => throw Exception('Component not found'),
    );

    final updatedProps = Map<String, dynamic>.from(component.props);
    updatedProps[key] = value;

    final updatedComponent = ComponentData(
      id: component.id,
      type: component.type,
      props: updatedProps,
      children: component.children,
      actions: component.actions,
    );

    final index = components.indexWhere((comp) => comp.id == componentId);
    components[index] = updatedComponent;

    if (selectedComponent?.id == componentId) {
      selectedComponent = updatedComponent;
    }

    notifyListeners();
  }

  /// Reorder components
  void reorderComponents(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final component = components.removeAt(oldIndex);
    components.insert(newIndex, component);
    notifyListeners();
  }

  /// Select a component
  void selectComponent(String? componentId) {
    if (componentId == null) {
      selectedComponent = null;
    } else {
      selectedComponent = components.firstWhere(
        (comp) => comp.id == componentId,
        orElse: () => throw Exception('Component not found'),
      );
    }
    notifyListeners();
  }

  /// Add an action to a component
  void addAction(String componentId, ActionBinding action) {
    final component = components.firstWhere(
      (comp) => comp.id == componentId,
      orElse: () => throw Exception('Component not found'),
    );

    final updatedActions = component.actions != null
        ? List<ActionBinding>.from(component.actions!)
        : <ActionBinding>[];
    updatedActions.add(action);

    final updatedComponent = ComponentData(
      id: component.id,
      type: component.type,
      props: component.props,
      children: component.children,
      actions: updatedActions,
    );

    final index = components.indexWhere((comp) => comp.id == componentId);
    components[index] = updatedComponent;

    if (selectedComponent?.id == componentId) {
      selectedComponent = updatedComponent;
    }

    notifyListeners();
  }

  /// Remove an action from a component
  void removeAction(String componentId, int actionIndex) {
    final component = components.firstWhere(
      (comp) => comp.id == componentId,
      orElse: () => throw Exception('Component not found'),
    );

    final updatedActions = component.actions != null
        ? List<ActionBinding>.from(component.actions!)
        : <ActionBinding>[];
    updatedActions.removeAt(actionIndex);

    final updatedComponent = ComponentData(
      id: component.id,
      type: component.type,
      props: component.props,
      children: component.children,
      actions: updatedActions.isEmpty ? null : updatedActions,
    );

    final index = components.indexWhere((comp) => comp.id == componentId);
    components[index] = updatedComponent;

    if (selectedComponent?.id == componentId) {
      selectedComponent = updatedComponent;
    }

    notifyListeners();
  }

  /// Save screen configuration to backend
  Future<void> saveScreen(String screenId, String tenantId) async {
    this.screenId = screenId;
    this.tenantId = tenantId;

    final config = ScreenConfig(
      screenId: screenId,
      tenantId: tenantId,
      components: components,
      version: version,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      metadata: {
        'title': screenId,
        'description': 'Screen created via Admin Web CRM',
      },
    );

    // Log the JSON data of the implemented UI
    final jsonData = jsonEncode(config.toJson());
    debugPrint('=' * 80);
    debugPrint('SDUI Screen JSON Data:');
    debugPrint('=' * 80);
    // Pretty print JSON for better readability
    final jsonObject = jsonDecode(jsonData);
    final prettyJson = const JsonEncoder.withIndent('  ').convert(jsonObject);
    debugPrint(prettyJson);
    debugPrint('=' * 80);

    // Use localhost for local development
    final repository = ScreenRepository(
      baseUrl: 'http://localhost:3000/api/brand',
    );
    try {
      await repository.saveScreenConfig(config: config, tenantId: tenantId);
    } catch (e) {
      // If screen doesn't exist, create it
      await repository.createScreenConfig(config: config, tenantId: tenantId);
    }
  }

  /// Load screen configuration from backend
  Future<void> loadScreen(String screenId, String? tenantId) async {
    this.screenId = screenId;
    this.tenantId = tenantId;

    // Use localhost for local development
    final repository = ScreenRepository(
      baseUrl: 'http://localhost:3000/api/brand',
    );
    final config = await repository.fetchScreenConfig(
      screenId: screenId,
      tenantId: tenantId,
    );

    components = config.components;
    version = config.version;
    selectedComponent = null;
    notifyListeners();
  }

  /// Clear all components
  void clear() {
    components.clear();
    selectedComponent = null;
    screenId = null;
    tenantId = null;
    version = '1.0';
    notifyListeners();
  }

  /// Export screen configuration as JSON
  Map<String, dynamic> exportToJson() {
    final config = ScreenConfig(
      screenId: screenId ?? 'untitled',
      tenantId: tenantId ?? 'default',
      components: components,
      version: version,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    return config.toJson();
  }
}
