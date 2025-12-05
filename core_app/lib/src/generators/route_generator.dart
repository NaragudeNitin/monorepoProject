import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:build/build.dart';
import 'package:collection/collection.dart';
import 'package:path/path.dart' as p;

/// Builder that inspects template packages and emits route registries.
class RouteRegistryBuilder implements Builder {
  RouteRegistryBuilder(this.options);

  final BuilderOptions options;

  static const _generatedFilePath = 'lib/generated/routes_index.g.dart';
  static const _defaultPatterns = <String>[
    'template_*',
    'templatedefault',
    'template-default',
    'default_template',
    'template_default',
  ];

  @override
  Map<String, List<String>> get buildExtensions => const {
        r'$package$': [_generatedFilePath],
      };

  @override
  Future<void> build(BuildStep buildStep) async {
    final targetPackage =
        options.config['target_package'] as String? ?? 'main_app';
    if (buildStep.inputId.package != targetPackage) {
      return;
    }

    final rootDirectory = Directory.current;
    final repoRootOverride = options.config['repo_root'] as String?;
    final repoRoot = Directory(
      repoRootOverride != null
          ? p.normalize(p.join(rootDirectory.path, repoRootOverride))
          : p.normalize(p.join(rootDirectory.path, '..')),
    );

    final patterns = (options.config['template_patterns'] as List?)
            ?.whereType<String>()
            .toList() ??
        _defaultPatterns;

    final configuredFallbackName =
        options.config['fallback_template'] as String? ?? 'template_default';
    final fallbackAliasesOption =
        (options.config['fallback_aliases'] as List?)?.whereType<String>();
    final fallbackAliasDefaults = const ['template_default', 'default_template'];
    final fallbackAliases = fallbackAliasesOption == null
        ? fallbackAliasDefaults
        : [
            ...fallbackAliasesOption,
          ];

    final scanner = TemplateRouteScanner(
      repoRoot: repoRoot,
      templatePatterns: patterns,
    );

    final scanResult = await scanner.scan();
    if (scanResult.templates.isEmpty) {
      log.warning(
        'route_generator: No template packages found under ${repoRoot.path}',
      );
    }

    final fallbackResolution = _resolveFallbackTemplate(
      scanResult.templates,
      configuredFallbackName,
    );

    final aliasCandidates = <String>{};
    if (fallbackResolution.alias != null) {
      aliasCandidates.add(fallbackResolution.alias!);
    }
    aliasCandidates.addAll(fallbackAliases);
    if (fallbackResolution.actual != null) {
      aliasCandidates.removeWhere(
        (alias) =>
            _normalizeTemplateName(alias) ==
            _normalizeTemplateName(fallbackResolution.actual!),
      );
    }

    final emitter = RouteRegistryEmitter(
      templates: scanResult.templates,
      fallbackTemplate: fallbackResolution.actual,
      fallbackAliases: aliasCandidates.toList(),
    );

    final outputId =
        AssetId(buildStep.inputId.package, _generatedFilePath);
    await buildStep.writeAsString(outputId, emitter.emit());
  }
}

/// Aggregates template metadata discovered by the scanner.
class TemplateScanResult {
  TemplateScanResult(this.templates);

  final List<TemplateDescriptor> templates;
}

/// Scans template packages for annotated screens.
class TemplateRouteScanner {
  TemplateRouteScanner({
    required this.repoRoot,
    required this.templatePatterns,
  });

  final Directory repoRoot;
  final List<String> templatePatterns;

  Future<TemplateScanResult> scan() async {
    final templates = <TemplateDescriptor>[];
    if (!repoRoot.existsSync()) {
      log.warning(
        'route_generator: Repository root ${repoRoot.path} does not exist.',
      );
      return TemplateScanResult(const []);
    }

    final entities = repoRoot.listSync(followLinks: false);
    for (final entity in entities) {
      if (entity is! Directory) continue;
      final name = p.basename(entity.path);
      if (!_matchesAnyPattern(name)) continue;

      final pubspec = File(p.join(entity.path, 'pubspec.yaml'));
      if (!pubspec.existsSync()) continue;

      final packageName = _readPackageName(pubspec) ?? name;
      final libDir = Directory(p.join(entity.path, 'lib'));
      if (!libDir.existsSync()) {
        log.warning(
          'route_generator: Package $packageName has no lib/ folder, skipping.',
        );
        continue;
      }

      final descriptor = TemplateDescriptor(
        packageName: packageName,
        packagePath: entity.path,
        libPath: libDir.path,
      );

      await _scanTemplate(descriptor);
      if (descriptor.hasContent) {
        templates.add(descriptor);
      }
    }

    templates.sort((a, b) => a.packageName.compareTo(b.packageName));
    return TemplateScanResult(List.unmodifiable(templates));
  }

