class Endpoints {
  static const String login = '/auth/login';
  static const String me = '/users/me';
  static const String tabs = '/tabs';
  static const String tabDetails = '/tabs/details';
  static String tabDetailsById(String id) => '/tabs/details/$id';
  // Themes
  static const String themes = '/themes';
  static String themeById(String id) => '/themes/$id';
  // SDUI Screens
  static const String screens = '/screens';
  static String screenDetail(String screenId) => '$screens/$screenId';
  static String tenantScreens(String tenantId) => '/tenants/$tenantId/screens';
}
