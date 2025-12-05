import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fx_components/fx_components.dart';

import 'package:core_app/src/routing/route_registrar.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('RouteRegistrar', () {
    final registrar = RouteRegistrar.instance;

    setUp(() {
      registrar.resetForTest();
    });

    test('merges fallback routes when template is missing entries', () {
      registrar.registerTemplate(
        templateName: 'template_default',
        routes: {
          'home': _routeMeta('template_default', 'home'),
          'profile': _routeMeta('template_default', 'profile'),
        },
      );
      registrar.registerTemplate(
        templateName: 'template_alt',
        routes: {
          'home': _routeMeta('template_alt', 'home'),
        },
      );
      registrar.setFallbackTemplate('template_default');

      final effective = registrar.getEffectiveRoutes('template_alt');
      expect(effective.containsKey('home'), isTrue);
      expect(effective['home']?.template, 'template_alt');
      expect(effective.containsKey('profile'), isTrue);
      expect(effective['profile']?.template, 'template_default');
    });

    test('resolves template aliases for active and fallback templates', () {
      registrar.registerTemplate(
        templateName: 'template_primary',
        routes: {'home': _routeMeta('template_primary', 'home')},
      );
      registrar.registerTemplateAlias('default_template', 'template_primary');
      registrar.setFallbackTemplate('template_primary');

      final resolved =
          registrar.getRoutesForTemplate('default_template');
      expect(resolved.containsKey('home'), isTrue);

      registrar.setActiveTemplate('default_template');
      final merged = registrar.getEffectiveRoutes('default_template');
      expect(merged.containsKey('home'), isTrue);
    });
  });
}

RouteMeta _routeMeta(String template, String name) => RouteMeta(
      name: name,
      path: '/$name',
      template: template,
      builder: (context, tenantConfig) => FxText('$template:$name'),
    );
