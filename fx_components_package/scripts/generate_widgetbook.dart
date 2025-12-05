import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:path/path.dart' as p;

const Map<String, String> _parameterFallbacks = <String, String>{};

const Map<String, String> _typeFallbacks = <String, String>{
  'FxDataColumn': 'const FxDataColumn(label: "Column")',
  'FxDataRow': 'const FxDataRow(cells: [FxDataCell(text: "Cell value")])',
  'FxDataCell': 'const FxDataCell(text: "Cell value")',
  'FxITItem': 'const FxITItem(text: "Checklist item")',
  'FxTextSegment': 'const FxTextSegment(text: "I agree")',
};

final Map<String, Map<String, String>> _classParameterFallbacks =
    _createClassParameterFallbacks();

Map<String, Map<String, String>> _createClassParameterFallbacks() => {
  'CustomButton': {
    'onPressed':
        "context.knobs.boolean(label: 'Enable onPressed', initialValue: true) ? () {} : null",
    'onDisabledPressed':
        "context.knobs.boolean(label: 'Enable onDisabledPressed', initialValue: false) ? () {} : null",
    'disabledPressedCallback':
        "context.knobs.boolean(label: 'Enable disabled callback', initialValue: false) ? () {} : null",
    'prefixIcon':
        "context.knobs.boolean(label: 'Show Prefix Icon', initialValue: false) ? const Icon(Icons.arrow_back) : null",
    'suffixIcon':
        "context.knobs.boolean(label: 'Show Suffix Icon', initialValue: false) ? const Icon(Icons.arrow_forward) : null",
    'width':
        "context.knobs.double.slider(label: 'Width', initialValue: 200, min: 0, max: 400)",
    'height':
        "context.knobs.double.slider(label: 'Height', initialValue: 48, min: 0, max: 160)",
    'isDisabled':
        "context.knobs.boolean(label: 'Is Disabled', initialValue: false)",
    'isFullWidth':
        "context.knobs.boolean(label: 'Is Full Width', initialValue: true)",
    'isLoading':
        "context.knobs.boolean(label: 'Is Loading', initialValue: false)",
    'showCircularLoader':
        "context.knobs.boolean(label: 'Show Circular Loader', initialValue: false)",
    'padding':
        "EdgeInsets.symmetric(horizontal: context.knobs.double.slider(label: 'Horizontal Padding', initialValue: 16, min: 0, max: 48), vertical: context.knobs.double.slider(label: 'Vertical Padding', initialValue: 12, min: 0, max: 32))",
    'theme': _customButtonThemeExpression(),
  },
  'FxIButton': {
    'iconPosition':
        "context.knobs.options<fx_ibutton.IconPosition>(label: 'Icon Position', options: const [Option(label: 'left', value: fx_ibutton.IconPosition.left), Option(label: 'right', value: fx_ibutton.IconPosition.right)], initial: fx_ibutton.IconPosition.left)",
  },
  'FxITButton': {
    'iconPosition':
        "context.knobs.options<fx_itbutton.IconPosition>(label: 'Icon Position', options: const [Option(label: 'left', value: fx_itbutton.IconPosition.left), Option(label: 'right', value: fx_itbutton.IconPosition.right)], initial: fx_itbutton.IconPosition.left)",
  },
  'FxMultiselectDropDownWidget': {
    'dropdownListData': "const ['Account 1', 'Account 2', 'Account 3']",
  },
  'TextFieldPrefixIconWidget': {
    // Ensure either iconData or url is provided, but not both (assertion requirement)
    // When useIconData is true: iconData is provided, url is null
    // When useIconData is false: iconData is null, url is provided
    'iconData': "context.knobs.boolean(label: 'Use Icon Data (not URL)', initialValue: true) ? Icons.check : null",
    'url': "context.knobs.boolean(label: 'Use Icon Data (not URL)', initialValue: true) ? null : 'assets/icons/sample.png'",
  },
};

String _customButtonThemeExpression() {
  final elevationBounds = _calculateSliderBounds(2.0);
  final borderRadiusBounds = _calculateSliderBounds(12.0);
  final heightBounds = _calculateSliderBounds(48.0);
  final borderWidthBounds = _calculateSliderBounds(1.0);
  final paddingHBounds = _calculateSliderBounds(16.0);
  final paddingVBounds = _calculateSliderBounds(12.0);
  final borderSideWidthBounds = _calculateSliderBounds(1.0);
  final fontSizeBounds = _calculateSliderBounds(14.0);
  return '''
CustomButtonTheme(
  backgroundColor: context.knobs.options<Color?>(
    label: 'Theme Background Color',
    options: const [
      Option(label: 'Default', value: null),
      Option(label: 'Primary', value: Colors.blue),
      Option(label: 'Green', value: Colors.green),
      Option(label: 'Grey', value: Colors.grey),
    ],
    initial: null,
  ),
  elevation: context.knobs.double.slider(
    label: 'Theme Elevation',
    initialValue: 2.0,
    min: ${elevationBounds.min},
    max: ${elevationBounds.max},
  ),
  borderRadius: context.knobs.double.slider(
    label: 'Theme Border Radius',
    initialValue: 12.0,
    min: ${borderRadiusBounds.min},
    max: ${borderRadiusBounds.max},
  ),
  height: context.knobs.double.slider(
    label: 'Theme Height',
    initialValue: 48.0,
    min: ${heightBounds.min},
    max: ${heightBounds.max},
  ),
  bgGradient: context.knobs.boolean(label: 'Use Background Gradient', initialValue: false)
      ? const LinearGradient(colors: [Colors.blue, Colors.purple])
      : null,
  borderGradient: context.knobs.boolean(label: 'Use Border Gradient', initialValue: false)
      ? const LinearGradient(colors: [Colors.orange, Colors.red])
      : null,
  borderWidth: context.knobs.double.slider(
    label: 'Theme Border Width',
    initialValue: 1.0,
    min: ${borderWidthBounds.min},
    max: ${borderWidthBounds.max},
  ),
  padding: EdgeInsets.symmetric(
    horizontal: context.knobs.double.slider(
      label: 'Theme Horizontal Padding',
      initialValue: 16.0,
      min: ${paddingHBounds.min},
      max: ${paddingHBounds.max},
    ),
    vertical: context.knobs.double.slider(
      label: 'Theme Vertical Padding',
      initialValue: 12.0,
      min: ${paddingVBounds.min},
      max: ${paddingVBounds.max},
    ),
  ),
  borderSide: context.knobs.boolean(label: 'Use Theme BorderSide', initialValue: false)
      ? BorderSide(
          color: context.knobs.options<Color>(
            label: 'Theme BorderSide Color',
            options: const [
              Option(label: 'Blue', value: Colors.blue),
              Option(label: 'Green', value: Colors.green),
              Option(label: 'Red', value: Colors.red),
              Option(label: 'Grey', value: Colors.grey),
            ],
            initial: Colors.blue,
          ),
          width: context.knobs.double.slider(
            label: 'Theme BorderSide Width',
            initialValue: 1.0,
            min: ${borderSideWidthBounds.min},
            max: ${borderSideWidthBounds.max},
          ),
        )
      : null,
  textStyle: TextStyle(
    fontSize: context.knobs.double.slider(
      label: 'Theme Text Size',
      initialValue: 14.0,
      min: ${fontSizeBounds.min},
      max: ${fontSizeBounds.max},
    ),
    fontWeight: context.knobs.options<FontWeight>(
      label: 'Theme Text Weight',
      options: const [
        Option(label: '400', value: FontWeight.w400),
        Option(label: '500', value: FontWeight.w500),
        Option(label: '600', value: FontWeight.w600),
        Option(label: '700', value: FontWeight.w700),
      ],
      initial: FontWeight.w600,
    ),
    color: context.knobs.options<Color>(
      label: 'Theme Text Color',
      options: const [
        Option(label: 'White', value: Colors.white),
        Option(label: 'Black', value: Colors.black),
        Option(label: 'Blue', value: Colors.blue),
        Option(label: 'Red', value: Colors.red),
      ],
      initial: Colors.white,
    ),
  ),
  textAlign: context.knobs.options<MainAxisAlignment>(
    label: 'Theme Text Align',
    options: const [
      Option(label: 'Start', value: MainAxisAlignment.start),
      Option(label: 'Center', value: MainAxisAlignment.center),
      Option(label: 'End', value: MainAxisAlignment.end),
      Option(label: 'SpaceBetween', value: MainAxisAlignment.spaceBetween),
    ],
    initial: MainAxisAlignment.center,
  ),
)
''';
}

