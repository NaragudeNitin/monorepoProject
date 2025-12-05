import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:service_layer/service_layer.dart';

typedef RouteWidgetBuilder = Widget Function(
  BuildContext context,
  TenantConfig? tenantConfig,
);

typedef HomeShellBuilder = Widget Function(Widget child);

@immutable
class RouteMeta {
  const RouteMeta({
    required this.name,
    required this.path,
    required this.builder,
    required this.template,
    this.annotation,
    this.requiresAuth = false,
  });

  final String name;
  final String path;
  final RouteWidgetBuilder builder;
  final String template;
  final String? annotation;
  final bool requiresAuth;
}

class RouteRegistrar {
  RouteRegistrar._();

  static final RouteRegistrar instance = RouteRegistrar._();

  final Map<String, Map<String, RouteMeta>> _routesByTemplate = {};
  final Map<String, HomeShellBuilder> _shellBuilders = {};
  final Map<String, String> _templateAliases = {};
  final Map<String, Map<String, RouteMeta>> _effectiveRoutesCache = {};

  String? _fallbackTemplate;
  String? _activeTemplate;
  TenantConfig? _tenantConfig;

  TenantConfig? get tenantConfig => _tenantConfig;

  String? get activeTemplate => _activeTemplate ?? _fallbackTemplate;
  String? get fallbackTemplate => _fallbackTemplate;

  void resetAllTemplates() {
    _routesByTemplate.clear();
    _shellBuilders.clear();
    _templateAliases.clear();
    _effectiveRoutesCache.clear();
  }

  void registerTemplate({
    required String templateName,
    required Map<String, RouteMeta> routes,
    HomeShellBuilder? homeShellBuilder,
  }) {
    final key = _normalizeTemplate(templateName);
    final normalizedRoutes = <String, RouteMeta>{};
    routes.forEach((routeName, meta) {
      normalizedRoutes[_normalizeRouteKey(routeName)] = meta;
    });
    _routesByTemplate[key] = Map.unmodifiable(normalizedRoutes);
    if (homeShellBuilder != null) {
      _shellBuilders[key] = homeShellBuilder;
    }
    _effectiveRoutesCache.clear();
  }

  void registerTemplateAlias(String alias, String templateName) {
    final aliasKey = _normalizeTemplate(alias);
    final resolved = _normalizeTemplate(templateName);
    if (aliasKey == resolved) {
      return;
    }
    _templateAliases[aliasKey] = resolved;
    _effectiveRoutesCache.clear();
  }

  void setFallbackTemplate(String templateName) {
    _fallbackTemplate = _normalizeTemplate(templateName);
    _effectiveRoutesCache.clear();
  }

  void setActiveTemplate(String templateName) {
    _activeTemplate = _normalizeTemplate(templateName);
    // No need to clear cache; effective routes are keyed by template+fallback.
  }

  void updateTenantConfig(TenantConfig? config) {
    _tenantConfig = config;
  }

  Map<String, RouteMeta> getRoutesForTemplate(String templateName) {
    final resolved = _resolveTemplate(templateName);
    return _routesByTemplate[resolved] ?? const <String, RouteMeta>{};
  }

  Map<String, RouteMeta> getEffectiveRoutes(String templateName) {
    final resolved = _resolveTemplate(templateName);
    final fallbackKey = _fallbackTemplate == null
        ? null
        : _resolveTemplate(_fallbackTemplate!);

    // Use a stable cache key so merges are computed once per combo
    final cacheKey = '$resolved|${fallbackKey ?? ''}';
    final cached = _effectiveRoutesCache[cacheKey];
    if (cached != null) {
      return cached;
    }

    final fallbackRoutes =
        fallbackKey == null ? null : _routesByTemplate[fallbackKey];
    final templateRoutes = _routesByTemplate[resolved];

    if (fallbackRoutes == null) {
      final result = Map<String, RouteMeta>.unmodifiable(
          templateRoutes ?? const <String, RouteMeta>{});
      _effectiveRoutesCache[cacheKey] = result;
      return result;
    }

    if (templateRoutes == null || identical(fallbackRoutes, templateRoutes)) {
      final result = Map<String, RouteMeta>.unmodifiable(fallbackRoutes);
      _effectiveRoutesCache[cacheKey] = result;
      return result;
    }

    final merged = Map<String, RouteMeta>.from(fallbackRoutes);
    merged.addAll(templateRoutes);
    final result = Map<String, RouteMeta>.unmodifiable(merged);
    _effectiveRoutesCache[cacheKey] = result;
    return result;
  }

  Iterable<RouteMeta> listRoutes(String templateName) =>
      getEffectiveRoutes(templateName).values;

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final meta = _resolveRoute(settings.name);
    if (meta == null) {
      return null;
    }
    return MaterialPageRoute(
      builder: (context) => meta.builder(context, _tenantConfig),
      settings: settings,
    );
  }

  Widget? buildWidget(String routeName, BuildContext context) {
    final meta = _resolveRoute(routeName);
    if (meta == null) return null;
    return meta.builder(context, _tenantConfig);
  }

  Widget getHomeShell(Widget child) {
    final template = activeTemplate;
    if (template != null) {
      final builder = _shellBuilders[_resolveTemplate(template)];
      if (builder != null) {
        return builder(child);
      }
    }
    if (_fallbackTemplate != null) {
      final builder = _shellBuilders[_resolveTemplate(_fallbackTemplate!)];
      if (builder != null) {
        return builder(child);
      }
    }
    return child;
  }

  RouteMeta? _resolveRoute(String? routeName) {
    if (routeName == null) return null;
    final template = activeTemplate;
    if (template == null) return null;
    final normalizedKey = _normalizeRouteKey(routeName);
    final routes = getEffectiveRoutes(template);
    return routes[normalizedKey];
  }

  String _resolveTemplate(String templateName) {
    var key = _normalizeTemplate(templateName);
    final visited = <String>{};
    while (_templateAliases.containsKey(key) && !visited.contains(key)) {
      visited.add(key);
      key = _templateAliases[key]!;
    }
    return key;
  }

  static String _normalizeTemplate(String templateName) =>
      templateName.trim().toLowerCase();

  static String _normalizeRouteKey(String value) {
    final trimmed = value.trim();
    final withoutSlash =
        trimmed.startsWith('/') ? trimmed.substring(1) : trimmed;
    return withoutSlash.toLowerCase();
  }

  @visibleForTesting
  void resetForTest() {
    resetAllTemplates();
    _fallbackTemplate = null;
    _activeTemplate = null;
    _tenantConfig = null;
  }
}
