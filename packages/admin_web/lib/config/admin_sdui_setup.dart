import 'package:sdui_core/sdui_core.dart';

/// Initialize SDUI component registration for Admin Web preview
/// 
/// Uses the centralized base and FX components registries for preview
void initializeAdminSduiComponents() {
  // Register base components (layout widgets)
  registerBaseComponents();
  
  // Register all FX Components
  registerFxComponents();
}