typedef _ModelEmitter =
    String Function(
      String parameterName,
      Map<String, List<String>> enumConstants,
    );

final Map<String, _ModelEmitter> _modelEmitters = {
  'NotificationModel': _emitNotificationModel,
  'RequestModel': _emitRequestModel,
  'Wallet': _emitWallet,
  'TradingDetail': _emitTradingDetail,
  'FxDropdownOption': _emitFxDropdownOption,
};

typedef CompositeEmitter =
    String Function(
      String parameterName,
      bool isNullable,
      Map<String, String> enumFirstValues,
      Map<String, List<String>> enumConstants,
    );

final Map<String, CompositeEmitter> _compositeEmitters = {
  'TextStyle': _emitTextStyle,
  'BorderSide': _emitBorderSide,
  'BoxShadow': _emitBoxShadow,
  'ButtonStyle': _emitButtonStyle,
  'EdgeInsets': _emitEdgeInsets,
  'EdgeInsetsGeometry': _emitEdgeInsets,
};

/// Generates `lib/widgetbook.dart` by scanning the project for Flutter widgets.
///
/// Usage:
/// ```bash
/// dart run scripts/generate_widgetbook.dart
/// ```
Future<void> main(List<String> arguments) async {
  final generator = _WidgetbookGenerator(
    packageName: 'fx_components',
    packageRoot: Directory.current.path,
    includes: [
      p.join('lib', 'src'),
      p.join('lib', 'components'),
      p.join('lib', 'fx_components'),
      p.join('lib', 'features'),
    ],
    excludes: {
      'theme',
      'themes',
      'utils',
      'extensions',
      'models',
      'mixins',
      'services',
      'repositories',
    },
  );

  final widgets = await generator.scan();
  if (widgets.isEmpty) {
    stdout.writeln(
      '[Widgetbook] No eligible widgets found. Ensure your widgets extend '
      '`StatelessWidget` or `StatefulWidget` within the scanned directories.',
    );
    exitCode = 1;
    return;
  }

  final output = generator.buildWidgetbook(widgets);
  final outputFile = File(p.join('lib', 'widgetbook.dart'));
  await outputFile.writeAsString(output);

  stdout.writeln(
    '[Widgetbook] Generated ${outputFile.path} with ${widgets.length} widgets.',
  );
}

class _WidgetbookGenerator {
  _WidgetbookGenerator({
    required this.packageName,
    required this.packageRoot,
    required this.includes,
    required this.excludes,
  });

  final String packageName;
  final String packageRoot;
  final List<String> includes;
  final Set<String> excludes;
  final Map<String, String> _globalEnumFirstValues = {};
  final Map<String, List<String>> _globalEnumConstants = {};

  static final _categoryAliases = <String, String>{
    'buttons': 'Buttons',
    'inputs': 'Inputs',
    'cards': 'Cards',
    'typography': 'Typography',
    'widgets': 'Widgets',
  };

  Future<List<_WidgetDefinition>> scan() async {
    final widgets = <_WidgetDefinition>[];
    final scannedFiles = <String>{};

    for (final include in includes) {
      final dir = Directory(p.join(packageRoot, include));
      if (!dir.existsSync()) continue;

      await for (final entity in dir.list(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) {
          continue;
        }

        final relativePath = p.relative(
          entity.path,
          from: p.join(packageRoot, 'lib'),
        );
        if (_shouldSkip(relativePath)) {
          continue;
        }

        if (!scannedFiles.add(entity.path)) {
          continue;
        }

        widgets.addAll(await _extractWidgets(entity));
      }
    }

    return widgets;
  }

  bool _shouldSkip(String relativePath) {
    if (relativePath.contains('.g.dart') ||
        relativePath.contains('_test.dart')) {
      return true;
    }
    final segments = p.split(relativePath);
    return segments.any(excludes.contains);
  }

  Future<List<_WidgetDefinition>> _extractWidgets(File file) async {
    final result = parseFile(
      path: file.path,
      featureSet: FeatureSet.latestLanguageVersion(),
      throwIfDiagnostics: false,
    );

    final enumFirstValues = <String, String>{};
    final enumConstants = <String, List<String>>{};
    for (final declaration in result.unit.declarations) {
      if (declaration is EnumDeclaration && declaration.constants.isNotEmpty) {
        final enumName = declaration.name.lexeme;
        final constantName = declaration.constants.first.name.lexeme;
        enumFirstValues[enumName] = '$enumName.$constantName';
        enumConstants[enumName] = declaration.constants
            .map((constant) => constant.name.lexeme)
            .toList();
      }
    }

    enumFirstValues.forEach((key, value) {
      _globalEnumFirstValues[key] = value;
    });
    enumConstants.forEach((key, value) {
      _globalEnumConstants[key] = value;
    });

    final visitor = _WidgetCollector(
      enumFirstValues: _globalEnumFirstValues,
      enumConstants: _globalEnumConstants,
    );
    result.unit.visitChildren(visitor);

    final definitions = <_WidgetDefinition>[];
    for (final widget in visitor.widgets) {
      final category = _categoryForPath(
        p.relative(file.path, from: p.join(packageRoot, 'lib')),
      );
      final importPath = _toImportPath(file.path);
      definitions.add(
        _WidgetDefinition(
          className: widget.className,
          importPath: importPath,
          categoryName: category,
          parameters: widget.parameters,
        ),
      );
    }
    return definitions;
  }

  String _categoryForPath(String relativeLibPath) {
    final segments = p.split(relativeLibPath);
    if (segments.length <= 1) {
      return 'Components';
    }
    // Remove the file name.
    segments.removeLast();

    // Find the most specific category candidate.
    String? candidate;
    for (final segment in segments.reversed) {
      final normalized = segment.toLowerCase();
      if (normalized.isEmpty) continue;
      candidate = normalized;
      if (_categoryAliases.containsKey(normalized)) {
        break;
      }
    }

    if (candidate == null) {
      return 'Components';
    }

    return _categoryAliases[candidate] ??
        _titleCase(candidate.replaceAll('_', ' '));
  }

  String _toImportPath(String absolutePath) {
    final libPath = p.join(packageRoot, 'lib');
    final relative = p.relative(absolutePath, from: libPath);
    return relative.replaceAll('\\', '/');
  }