  Future<void> _scanTemplate(TemplateDescriptor descriptor) async {
    final dartFiles = descriptor.listDartFiles();
    for (final file in dartFiles) {
      final relativePath = p.relative(file.path, from: descriptor.libPath);
      if (relativePath.startsWith('generated/')) {
        continue;
      }
      final content = await file.readAsString();
      final parseResult = parseString(
        featureSet: FeatureSet.latestLanguageVersion(),
        path: file.path,
        content: content,
      );

      final unit = parseResult.unit;
      for (final member in unit.declarations) {
        if (member is! ClassDeclaration) continue;
        for (final annotation in member.metadata) {
          final annotationName = _extractAnnotationName(annotation);
          if (annotationName == null) continue;

          if (annotationName == 'HomeShell') {
            final shellEntry = _buildShellEntry(
              descriptor,
              annotation,
              member,
              relativePath,
            );
            if (shellEntry != null) {
              descriptor.homeShell ??= shellEntry;
            }
            continue;
          }

          final config = _routeAnnotationConfigs[annotationName];
          if (config == null) continue;

          final routeEntry = _buildRouteEntry(
            descriptor: descriptor,
            annotation: annotation,
            annotationName: annotationName,
            classDeclaration: member,
            relativePath: relativePath,
            config: config,
          );
          if (routeEntry != null) {
            descriptor.addRoute(routeEntry);
          }
        }
      }
    }
  }

  bool _matchesAnyPattern(String name) {
    return templatePatterns.any((pattern) {
      final regex = '^' +
          pattern
              .replaceAll('.', r'\.')
              .replaceAll('*', '.*')
              .replaceAll('-', r'\-') +
          r'$';
      return RegExp(regex).hasMatch(name);
    });
  }

  RouteEntry? _buildRouteEntry({
    required TemplateDescriptor descriptor,
    required Annotation annotation,
    required String annotationName,
    required ClassDeclaration classDeclaration,
    required String relativePath,
    required _RouteAnnotationConfig config,
  }) {
    final importUri = descriptor.buildImportUri(relativePath);
    final importAlias = descriptor.aliasFor(importUri);

    final explicitName = _extractRouteNameArgument(annotation);
    final inferredName = explicitName ??
        config.defaultRouteName ??
        _inferRouteName(annotationName, classDeclaration.name.lexeme);
    final routeName = _normalizeRouteKey(inferredName);
    if (routeName.isEmpty) {
      log.warning(
        'route_generator: Unable to resolve route name for '
        '${classDeclaration.name.lexeme} in ${descriptor.packageName}',
      );
      return null;
    }

    final path = routeName.startsWith('/') ? routeName : '/$routeName';
    final builderKind = config.builderKind;

    return RouteEntry(
      templateName: descriptor.packageName,
      routeName: routeName.startsWith('/') ? routeName.substring(1) : routeName,
      path: path,
      className: classDeclaration.name.lexeme,
      importAlias: importAlias,
      importUri: importUri,
      annotation: annotationName,
      builderKind: builderKind,
    );
  }

  HomeShellEntry? _buildShellEntry(
    TemplateDescriptor descriptor,
    Annotation annotation,
    ClassDeclaration decl,
    String relativePath,
  ) {
    final importUri = descriptor.buildImportUri(relativePath);
    final importAlias = descriptor.aliasFor(importUri);
    return HomeShellEntry(
      className: decl.name.lexeme,
      importAlias: importAlias,
      importUri: importUri,
    );
  }
}

class TemplateDescriptor {
  TemplateDescriptor({
    required this.packageName,
    required this.packagePath,
    required this.libPath,
  });

  final String packageName;
  final String packagePath;
  final String libPath;

  final Map<String, RouteEntry> _routes = {};
  final Map<String, String> _importAliases = {};
  HomeShellEntry? homeShell;

  Iterable<RouteEntry> get routes =>
      _routes.values.sorted((a, b) => a.routeName.compareTo(b.routeName));

  bool get hasContent => _routes.isNotEmpty || homeShell != null;

  void addRoute(RouteEntry entry) {
    _routes[entry.routeName] = entry;
  }

  Iterable<File> listDartFiles() sync* {
    final queue = <Directory>[Directory(libPath)];
    while (queue.isNotEmpty) {
      final current = queue.removeLast();
      for (final entity in current.listSync(followLinks: false)) {
        if (entity is File && entity.path.endsWith('.dart')) {
          if (!entity.path.endsWith('.g.dart')) {
            yield entity;
          }
        } else if (entity is Directory) {
          queue.add(entity);
        }
      }
    }
  }

  String buildImportUri(String relativePath) {
    final normalized = relativePath.replaceAll('\\', '/');
    return 'package:$packageName/$normalized';
  }

