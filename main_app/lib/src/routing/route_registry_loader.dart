import 'package:main_app/generated/routes_index.g.dart' as generated;

class RouteRegistryLoader {
  const RouteRegistryLoader._();

  static bool _initialized = false;

  static void ensureRegistered() {
    if (_initialized) {
      return;
    }
    generated.registerGeneratedRouteTemplates();
    _initialized = true;
  }
}
