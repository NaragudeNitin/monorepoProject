import 'package:sdui_core/sdui_core.dart';

/// Initialize SDUI component registration for template_3
///
/// This should be called in main.dart before runApp()
/// 
/// Uses the centralized base and FX components registries,
/// and can add template-specific components here if needed.
void initializeSduiComponents() {
  // Register base components (layout widgets)
  registerBaseComponents();
  
  // Register all FX Components
  registerFxComponents();
  
  // Template-specific components can be registered here
  // Example:
  // WidgetRegistry.register('template_3_custom_widget', (json) {
  //   // Custom widget implementation
  // });
}