  String buildWidgetbook(List<_WidgetDefinition> widgets) {
    widgets.sort((a, b) {
      final categoryCompare = a.categoryName.compareTo(b.categoryName);
      if (categoryCompare != 0) return categoryCompare;
      return a.className.compareTo(b.className);
    });

    final imports = widgets.map((w) => w.importPath).toSet().toList()..sort();
    final grouped = <String, List<_WidgetDefinition>>{};
    for (final widget in widgets) {
      grouped.putIfAbsent(widget.categoryName, () => []).add(widget);
    }

    final buffer = StringBuffer()
      ..writeln('''// GENERATED CODE - DO NOT MODIFY BY HAND''')
      ..writeln(
        '// *************************************************************',
      )
      ..writeln('// Widgetbook catalog for the fx_components design system.')
      ..writeln(
        '// Regenerate with `dart run scripts/generate_widgetbook.dart`.',
      )
      ..writeln(
        '// *************************************************************',
      )
      ..writeln()
      ..writeln('''
/*
================================================================================
Widgetbook Catalog
================================================================================
This entry point bootstraps Widgetbook for the fx_components design system.

Quickstart
----------
1. Run `dart run scripts/generate_widgetbook.dart` whenever widgets change.
2. Launch Widgetbook locally with:
       flutter run lib/widgetbook.dart
3. Explore themes, devices, and knobs to validate components interactively.

Adding New Widgets
------------------
- Create your widget in `lib/fx_components/` (or a scanned directory).
- Ensure it extends `StatelessWidget` or `StatefulWidget`.
- Rerun the generation script to add it to Widgetbook automatically.

Code Generation & Cloud
-----------------------
- Optional: add annotated use cases in `lib/widgetbook_usecases/` and run:
       flutter pub run build_runner build --delete-conflicting-outputs
- Optional: configure Widgetbook Cloud via `widgetbook.yaml`, then:
       dart pub global activate widgetbook_cli
       widgetbook build
       widgetbook upload
*/
''')
      ..writeln("import 'package:flutter/material.dart';")
      ..writeln("import 'package:widgetbook/widgetbook.dart';")
      ..writeln("import 'widgetbook_support/knob_extensions.dart';")
      ..writeln("import 'core/themes/theme_handler.dart';")
      ..writeln();

    for (final importPath in imports) {
      buffer.writeln(_formatComponentImport(importPath));
    }

    buffer
      ..writeln()
      ..writeln('Future<void> main() async {')
      ..writeln('  WidgetsFlutterBinding.ensureInitialized();')
      ..writeln('  await ThemeHandler().initializeTheme();')
      ..writeln('  runApp(const WidgetbookApp());')
      ..writeln('}')
      ..writeln()
      ..writeln('class WidgetbookApp extends StatelessWidget {')
      ..writeln('  const WidgetbookApp({super.key});')
      ..writeln()
      ..writeln('  @override')
      ..writeln('  Widget build(BuildContext context) {')
      ..writeln('    return Widgetbook.material(')
      ..writeln('      directories: [');

    grouped.forEach((category, definitions) {
      buffer
        ..writeln('        WidgetbookCategory(')
        ..writeln("          name: '$category',")
        ..writeln('          children: [');
      for (final definition in definitions) {
        final isSliver = definition.className.startsWith('Sliver');
        buffer
          ..writeln('            WidgetbookComponent(')
          ..writeln("              name: '${definition.className}',")
          ..writeln('              useCases: [')
          ..writeln('                WidgetbookUseCase(')
          ..writeln("                  name: 'Default',")
          ..writeln('                  builder: (context) =>');
        if (isSliver) {
          // Wrap Sliver widgets in CustomScrollView to fix RenderBox issue
          buffer
            ..writeln('                    CustomScrollView(')
            ..writeln('                      slivers: [')
            ..writeln(_indent(definition.buildInvocation(), 24))
            ..writeln('                      ],')
            ..writeln('                    )');
        } else {
          buffer..writeln(_indent(definition.buildInvocation(), 20));
        }
        buffer
          ..writeln('                ),')
          ..writeln('              ],')
          ..writeln('            ),');
      }
      buffer
        ..writeln('          ],')
        ..writeln('        ),');
    });

    buffer
      ..writeln('      ],')
      ..writeln('      addons: const [],')
      ..writeln('      integrations: const [],')
      ..writeln('    );')
      ..writeln('  }')
      ..writeln('}');

    return buffer.toString();
  }

  static String _titleCase(String input) {
    final words = input.split(RegExp(r'[_\s]+')).where((w) => w.isNotEmpty);
    return words
        .map((word) => word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }

  String _formatComponentImport(String importPath) {
    if (importPath.endsWith(
      'fx_components/wallets_and_statements/fx_ibutton.dart',
    )) {
      return "import '$importPath';\nimport '$importPath' as fx_ibutton show IconPosition;";
    }
    if (importPath.endsWith(
      'fx_components/wallets_and_statements/fx_itbutton.dart',
    )) {
      return "import '$importPath';\nimport '$importPath' as fx_itbutton show IconPosition;";
    }
    return "import '$importPath';";
  }
}

class _WidgetCollector extends RecursiveAstVisitor<void> {
  _WidgetCollector({
    required this.enumFirstValues,
    required this.enumConstants,
  });

  final widgets = <_CollectedWidget>[];
  final Map<String, String> enumFirstValues;
  final Map<String, List<String>> enumConstants;

  @override
  void visitClassDeclaration(ClassDeclaration node) {
    final extendsClause = node.extendsClause;
    if (extendsClause == null) return;

    final superclassName = extendsClause.superclass.name2.lexeme;
    if (superclassName != 'StatelessWidget' &&
        superclassName != 'StatefulWidget') {
      return;
    }

    final fieldTypes = <String, String>{};
    for (final member in node.members.whereType<FieldDeclaration>()) {
      final type = member.fields.type?.toSource() ?? 'dynamic';
      for (final field in member.fields.variables) {
        fieldTypes[field.name.lexeme] = type;
      }
    }

    ConstructorDeclaration? constructor;
    for (final member in node.members.whereType<ConstructorDeclaration>()) {
      if (member.factoryKeyword == null) {
        constructor = member;
        break;
      }
    }

    final parameters = <_WidgetParameter>[];
    final parameterNodes =
        constructor?.parameters.parameters ?? const <FormalParameter>[];
    for (final parameter in parameterNodes) {
      final collected = _WidgetParameter.from(
        parameter,
        fieldTypes: fieldTypes,
        enumFirstValues: enumFirstValues,
        enumConstants: enumConstants,
      );
      if (collected != null) {
        parameters.add(collected);
      }
    }

    widgets.add(
      _CollectedWidget(className: node.name.lexeme, parameters: parameters),
    );
  }
}

class _CollectedWidget {
  _CollectedWidget({required this.className, required this.parameters});

  final String className;
  final List<_WidgetParameter> parameters;
}

class _WidgetDefinition {
  _WidgetDefinition({
    required this.className,
    required this.importPath,
    required this.categoryName,
    required this.parameters,
  });

  final String className;
  final String importPath;
  final String categoryName;
  final List<_WidgetParameter> parameters;

  String buildInvocation() {
    final positional = <String>[];
    final named = <String>[];
    for (final parameter in parameters) {
      final override = _classParameterFallbacks[className]?[parameter.name];
      final value = override ?? parameter.valueExpression;
      if (value == null) {
        if (parameter.isRequired) {
          continue;
        }
        continue;
      }

      if (parameter.isNamed) {
        named.add('${parameter.name}: $value');
      } else {
        positional.add(value);
      }
    }

    if (positional.isEmpty && named.isEmpty) {
      return '$className()';
    }

    final buffer = StringBuffer()..writeln('$className(');
    for (final arg in positional) {
      buffer.writeln('                      $arg,');
    }
    for (final arg in named) {
      buffer.writeln('                      $arg,');
    }
    buffer.write('                    )');
    return buffer.toString();
  }
}

class _WidgetParameter {
  _WidgetParameter({
    required this.name,
    required this.type,
    required this.isNamed,
    required this.isRequired,
    required this.defaultValue,
    required bool provideValue,
    required Map<String, String> enumFirstValues,
    required Map<String, List<String>> enumConstants,
  }) : valueExpression = provideValue
           ? _resolveValueExpression(
               name: name,
               type: type,
               isRequired: isRequired,
               defaultValue: defaultValue,
               enumFirstValues: enumFirstValues,
               enumConstants: enumConstants,
             )
           : null;

