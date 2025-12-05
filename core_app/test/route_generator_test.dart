import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'package:core_app/src/generators/route_generator.dart';

void main() {
  group('Route generator scanning', () {
    test('discovers annotated screens and shells', () async {
      final tempDir = await _createTemplateFixture('template_alpha');
      try {
        final scanner = TemplateRouteScanner(
          repoRoot: tempDir,
          templatePatterns: const ['template_*'],
        );

        final result = await scanner.scan();
        expect(result.templates, hasLength(1));
        final template = result.templates.first;
        expect(template.packageName, 'template_alpha');
        expect(template.routes.length, 2);
        final routes = template.routes.map((r) => r.routeName).toList();
        expect(routes, containsAll(<String>['dashboard', 'profile']));
        expect(template.homeShell, isNotNull);
      } finally {
        tempDir.deleteSync(recursive: true);
      }
    });
  });

  test('emits fallback aliases', () async {
    final tempDir = await _createTemplateFixture('template_beta');
    try {
      final scanner = TemplateRouteScanner(
        repoRoot: tempDir,
        templatePatterns: const ['template_*'],
      );
      final result = await scanner.scan();

      final emitter = RouteRegistryEmitter(
        templates: result.templates,
        fallbackTemplate: 'template_beta',
        fallbackAliases: const ['template_default'],
      );

      final output = emitter.emit();
      expect(
        output,
        contains(
          "registrar.registerTemplateAlias('template_default', 'template_beta')",
        ),
      );
    } finally {
      tempDir.deleteSync(recursive: true);
    }
  });
}

Future<Directory> _createTemplateFixture(String name) async {
  final root = await Directory.systemTemp.createTemp('route_gen_test');
  final templateDir = Directory(p.join(root.path, name))
    ..createSync(recursive: true);
  File(p.join(templateDir.path, 'pubspec.yaml')).writeAsStringSync('name: $name');
  final libDir = Directory(p.join(templateDir.path, 'lib', 'src', 'ui'))
    ..createSync(recursive: true);
  File(p.join(libDir.path, 'home.dart')).writeAsStringSync('''
import 'package:flutter/widgets.dart';
import 'package:core_app/src/annotations.dart' as an;

@an.Home(routeName: 'dashboard')
class AlphaHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) => const SizedBox();
}

@an.Profile()
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) => const SizedBox();
}

@an.HomeShell()
class AlphaShell extends StatelessWidget {
  final Widget child;
  const AlphaShell({required this.child});

  @override
  Widget build(BuildContext context) => child;
}
''');
  return root;
}