  String aliasFor(String importUri) {
    return _importAliases.putIfAbsent(importUri, () {
      final sanitized = importUri
          .replaceAll('package:$packageName/', '')
          .replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
      final base = sanitized.startsWith(RegExp(r'[0-9]'))
          ? '_$sanitized'
          : sanitized;
      var alias = '${_sanitizeIdentifier(packageName)}_$base';
      var counter = 1;
      while (_importAliases.containsValue(alias)) {
        alias = '${_sanitizeIdentifier(packageName)}_${base}_$counter';
        counter++;
      }
      return alias;
    });
  }
}

class RouteEntry {
  const RouteEntry({
    required this.templateName,
    required this.routeName,
    required this.path,
    required this.className,
    required this.importAlias,
    required this.importUri,
    required this.annotation,
    required this.builderKind,
  });

  final String templateName;
  final String routeName;
  final String path;
  final String className;
  final String importAlias;
  final String importUri;
  final String annotation;
  final _BuilderKind builderKind;
}

class HomeShellEntry {
  const HomeShellEntry({
    required this.className,
    required this.importAlias,
    required this.importUri,
  });

  final String className;
  final String importAlias;
  final String importUri;
}

class _RouteAnnotationConfig {
  const _RouteAnnotationConfig({
    required this.defaultRouteName,
    required this.builderKind,
  });

  final String defaultRouteName;
  final _BuilderKind builderKind;
}

enum _BuilderKind {
  plain,
  home,
  profile,
  settings,
}

const Map<String, _RouteAnnotationConfig> _routeAnnotationConfigs = {
  'Notification': _RouteAnnotationConfig(
    defaultRouteName: 'notifications',
    builderKind: _BuilderKind.plain,
  ),
  'Home': _RouteAnnotationConfig(
    defaultRouteName: 'home',
    builderKind: _BuilderKind.home,
  ),
  'Profile': _RouteAnnotationConfig(
    defaultRouteName: 'profile',
    builderKind: _BuilderKind.profile,
  ),
  'Setting': _RouteAnnotationConfig(
    defaultRouteName: 'settings',
    builderKind: _BuilderKind.settings,
  ),
  'Dashboard': _RouteAnnotationConfig(
    defaultRouteName: 'dashboard',
    builderKind: _BuilderKind.plain,
  ),
};

class RouteRegistryEmitter {
  RouteRegistryEmitter({
    required this.templates,
    required this.fallbackTemplate,
    required this.fallbackAliases,
  });

  final List<TemplateDescriptor> templates;
  final String? fallbackTemplate;
  final List<String> fallbackAliases;

  String emit() {
    final buffer = StringBuffer()
      ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
      ..writeln('// coverage:ignore-file')
      ..writeln()
      ..writeln("import 'package:flutter/material.dart';")
      ..writeln(
          "import 'package:core_app/src/common_handlers/parent_controller.dart';")
      ..writeln(
          "import 'package:core_app/src/controllers/providers.dart';")
      ..writeln(
          "import 'package:core_app/src/routing/route_registrar.dart';");

    final uniqueImports = <String, String>{};
    for (final template in templates) {
      for (final entry in template.routes) {
        uniqueImports[entry.importUri] = entry.importAlias;
      }
      final shell = template.homeShell;
      if (shell != null) {
        uniqueImports[shell.importUri] = shell.importAlias;
      }
    }

    final sortedImports = uniqueImports.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    for (final entry in sortedImports) {
      buffer.writeln("import '${entry.key}' as ${entry.value};");
    }

    buffer
      ..writeln()
      ..writeln('void registerGeneratedRouteTemplates() {')
      ..writeln('  final registrar = RouteRegistrar.instance;')
      ..writeln('  registrar.resetAllTemplates();');

    if (fallbackTemplate != null) {
      buffer.writeln(
          "  registrar.setFallbackTemplate('$fallbackTemplate');");
    }

    if (fallbackTemplate != null) {
      for (final alias in fallbackAliases) {
        buffer.writeln(
            "  registrar.registerTemplateAlias('$alias', '$fallbackTemplate');");
      }
    }

    for (final template in templates) {
      final varName = '_${_sanitizeIdentifier(template.packageName)}Routes';
      buffer
        ..writeln('  registrar.registerTemplate(')
        ..writeln("    templateName: '${template.packageName}',")
        ..writeln('    routes: $varName,');
      if (template.homeShell != null) {
        final shell = template.homeShell!;
        buffer.writeln(
            '    homeShellBuilder: (child) => ${shell.importAlias}.${shell.className}(child: child),');
      }
      buffer
        ..writeln('  );');
    }

    buffer.writeln('}');

    for (final template in templates) {
      final varName = '_${_sanitizeIdentifier(template.packageName)}Routes';
      buffer
        ..writeln()
        ..writeln(
            'final Map<String, RouteMeta> $varName = <String, RouteMeta>{');
      for (final route in template.routes) {
        final builderBody = _buildRouteBuilder(route);
        buffer
          ..writeln("  '${route.routeName}': RouteMeta(")
          ..writeln("    name: '${route.routeName}',")
          ..writeln("    path: '${route.path}',")
          ..writeln("    template: '${route.templateName}',")
          ..writeln("    annotation: '${route.annotation}',")
          ..writeln('    builder: $builderBody,')
          ..writeln('  ),');
      }
      buffer.writeln('};');
    }

    return buffer.toString();
  }

