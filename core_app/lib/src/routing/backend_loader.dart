import 'dart:async';

import 'navigation_controller.dart';
import 'default_routes.dart';

typedef RoutesPayloadFetcher = Future<Map<String, dynamic>> Function();

class RouteBackendLoader {
  RouteBackendLoader({RoutesPayloadFetcher? fetcher})
      : _fetcher = fetcher ?? _defaultFetcher;

  final RoutesPayloadFetcher _fetcher;

  Future<void> refreshRoutes() async {
    final payload = await _fetcher();
    if (payload.isEmpty) {
      return;
    }
    await NavigationController.instance.loadFromBackend(payload);
  }

  static RouteBackendLoader simulated() =>
      RouteBackendLoader(fetcher: () async => exampleBackendRoutesPayload);

  static Future<Map<String, dynamic>> _defaultFetcher() async =>
      exampleBackendRoutesPayload;
}
