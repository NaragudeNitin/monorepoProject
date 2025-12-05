import 'package:flutter/widgets.dart';

import 'route_model.dart';

String? resolveRoutePath(String routeName) =>
    NavigationController.instance.getPath(routeName);

class NavigationController {
  NavigationController._();

  static final NavigationController instance = NavigationController._();

  final Map<String, RouteModel> allRoutes = <String, RouteModel>{};
  final Map<String, RouteModel> actualRoutes = <String, RouteModel>{};

  bool _initialized = false;

  bool get isInitialized => _initialized;

  Future<void> init({Map<String, RouteModel>? defaults}) async {
    allRoutes.clear();
    if (defaults != null && defaults.isNotEmpty) {
      _mergeRoutes(allRoutes, defaults);
    }
    actualRoutes
      ..clear()
      ..addAll(allRoutes);
    _initialized = true;
  }

  Future<void> loadFromBackend(Map<String, dynamic> json) async {
    final backendRoutes = <String, RouteModel>{};
    final routes = json['routes'] as List<dynamic>? ?? const [];
    for (final dynamic raw in routes) {
      if (raw is Map<String, dynamic>) {
        final model = RouteModel.fromJson(Map<String, dynamic>.from(raw));
        backendRoutes[_normalizeName(model.name)] = model;
      }
    }
    actualRoutes
      ..clear()
      ..addAll(allRoutes)
      ..addAll(backendRoutes);
  }

  RouteModel? getByName(String name) {
    final key = _normalizeName(name);
    return actualRoutes[key] ?? allRoutes[key];
  }

  String? getPath(String name) => getByName(name)?.path;

  Future<T?> pushByName<T extends Object?>(
    BuildContext context,
    String name, {
    Object? arguments,
  }) {
    final path = getPath(name);
    if (path == null) {
      throw StateError('Route not found: $name');
    }
    return Navigator.of(context).pushNamed<T>(
      path,
      arguments: arguments,
    );
  }

  Future<T?> replaceByName<T extends Object?, TO extends Object?>(
    BuildContext context,
    String name, {
    TO? result,
    Object? arguments,
  }) {
    final path = getPath(name);
    if (path == null) {
      throw StateError('Route not found: $name');
    }
    return Navigator.of(context).pushReplacementNamed<T, TO>(
      path,
      arguments: arguments,
      result: result,
    );
  }

  Future<T?> maybePushByName<T extends Object?>(
    BuildContext context,
    String name, {
    Object? arguments,
  }) {
    final path = getPath(name);
    if (path == null) {
      throw StateError('Route not found: $name');
    }
    final currentRoute = ModalRoute.of(context)?.settings.name;
    if (currentRoute == path) {
      return Future<T?>.value(null);
    }
    return Navigator.of(context).pushNamed<T>(path, arguments: arguments);
  }

  void pop<T extends Object?>(BuildContext context, [T? result]) {
    Navigator.of(context).maybePop(result);
  }

  IconData? iconFromKey(String? iconKey) {
    // Consumers can switch on iconKey and map to icon fonts/assets.
    // Keeping a stub here helps document the pattern.
    return null;
  }

  void _mergeRoutes(
    Map<String, RouteModel> target,
    Map<String, RouteModel> source,
  ) {
    source.forEach((key, value) {
      final name = value.name.trim().isEmpty ? key : value.name;
      target[_normalizeName(name)] = value;
    });
  }

  static String _normalizeName(String value) {
    var normalized = value.trim().toLowerCase();
    if (normalized.startsWith('/')) {
      normalized = normalized.substring(1);
    }
    return normalized;
  }

  @visibleForTesting
  void resetForTest() {
    allRoutes.clear();
    actualRoutes.clear();
    _initialized = false;
  }
}
