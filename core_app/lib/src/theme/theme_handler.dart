import 'tenant_theme_data.dart';

/// Global theme accessor so UI code can read colors without repeating scope logic.
class ThemeHandler {
  ThemeHandler._();

  static TenantThemeData _currentTheme = TenantThemeData.fromConfig(null);

  static TenantThemeData get currentTheme => _currentTheme;

  static void update(TenantThemeData theme) {
    _currentTheme = theme;
  }
}
