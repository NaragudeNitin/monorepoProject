/// Server-Driven UI Core Package
///
/// This package provides the core rendering engine for SDUI, including:
/// - WidgetRegistry for component registration
/// - ActionHandler for action processing
/// - DynamicScreenRenderer for rendering screens
library sdui_core;

export 'widget_registry.dart';
export 'action_handler.dart';
export 'widgets/dynamic_screen_renderer.dart';
export 'widgets/dynamic_component_builder.dart';
export 'widgets/action_wrapper.dart';
export 'registrations/base_component_registry.dart';
export 'registrations/fx_components_registry.dart';
export 'registrations/component_parsers.dart';
