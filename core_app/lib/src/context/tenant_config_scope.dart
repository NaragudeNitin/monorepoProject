import 'package:flutter/widgets.dart';
import 'package:service_layer/service_layer.dart';

class TenantConfigScope extends InheritedWidget {
  final TenantConfig config;

  const TenantConfigScope({
    super.key,
    required this.config,
    required super.child,
  });

  static TenantConfigScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<TenantConfigScope>();
  }

  static TenantConfig of(BuildContext context) {
    final scope = maybeOf(context);
    assert(scope != null, 'TenantConfigScope not found in context');
    return scope!.config;
  }

  @override
  bool updateShouldNotify(TenantConfigScope oldWidget) {
    return oldWidget.config != config;
  }
}
