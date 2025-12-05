import 'package:flutter/widgets.dart';

import 'navigation_controller.dart';

extension NavigationContextExt on BuildContext {
  Future<T?> pushRouteByName<T extends Object?>(
    String name, {
    Object? arguments,
  }) =>
      NavigationController.instance.pushByName<T>(
        this,
        name,
        arguments: arguments,
      );

  Future<T?> replaceRouteByName<T extends Object?, TO extends Object?>(
    String name, {
    TO? result,
    Object? arguments,
  }) =>
      NavigationController.instance.replaceByName<T, TO>(
        this,
        name,
        result: result,
        arguments: arguments,
      );

  Future<T?> maybePushRouteByName<T extends Object?>(
    String name, {
    Object? arguments,
  }) =>
      NavigationController.instance.maybePushByName<T>(
        this,
        name,
        arguments: arguments,
      );

  void popRoute<T extends Object?>([T? result]) =>
      NavigationController.instance.pop<T>(this, result);
}