  final String name;
  final String type;
  final bool isNamed;
  final bool isRequired;
  final String? defaultValue;
  final String? valueExpression;

  static _WidgetParameter? from(
    FormalParameter node, {
    required Map<String, String> fieldTypes,
    required Map<String, String> enumFirstValues,
    required Map<String, List<String>> enumConstants,
  }) {
    FormalParameter parameterNode = node;
    String? defaultValue;

    if (node is DefaultFormalParameter) {
      defaultValue = node.defaultValue?.toSource();
      parameterNode = node.parameter;
    }

    String? name;
    String typeReference = 'dynamic';

    if (parameterNode is SimpleFormalParameter) {
      name = _extractParameterName(parameterNode);
      typeReference = parameterNode.type?.toSource() ?? 'dynamic';
    } else if (parameterNode is FieldFormalParameter) {
      name = _extractParameterName(parameterNode);
      typeReference =
          parameterNode.type?.toSource() ?? fieldTypes[name] ?? 'dynamic';
    } else if (parameterNode is FunctionTypedFormalParameter) {
      name = parameterNode.name.lexeme;
      typeReference = 'Function';
    } else {
      return null;
    }

    if (name == null || name.isEmpty) {
      return null;
    }

    final isNamed = parameterNode.isNamed;
    final isRequired = !parameterNode.isOptional;
    const provideValue = true;

    return _WidgetParameter(
      name: name,
      type: typeReference,
      isNamed: isNamed,
      isRequired: isRequired,
      defaultValue: defaultValue,
      provideValue: provideValue,
      enumFirstValues: enumFirstValues,
      enumConstants: enumConstants,
    );
  }
}

String? _resolveValueExpression({
  required String name,
  required String type,
  required bool isRequired,
  required String? defaultValue,
  required Map<String, String> enumFirstValues,
  required Map<String, List<String>> enumConstants,
}) {
  final sanitizedName = name;
  final trimmedType = type.trim();
  final isNullable = trimmedType.endsWith('?');
  final sanitizedType = trimmedType.replaceAll('?', '').trim();

  if (_parameterFallbacks.containsKey(sanitizedName)) {
    return _parameterFallbacks[sanitizedName];
  }

  final compositeEmitter = _compositeEmitters[sanitizedType];
  if (compositeEmitter != null) {
    return compositeEmitter(name, isNullable, enumFirstValues, enumConstants);
  }

  if (enumConstants.containsKey(sanitizedType)) {
    final values = enumConstants[sanitizedType]!;
    final options = values
        .map((value) => "Option(label: '$value', value: $sanitizedType.$value)")
        .join(', ');
    final initial =
        enumFirstValues[sanitizedType] ?? '$sanitizedType.${values.first}';
    return "context.knobs.options<$sanitizedType>(label: '${_labelFor(name)}', options: const [$options], initial: $initial)";
  }

  if (_typeFallbacks.containsKey(sanitizedType)) {
    return _typeFallbacks[sanitizedType];
  }

  if (_modelEmitters.containsKey(sanitizedType)) {
    return _modelEmitters[sanitizedType]!(name, enumConstants);
  }

  if (enumFirstValues.containsKey(sanitizedType)) {
    return enumFirstValues[sanitizedType];
  }

  if (_isFunctionType(sanitizedType)) {
    final sample = _functionSampleValue(sanitizedType);
    return isNullable
        ? "context.knobs.boolean(label: '${_labelFor(name)} Provided', initialValue: false) ? $sample : null"
        : sample;
  }

  if (sanitizedType.startsWith('ValueChanged<') ||
      sanitizedType.startsWith('VoidCallback')) {
    if (sanitizedType.startsWith('ValueChanged<') && isNullable) {
      return "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? (_) {} : null";
    }
    if (sanitizedType.startsWith('ValueChanged<')) {
      return '(_) {}';
    }
    return isNullable
        ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? () {} : null"
        : '() {}';
  }

  String? useDefaultValue() =>
      defaultValue?.trim().isEmpty ?? true ? null : defaultValue?.trim();

  switch (sanitizedType) {
    case 'String':
      final initialValue = _stringInitialValue(name, defaultValue);
      final expr =
          "context.knobs.string(label: '${_labelFor(name)}', initialValue: $initialValue)";
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expr : null"
          : expr;
    case 'bool':
      final boolValue = _boolInitialValue(defaultValue);
      if (isNullable) {
        return "context.knobs.options<bool?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: 'True', value: true), "
            "Option(label: 'False', value: false)"
            "], initial: null)";
      }
      return 'context.knobs.boolean(label: \'${_labelFor(name)}\', initialValue: $boolValue)';
    case 'double':
      final doubleValue = _doubleInitialValue(defaultValue);
      final bounds = _calculateSliderBounds(doubleValue);
      final slider =
          "context.knobs.double.slider(label: '${_labelFor(name)}', initialValue: $doubleValue, min: ${bounds.min}, max: ${bounds.max})";
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $slider : null"
          : slider;
    case 'int':
      final intValue = _intInitialValue(defaultValue);
      final bounds = _calculateSliderBounds(intValue.toDouble());
      final slider =
          "context.knobs.double.slider(label: '${_labelFor(name)}', initialValue: $intValue.toDouble(), min: ${bounds.min}, max: ${bounds.max}).round()";
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $slider : null"
          : slider;
    case 'EdgeInsets':
    case 'EdgeInsetsGeometry':
      final paddingBounds = _calculateSliderBounds(16.0);
      final expr =
          "EdgeInsets.all(context.knobs.double.slider(label: '${_labelFor(name)}', initialValue: 16.0, min: ${paddingBounds.min}, max: ${paddingBounds.max}))";
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expr : null"
          : expr;
    case 'Offset':
      final xBounds = _calculateSliderBounds(0.0);
      final yBounds = _calculateSliderBounds(0.0);
      final expr =
          "Offset(context.knobs.double.slider(label: '${_labelFor(name)} » X', initialValue: 0.0, min: ${xBounds.min}, max: ${xBounds.max}), context.knobs.double.slider(label: '${_labelFor(name)} » Y', initialValue: 0.0, min: ${yBounds.min}, max: ${yBounds.max}))";
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expr : null"
          : expr;
    case 'Size':
      final widthBounds = _calculateSliderBounds(120.0);
      final heightBounds = _calculateSliderBounds(48.0);
      final expr =
          "Size(context.knobs.double.slider(label: '${_labelFor(name)} width', initialValue: 120.0, min: ${widthBounds.min}, max: ${widthBounds.max}), context.knobs.double.slider(label: '${_labelFor(name)} height', initialValue: 48.0, min: ${heightBounds.min}, max: ${heightBounds.max}))";
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expr : null"
          : expr;
    case 'Color':
      final options = isNullable
          ? "const [Option(label: 'Default', value: null), Option(label: 'Blue', value: Colors.blue), Option(label: 'Red', value: Colors.red), Option(label: 'Green', value: Colors.green), Option(label: 'Grey', value: Colors.grey), Option(label: 'Black', value: Colors.black)]"
          : "const [Option(label: 'Blue', value: Colors.blue), Option(label: 'Red', value: Colors.red), Option(label: 'Green', value: Colors.green), Option(label: 'Grey', value: Colors.grey), Option(label: 'Black', value: Colors.black)]";
      final initial = isNullable ? 'null' : 'Colors.blue';
      return "context.knobs.options<Color${isNullable ? '?' : ''}>(label: '${_labelFor(name)}', options: $options, initial: $initial)";
    case 'TextStyle':
      final fallback =
          useDefaultValue() ?? 'Theme.of(context).textTheme.bodyMedium';
      if (isNullable) {
        return "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $fallback : null";
      }
      return fallback;
    case 'Widget':
    case 'Widget Function(BuildContext, dynamic)':
      if (isNullable) {
        return "context.knobs.boolean(label: '${_labelFor(name)} Provided', initialValue: false) ? const SizedBox.shrink() : null";
      }
      return 'const SizedBox.shrink()';
    case 'IconData':
      final options = isNullable
          ? "const [Option(label: 'Default', value: null), Option(label: 'Check', value: Icons.check), Option(label: 'Close', value: Icons.close), Option(label: 'Info', value: Icons.info), Option(label: 'Warning', value: Icons.warning)]"
          : "const [Option(label: 'Check', value: Icons.check), Option(label: 'Close', value: Icons.close), Option(label: 'Info', value: Icons.info), Option(label: 'Warning', value: Icons.warning)]";
      final initial = isNullable ? 'null' : 'Icons.check';
      return "context.knobs.options<IconData${isNullable ? '?' : ''}>(label: '${_labelFor(name)}', options: $options, initial: $initial)";
    case 'Duration':
      final options =
          "const ["
          "Option(label: '100 ms', value: Duration(milliseconds: 100)), "
          "Option(label: '200 ms', value: Duration(milliseconds: 200)), "
          "Option(label: '400 ms', value: Duration(milliseconds: 400))"
          "]";
      final expression =
          "context.knobs.options<Duration>(label: '${_labelFor(name)}', options: $options, initial: Duration(milliseconds: 200))";
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expression : null"
          : expression;
    case 'DateTime':
      return 'DateTime.now()';
    case 'FontWeight':
      if (isNullable) {
        return "context.knobs.options<FontWeight?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: '400', value: FontWeight.w400), "
            "Option(label: '500', value: FontWeight.w500), "
            "Option(label: '600', value: FontWeight.w600), "
            "Option(label: '700', value: FontWeight.w700)"
            "], initial: null)";
      }
      return "context.knobs.options<FontWeight>(label: '${_labelFor(name)}', options: const ["
          "Option(label: '400', value: FontWeight.w400), "
          "Option(label: '500', value: FontWeight.w500), "
          "Option(label: '600', value: FontWeight.w600), "
          "Option(label: '700', value: FontWeight.w700)"
          "], initial: FontWeight.w600)";
    case 'FontStyle':
      if (isNullable) {
        return "context.knobs.options<FontStyle?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: 'Normal', value: FontStyle.normal), "
            "Option(label: 'Italic', value: FontStyle.italic)"
            "], initial: null)";
      }
      return "context.knobs.options<FontStyle>(label: '${_labelFor(name)}', options: const ["
          "Option(label: 'Normal', value: FontStyle.normal), "
          "Option(label: 'Italic', value: FontStyle.italic)"
          "], initial: FontStyle.normal)";
    case 'TextDecoration':
      if (isNullable) {
        return "context.knobs.options<TextDecoration?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: 'None', value: TextDecoration.none), "
            "Option(label: 'Underline', value: TextDecoration.underline), "
            "Option(label: 'LineThrough', value: TextDecoration.lineThrough)"
            "], initial: null)";
      }
      return "context.knobs.options<TextDecoration>(label: '${_labelFor(name)}', options: const ["
          "Option(label: 'None', value: TextDecoration.none), "
          "Option(label: 'Underline', value: TextDecoration.underline), "
          "Option(label: 'LineThrough', value: TextDecoration.lineThrough)"
          "], initial: TextDecoration.none)";
    case 'TextDecorationStyle':
      if (isNullable) {
        return "context.knobs.options<TextDecorationStyle?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: 'Solid', value: TextDecorationStyle.solid), "
            "Option(label: 'Double', value: TextDecorationStyle.double), "
            "Option(label: 'Dotted', value: TextDecorationStyle.dotted), "
            "Option(label: 'Dashed', value: TextDecorationStyle.dashed), "
            "Option(label: 'Wavy', value: TextDecorationStyle.wavy)"
            "], initial: null)";
      }
      return "context.knobs.options<TextDecorationStyle>(label: '${_labelFor(name)}', options: const ["
          "Option(label: 'Solid', value: TextDecorationStyle.solid), "
          "Option(label: 'Double', value: TextDecorationStyle.double), "
          "Option(label: 'Dotted', value: TextDecorationStyle.dotted), "
          "Option(label: 'Dashed', value: TextDecorationStyle.dashed), "
          "Option(label: 'Wavy', value: TextDecorationStyle.wavy)"
          "], initial: TextDecorationStyle.solid)";
    case 'BoxFit':
      return isNullable
          ? "context.knobs.options<BoxFit?>(label: '${_labelFor(name)}', options: const [Option(label: 'Default', value: null), Option(label: 'Cover', value: BoxFit.cover), Option(label: 'Contain', value: BoxFit.contain), Option(label: 'Fill', value: BoxFit.fill)], initial: null)"
          : "context.knobs.options<BoxFit>(label: '${_labelFor(name)}', options: const [Option(label: 'Cover', value: BoxFit.cover), Option(label: 'Contain', value: BoxFit.contain), Option(label: 'Fill', value: BoxFit.fill)], initial: BoxFit.cover)";
    case 'CrossAxisAlignment':
      if (isNullable) {
        return "context.knobs.options<CrossAxisAlignment?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: 'Start', value: CrossAxisAlignment.start), "
            "Option(label: 'Center', value: CrossAxisAlignment.center), "
            "Option(label: 'End', value: CrossAxisAlignment.end)"
            "], initial: null)";
      }
      return "context.knobs.options<CrossAxisAlignment>(label: '${_labelFor(name)}', options: const ["
          "Option(label: 'Start', value: CrossAxisAlignment.start), "
          "Option(label: 'Center', value: CrossAxisAlignment.center), "
          "Option(label: 'End', value: CrossAxisAlignment.end)"
          "], initial: CrossAxisAlignment.start)";
    case 'MainAxisAlignment':
      if (isNullable) {
        return "context.knobs.options<MainAxisAlignment?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: 'Start', value: MainAxisAlignment.start), "
            "Option(label: 'Center', value: MainAxisAlignment.center), "
            "Option(label: 'SpaceBetween', value: MainAxisAlignment.spaceBetween)"
            "], initial: null)";
      }
      return "context.knobs.options<MainAxisAlignment>(label: '${_labelFor(name)}', options: const ["
          "Option(label: 'Start', value: MainAxisAlignment.start), "
          "Option(label: 'Center', value: MainAxisAlignment.center), "
          "Option(label: 'SpaceBetween', value: MainAxisAlignment.spaceBetween)"
          "], initial: MainAxisAlignment.start)";
    case 'TextAlign':
      if (isNullable) {
        return "context.knobs.options<TextAlign?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: 'Start', value: TextAlign.start), "
            "Option(label: 'Center', value: TextAlign.center), "
            "Option(label: 'End', value: TextAlign.end)"
            "], initial: null)";
      }
      return "context.knobs.options<TextAlign>(label: '${_labelFor(name)}', options: const ["
          "Option(label: 'Start', value: TextAlign.start), "
          "Option(label: 'Center', value: TextAlign.center), "
          "Option(label: 'End', value: TextAlign.end)"
          "], initial: TextAlign.start)";
    case 'AutovalidateMode':
      if (isNullable) {
        return "context.knobs.options<AutovalidateMode?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: 'Disabled', value: AutovalidateMode.disabled), "
            "Option(label: 'OnUserInteraction', value: AutovalidateMode.onUserInteraction), "
            "Option(label: 'Always', value: AutovalidateMode.always)"
            "], initial: null)";
      }
      return "context.knobs.options<AutovalidateMode>(label: '${_labelFor(name)}', options: const ["
          "Option(label: 'Disabled', value: AutovalidateMode.disabled), "
          "Option(label: 'OnUserInteraction', value: AutovalidateMode.onUserInteraction), "
          "Option(label: 'Always', value: AutovalidateMode.always)"
          "], initial: AutovalidateMode.disabled)";
    case 'Alignment':
      if (isNullable) {
        return "context.knobs.options<Alignment?>(label: '${_labelFor(name)}', options: const ["
            "Option(label: 'Default', value: null), "
            "Option(label: 'Center', value: Alignment.center), "
            "Option(label: 'TopLeft', value: Alignment.topLeft), "
            "Option(label: 'BottomRight', value: Alignment.bottomRight)"
            "], initial: null)";
      }
      return "context.knobs.options<Alignment>(label: '${_labelFor(name)}', options: const ["
          "Option(label: 'Center', value: Alignment.center), "
          "Option(label: 'TopLeft', value: Alignment.topLeft), "
          "Option(label: 'BottomRight', value: Alignment.bottomRight)"
          "], initial: Alignment.center)";
    case 'BorderRadius':
      final expr =
          "BorderRadius.circular(context.knobs.double.slider(label: '${_labelFor(name)}', initialValue: 16, min: 0, max: 64))";
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expr : null"
          : expr;
    case 'BorderRadiusGeometry':
      final expr =
          "BorderRadius.circular(context.knobs.double.slider(label: '${_labelFor(name)}', initialValue: 16, min: 0, max: 64))";
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expr : null"
          : expr;
    case 'Gradient':
      final expr = 'const LinearGradient(colors: [Colors.blue, Colors.purple])';
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expr : null"
          : expr;
    case 'OutlinedBorder':
      final expr =
          'RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))';
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expr : null"
          : expr;
    case 'BoxConstraints':
      final expr = 'const BoxConstraints()';
      return isNullable
          ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $expr : null"
          : expr;
    default:
      if (sanitizedType.startsWith('List<') && sanitizedType.endsWith('>')) {
        final elementType = sanitizedType
            .substring(5, sanitizedType.length - 1)
            .trim();
        if (elementType == 'String') {
          final countBounds = _calculateSliderBounds(2.0);
          return "List.generate("
              "context.knobs.double.slider(label: '${_labelFor(name)} count', initialValue: 2.0, min: ${countBounds.min}, max: ${countBounds.max}).round(), "
              "(index) => 'Item \$index'"
              ")";
        }
        final sample = _listSampleValue(elementType, enumFirstValues);
        if (sample != null) {
          return sample;
        }
        return isRequired ? null : 'const []';
      }
      if (sanitizedType.startsWith('Map<')) {
        final value = 'const {}';
        return isNullable
            ? "context.knobs.boolean(label: '${_labelFor(name)} Enabled', initialValue: false) ? $value : null"
            : value;
      }

      return isRequired ? null : 'null';
  }
}

String _stringInitialValue(String name, String? defaultValue) {
  if (defaultValue != null &&
      defaultValue.startsWith("'") &&
      defaultValue.endsWith("'")) {
    return defaultValue;
  }
  final title = _labelFor(name);
  return "'Sample $title'";
}

bool _boolInitialValue(String? defaultValue) {
  if (defaultValue == null) return true;
  return defaultValue.toLowerCase() != 'false';
}

double _doubleInitialValue(String? defaultValue) {
  if (defaultValue == null) return 0;
  return double.tryParse(defaultValue) ?? 0;
}

int _intInitialValue(String? defaultValue) {
  if (defaultValue == null) return 0;
  return int.tryParse(defaultValue) ?? 0;
}

/// Calculates adaptive slider bounds that ensure initialValue is always within [min, max].
({double min, double max}) _calculateSliderBounds(double initialValue) {
  // If initial is negative, allow negative range
  final minBound = initialValue < 0 ? (initialValue * 2).roundToDouble() : 0.0;

  // If initial is larger than 100, expand max to at least 2x the initial value
  // Otherwise use 100 as max
  final maxBound = initialValue.abs() > 100
      ? (initialValue.abs() * 2).roundToDouble()
      : 100.0;

  // Ensure initialValue is ALWAYS within bounds (critical safety check)
  final clampedMin = minBound <= initialValue ? minBound : (initialValue - 10).roundToDouble();
  final clampedMax = maxBound >= initialValue ? maxBound : (initialValue + 10).roundToDouble();

  // Final validation: if somehow still out of bounds, expand further
  if (clampedMin > initialValue) {
    return (min: (initialValue - 20).roundToDouble(), max: clampedMax);
  }
  if (clampedMax < initialValue) {
    return (min: clampedMin, max: (initialValue + 20).roundToDouble());
  }

  return (min: clampedMin, max: clampedMax);
}

String _labelFor(String name) {
  final buffer = StringBuffer();
  for (var i = 0; i < name.length; i++) {
    final char = name[i];
    if (i == 0) {
      buffer.write(char.toUpperCase());
      continue;
    }
    if (char == '_') {
      buffer.write(' ');
      continue;
    }
    if (_isUpperCase(char) && !_isUpperCase(name[i - 1])) {
      buffer.write(' ');
    }
    buffer.write(char);
  }
  return buffer.toString();
}

bool _isUpperCase(String char) =>
    char.toUpperCase() == char && char.toLowerCase() != char;

String _indent(String input, int spaces) {
  final indent = ' ' * spaces;
  return input
      .split('\n')
      .map((line) => line.isEmpty ? line : '$indent$line')
      .join('\n');
}

bool _isFunctionType(String type) {
  return type.contains(' Function(') ||
      type.startsWith('Function(') ||
      type == 'Function';
}

String? _extractParameterName(FormalParameter parameter) {
  final source = parameter.toSource();
  final match = RegExp(r'([a-zA-Z_$][\w$]*)$').firstMatch(source);
  return match?.group(1);
}

String _functionSampleValue(String type) {
  final openParenIndex = type.indexOf('(');
  final closeParenIndex = type.lastIndexOf(')');
  if (openParenIndex == -1 ||
      closeParenIndex == -1 ||
      closeParenIndex <= openParenIndex + 1) {
    return '() {}';
  }

  final returnType = type.substring(0, openParenIndex).trim();
  final paramsSegment = type
      .substring(openParenIndex + 1, closeParenIndex)
      .trim();
  if (paramsSegment.isEmpty) {
    return _functionBody(returnType, const []);
  }

  final params = paramsSegment
      .split(',')
      .where((param) => param.trim().isNotEmpty)
      .toList();
  final placeholders = List.generate(
    params.length,
    (index) => index == 0 ? '_' : '_$index',
  );
  return _functionBody(returnType, placeholders);
}

String _functionBody(String returnType, List<String> placeholders) {
  final params = placeholders.join(', ');
  if (returnType.isEmpty || returnType == 'void') {
    return '($params) {}';
  }
  if (returnType == 'Future<void>' || returnType == 'FutureOr<void>') {
    return '($params) async {}';
  }

  if (returnType.startsWith('Future<') && returnType.endsWith('>')) {
    final inner = returnType.substring(7, returnType.length - 1).trim();
    final expression = _functionReturnExpression(inner);
    return '($params) async => $expression';
  }

  final expression = _functionReturnExpression(returnType);
  return '($params) => $expression';
}

String _functionReturnExpression(String returnType) {
  switch (returnType) {
    case 'bool':
      return 'true';
    case 'int':
    case 'double':
    case 'num':
      return '0';
    case 'String':
      return "'Sample Value'";
    case 'Widget':
      return 'const SizedBox.shrink()';
    case 'TextStyle':
      return 'const TextStyle()';
    case 'Duration':
      return 'const Duration(milliseconds: 200)';
    case 'Color':
      return 'Colors.blue';
    case 'List<String>':
      return "const ['Item 1', 'Item 2']";
    default:
      return 'throw UnimplementedError()';
  }
}

String? _listSampleValue(
  String elementType,
  Map<String, String> enumFirstValues,
) {
  switch (elementType) {
    case 'String':
      return "const ['Option 1', 'Option 2']";
    case 'int':
      return 'const [0, 1]';
    case 'double':
      return 'const [0.0, 1.0]';
    case 'bool':
      return 'const [true, false]';
    case 'Widget':
      return '[const SizedBox.shrink()]';
    case 'FxDataColumn':
      return "const [FxDataColumn(label: 'Column 1'), FxDataColumn(label: 'Column 2')]";
    case 'FxDataRow':
      return "const [FxDataRow(cells: [FxDataCell(text: 'Row 1')]), FxDataRow(cells: [FxDataCell(text: 'Row 2')])]";
    case 'FxDataCell':
      return "const [FxDataCell(text: 'Value')]";
    case 'FxDropdownOption':
      return "const [FxDropdownOption(accountNumber: '879991', displayText: 'Arohan Financial', balance: '1,000'), FxDropdownOption(accountNumber: '123456', displayText: 'Bridge Bank', balance: '850')]";
    case 'FxTextSegment':
      return "const [FxTextSegment(text: 'I agree', isClickable: true), FxTextSegment(text: 'Privacy Policy')]";
    case 'TradingDetail':
      return "const [TradingDetail(label: 'Spread', value: '0.2 pips'), TradingDetail(label: 'Commission', value: '\\\$2.5')]";
    case 'FxITItem':
      return "const [FxITItem(text: 'Checklist item 1'), FxITItem(text: 'Checklist item 2')]";
    case 'Color':
      return '[Colors.blue, Colors.deepPurple]';
  }

  if (enumFirstValues.containsKey(elementType)) {
    return '[${enumFirstValues[elementType]}]';
  }

  if (_typeFallbacks.containsKey(elementType)) {
    return '[${_typeFallbacks[elementType]}]';
  }

  return null;
}

String _emitTextStyle(
  String parameterName,
  bool isNullable,
  Map<String, String> enumFirstValues,
  Map<String, List<String>> enumConstants,
) {
  final label = _labelFor(parameterName);
  final fontSizeBounds = _calculateSliderBounds(14.0);
  final letterSpacingBounds = _calculateSliderBounds(0.0);
  final wordSpacingBounds = _calculateSliderBounds(0.0);
  final heightBounds = _calculateSliderBounds(1.2);
  final body =
      '''
TextStyle(
  fontSize: context.knobs.double.slider(
    label: '$label » Font Size',
    initialValue: 14.0,
    min: ${fontSizeBounds.min},
    max: ${fontSizeBounds.max},
  ),
  fontWeight: context.knobs.options<FontWeight>(
    label: '$label » Font Weight',
    options: const [
      Option(label: '400', value: FontWeight.w400),
      Option(label: '500', value: FontWeight.w500),
      Option(label: '600', value: FontWeight.w600),
      Option(label: '700', value: FontWeight.w700),
    ],
    initial: FontWeight.w600,
  ),
  fontStyle: context.knobs.options<FontStyle>(
    label: '$label » Font Style',
    options: const [
      Option(label: 'Normal', value: FontStyle.normal),
      Option(label: 'Italic', value: FontStyle.italic),
    ],
    initial: FontStyle.normal,
  ),
  decoration: context.knobs.options<TextDecoration>(
    label: '$label » Decoration',
    options: const [
      Option(label: 'None', value: TextDecoration.none),
      Option(label: 'Underline', value: TextDecoration.underline),
      Option(label: 'LineThrough', value: TextDecoration.lineThrough),
    ],
    initial: TextDecoration.none,
  ),
  color: context.knobs.options<Color>(
    label: '$label » Color',
    options: const [
      Option(label: 'Black', value: Colors.black),
      Option(label: 'White', value: Colors.white),
      Option(label: 'Blue', value: Colors.blue),
      Option(label: 'Red', value: Colors.red),
    ],
    initial: Colors.black,
  ),
  letterSpacing: context.knobs.double.slider(
    label: '$label » Letter Spacing',
    initialValue: 0.0,
    min: ${letterSpacingBounds.min},
    max: ${letterSpacingBounds.max},
  ),
  wordSpacing: context.knobs.double.slider(
    label: '$label » Word Spacing',
    initialValue: 0.0,
    min: ${wordSpacingBounds.min},
    max: ${wordSpacingBounds.max},
  ),
  height: context.knobs.double.slider(
    label: '$label » Line Height',
    initialValue: 1.2,
    min: ${heightBounds.min},
    max: ${heightBounds.max},
  ),
)''';
  return isNullable
      ? "context.knobs.boolean(label: '$label Enabled', initialValue: false) ? $body : null"
      : body;
}

String _emitBorderSide(
  String parameterName,
  bool isNullable,
  Map<String, String> enumFirstValues,
  Map<String, List<String>> enumConstants,
) {
  final label = _labelFor(parameterName);
  final widthBounds = _calculateSliderBounds(1.0);
  final body =
      '''
BorderSide(
  color: context.knobs.options<Color>(
    label: '$label » Color',
    options: const [
      Option(label: 'Blue', value: Colors.blue),
      Option(label: 'Green', value: Colors.green),
      Option(label: 'Red', value: Colors.red),
      Option(label: 'Grey', value: Colors.grey),
      Option(label: 'Black', value: Colors.black),
    ],
    initial: Colors.blue,
  ),
  width: context.knobs.double.slider(
    label: '$label » Width',
    initialValue: 1.0,
    min: ${widthBounds.min},
    max: ${widthBounds.max},
  ),
)''';
  return isNullable
      ? "context.knobs.boolean(label: '$label Enabled', initialValue: false) ? $body : null"
      : body;
}

String _emitBoxShadow(
  String parameterName,
  bool isNullable,
  Map<String, String> enumFirstValues,
  Map<String, List<String>> enumConstants,
) {
  final label = _labelFor(parameterName);
  final blurRadiusBounds = _calculateSliderBounds(8.0);
  final spreadRadiusBounds = _calculateSliderBounds(0.0);
  final offsetXBounds = _calculateSliderBounds(0.0);
  final offsetYBounds = _calculateSliderBounds(4.0);
  final body =
      '''
BoxShadow(
  color: context.knobs.options<Color>(
    label: '$label » Color',
    options: const [
      Option(label: 'Black12', value: Colors.black12),
      Option(label: 'Black26', value: Colors.black26),
      Option(label: 'Grey', value: Colors.grey),
    ],
    initial: Colors.black12,
  ),
  blurRadius: context.knobs.double.slider(
    label: '$label » Blur Radius',
    initialValue: 8.0,
    min: ${blurRadiusBounds.min},
    max: ${blurRadiusBounds.max},
  ),
  spreadRadius: context.knobs.double.slider(
    label: '$label » Spread Radius',
    initialValue: 0.0,
    min: ${spreadRadiusBounds.min},
    max: ${spreadRadiusBounds.max},
  ),
  offset: Offset(
    context.knobs.double.slider(
      label: '$label » Offset X',
      initialValue: 0.0,
      min: ${offsetXBounds.min},
      max: ${offsetXBounds.max},
    ),
    context.knobs.double.slider(
      label: '$label » Offset Y',
      initialValue: 4.0,
      min: ${offsetYBounds.min},
      max: ${offsetYBounds.max},
    ),
  ),
)''';
  return isNullable
      ? "context.knobs.boolean(label: '$label Enabled', initialValue: false) ? $body : null"
      : body;
}

String _emitButtonStyle(
  String parameterName,
  bool isNullable,
  Map<String, String> enumFirstValues,
  Map<String, List<String>> enumConstants,
) {
  final label = _labelFor(parameterName);
  final textStyle = _emitTextStyle(
    '${parameterName}_textStyle',
    false,
    enumFirstValues,
    enumConstants,
  );
  final body =
      '''
ButtonStyle(
  backgroundColor: MaterialStatePropertyAll(
    context.knobs.options<Color>(
      label: '$label » Background',
      options: const [
        Option(label: 'Blue', value: Colors.blue),
        Option(label: 'Green', value: Colors.green),
        Option(label: 'Grey', value: Colors.grey),
        Option(label: 'Red', value: Colors.red),
        Option(label: 'Black', value: Colors.black),
      ],
      initial: Colors.blue,
    ),
  ),
  foregroundColor: MaterialStatePropertyAll(
    context.knobs.options<Color>(
      label: '$label » Foreground',
      options: const [
        Option(label: 'White', value: Colors.white),
        Option(label: 'Black', value: Colors.black),
        Option(label: 'Blue', value: Colors.blue),
        Option(label: 'Red', value: Colors.red),
      ],
      initial: Colors.white,
    ),
  ),
  padding: MaterialStatePropertyAll(
    EdgeInsets.symmetric(
      horizontal: context.knobs.double.slider(
        label: '$label » Padding Horizontal',
        initialValue: 16.0,
        min: ${_calculateSliderBounds(16.0).min},
        max: ${_calculateSliderBounds(16.0).max},
      ),
      vertical: context.knobs.double.slider(
        label: '$label » Padding Vertical',
        initialValue: 12.0,
        min: ${_calculateSliderBounds(12.0).min},
        max: ${_calculateSliderBounds(12.0).max},
      ),
    ),
  ),
  textStyle: MaterialStatePropertyAll($textStyle),
)''';
  return isNullable
      ? "context.knobs.boolean(label: '$label Enabled', initialValue: false) ? $body : null"
      : body;
}

String _emitEdgeInsets(
  String parameterName,
  bool isNullable,
  Map<String, String> enumFirstValues,
  Map<String, List<String>> enumConstants,
) {
  final label = _labelFor(parameterName);
  final paddingBounds = _calculateSliderBounds(16.0);
  final body =
      '''
EdgeInsets.only(
  left: context.knobs.double.slider(
    label: '$label » Left',
    initialValue: 16.0,
    min: ${paddingBounds.min},
    max: ${paddingBounds.max},
  ),
  top: context.knobs.double.slider(
    label: '$label » Top',
    initialValue: 16.0,
    min: ${paddingBounds.min},
    max: ${paddingBounds.max},
  ),
  right: context.knobs.double.slider(
    label: '$label » Right',
    initialValue: 16.0,
    min: ${paddingBounds.min},
    max: ${paddingBounds.max},
  ),
  bottom: context.knobs.double.slider(
    label: '$label » Bottom',
    initialValue: 16.0,
    min: ${paddingBounds.min},
    max: ${paddingBounds.max},
  ),
)''';
  return isNullable
      ? "context.knobs.boolean(label: '$label Enabled', initialValue: false) ? $body : null"
      : body;
}

String _enumOptionsExpression(
  String enumType,
  Map<String, List<String>> enumConstants,
  String label,
) {
  final values = enumConstants[enumType];
  if (values == null || values.isEmpty) {
    return '$enumType.values.first';
  }
  final options = values
      .map((value) => "Option(label: '$value', value: $enumType.$value)")
      .join(', ');
  final initial = '$enumType.${values.first}';
  return "context.knobs.options<$enumType>(label: '$label', options: const [$options], initial: $initial)";
}

String _emitNotificationModel(
  String parameterName,
  Map<String, List<String>> enumConstants,
) {
  final typeExpr = _enumOptionsExpression(
    'NotificationType',
    enumConstants,
    '${_labelFor(parameterName)} Type',
  );
  final titleLabel = _labelFor('${parameterName}_title');
  final descriptionLabel = _labelFor('${parameterName}_description');
  return 'NotificationModel('
      'type: $typeExpr, '
      "title: context.knobs.string(label: '$titleLabel', initialValue: 'High Value Deal'), "
      "description: context.knobs.string(label: '$descriptionLabel', initialValue: 'Approve the pending deal'), "
      'timestamp: DateTime.now(), '
      'additionalData: const {"badgeCount": 3}'
      ')';
}

String _emitRequestModel(
  String parameterName,
  Map<String, List<String>> enumConstants,
) {
  final categoryLabel = _labelFor('${parameterName}_category');
  final typeLabel = _labelFor('${parameterName}_type');
  final statusLabel = _labelFor('${parameterName}_status');
  final createdLabel = _labelFor('${parameterName}_created_at');
  return 'RequestModel('
      "category: context.knobs.string(label: '$categoryLabel', initialValue: 'Support'), "
      "type: context.knobs.string(label: '$typeLabel', initialValue: 'Account'), "
      "status: context.knobs.string(label: '$statusLabel', initialValue: 'Open'), "
      "createdAt: context.knobs.string(label: '$createdLabel', initialValue: '2025-01-10')"
      ')';
}

String _emitWallet(
  String parameterName,
  Map<String, List<String>> enumConstants,
) {
  final currencyLabel = _labelFor('${parameterName}_currency');
  final flagLabel = _labelFor('${parameterName}_flag');
  final balanceLabel = _labelFor('${parameterName}_balance');
  final idLabel = _labelFor('${parameterName}_id');
  return 'Wallet('
      "currency: context.knobs.string(label: '$currencyLabel', initialValue: 'USD'), "
      "flag: context.knobs.string(label: '$flagLabel', initialValue: '🇺🇸'), "
      "balance: context.knobs.double.slider(label: '$balanceLabel', initialValue: 1250.5, min: 0, max: 10000), "
      "id: context.knobs.string(label: '$idLabel', initialValue: 'WLT-001')"
      ')';
}

String _emitTradingDetail(
  String parameterName,
  Map<String, List<String>> enumConstants,
) {
  final labelLabel = _labelFor('${parameterName}_label');
  final valueLabel = _labelFor('${parameterName}_value');
  final colorLabel = _labelFor('${parameterName}_color');
  final colorExpr =
      "context.knobs.options<Color>(label: '$colorLabel', options: const ["
      "Option(label: 'Green', value: Colors.green), "
      "Option(label: 'Red', value: Colors.red), "
      "Option(label: 'Blue', value: Colors.blue)"
      "], initial: Colors.green)";
  return 'TradingDetail('
      "label: context.knobs.string(label: '$labelLabel', initialValue: 'Spread'), "
      "value: context.knobs.string(label: '$valueLabel', initialValue: '0.2 pips'), "
      'valueColor: $colorExpr'
      ')';
}

String _emitFxDropdownOption(
  String parameterName,
  Map<String, List<String>> enumConstants,
) {
  final accountLabel = _labelFor('${parameterName}_account');
  final displayLabel = _labelFor('${parameterName}_display');
  final balanceLabel = _labelFor('${parameterName}_balance');
  final bankLabel = _labelFor('${parameterName}_bank');
  return 'FxDropdownOption('
      "accountNumber: context.knobs.string(label: '$accountLabel', initialValue: '879991'), "
      "displayText: context.knobs.string(label: '$displayLabel', initialValue: 'Arohan Financial'), "
      "balance: context.knobs.string(label: '$balanceLabel', initialValue: '1,000'), "
      "bankName: context.knobs.string(label: '$bankLabel', initialValue: 'Bridge Bank')"
      ')';
}