  String _buildRouteBuilder(RouteEntry entry) {
    final alias = entry.importAlias;
    switch (entry.builderKind) {
      case _BuilderKind.home:
        return '''
(context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: '${entry.templateName}',
        tenantConfig: tenantConfig,
      );
      return HomeControllerProvider(
        input: input,
        builder: (controller) =>
            $alias.${entry.className}(controller: controller),
      );
    }''';
      case _BuilderKind.profile:
        return '''
(context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: '${entry.templateName}',
        tenantConfig: tenantConfig,
      );
      return ProfileControllerProvider(
        input: input,
        builder: (controller) =>
            $alias.${entry.className}(controller: controller),
      );
    }''';
      case _BuilderKind.settings:
        return '''
(context, tenantConfig) {
      final input = ParentControllerInput(
        templateName: '${entry.templateName}',
        tenantConfig: tenantConfig,
      );
      return SettingsControllerProvider(
        input: input,
        builder: (controller) =>
            $alias.${entry.className}(controller: controller),
      );
    }''';
      case _BuilderKind.plain:
        return '''
(context, tenantConfig) {
      return $alias.${entry.className}();
    }''';
    }
  }
}

class _FallbackResolution {
  const _FallbackResolution({required this.actual, required this.alias});
  final String? actual;
  final String? alias;
}

_FallbackResolution _resolveFallbackTemplate(
  List<TemplateDescriptor> templates,
  String configuredName,
) {
  if (templates.isEmpty) {
    return const _FallbackResolution(actual: null, alias: null);
  }

  String? actual;
  String? alias;

  final directMatch = templates
      .firstWhereOrNull((template) => template.packageName == configuredName);
  if (directMatch != null) {
    actual = directMatch.packageName;
  } else {
    actual = templates.first.packageName;
    alias = configuredName;
    log.warning(
      'route_generator: Preferred fallback template '
      '"$configuredName" was not found. '
      'Using "$actual" as fallback and registering an alias.',
    );
  }
  return _FallbackResolution(actual: actual, alias: alias);
}

String? _readPackageName(File pubspec) {
  try {
    final lines = pubspec.readAsLinesSync();
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.startsWith('name:')) {
        final parts = trimmed.split(':');
        if (parts.length >= 2) {
          return parts[1].trim();
        }
      }
    }
  } catch (err, stackTrace) {
    log.warning('route_generator: Failed to read pubspec ${pubspec.path}',
        err, stackTrace);
  }
  return null;
}

String? _extractAnnotationName(Annotation annotation) {
  final nameIdentifier = annotation.name;
  if (nameIdentifier is PrefixedIdentifier) {
    return nameIdentifier.identifier.name;
  }
  return nameIdentifier.name;
}

String? _extractRouteNameArgument(Annotation annotation) {
  final args = annotation.arguments;
  if (args == null) return null;
  for (final arg in args.arguments) {
    if (arg is NamedExpression && arg.name.label.name == 'routeName') {
      final expression = arg.expression;
      if (expression is StringLiteral) {
        return expression.stringValue;
      }
    }
  }
  return null;
}

String _inferRouteName(String annotationName, String className) {
  final lowerAnnotation = annotationName.toLowerCase();
  if (_routeAnnotationConfigs.containsKey(annotationName)) {
    return _routeAnnotationConfigs[annotationName]!.defaultRouteName;
  }
  final withoutScreen = className.endsWith('Screen')
      ? className.substring(0, className.length - 6)
      : className;
  return withoutScreen.toLowerCase() == withoutScreen
      ? withoutScreen
      : withoutScreen[0].toLowerCase() + withoutScreen.substring(1);
}

String _normalizeRouteKey(String value) {
  final trimmed = value.trim();
  final withoutSlash =
      trimmed.startsWith('/') ? trimmed.substring(1) : trimmed;
  return withoutSlash.replaceAll(RegExp(r'[^a-zA-Z0-9_\-]'), '').toLowerCase();
}

String _sanitizeIdentifier(String value) {
  final sanitized =
      value.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
  if (sanitized.isEmpty) return '_';
  if (sanitized.startsWith(RegExp(r'[0-9]'))) {
    return '_$sanitized';
  }
  return sanitized;
}

String _normalizeTemplateName(String value) => value.trim().toLowerCase();
