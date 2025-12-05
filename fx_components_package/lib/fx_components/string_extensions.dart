import 'dart:convert' as convert;

import 'package:flutter/material.dart';

extension StringFormatX on String {
  /// Whether the string is empty after trimming whitespace.
  ///
  /// Usage:
  /// ```dart
  /// if (email.isBlank) { /* show error */ }
  /// ```
  bool get isBlank => trim().isEmpty;

  /// Capitalizes the first character; leaves the rest unchanged.
  ///
  /// Usage:
  /// ```dart
  /// 'hello'.capitalize(); // 'Hello'
  /// ```
  String capitalize() {
    if (isEmpty) return this;
    if (length == 1) return toUpperCase();
    return this[0].toUpperCase() + substring(1);
  }

  /// Capitalizes the first character of each whitespace-separated word.
  ///
  /// Usage:
  /// ```dart
  /// 'hello world'.toTitleCase(); // 'Hello World'
  /// ```
  String toTitleCase() {
    if (isEmpty) return this;
    return split(RegExp(r"\s+")).map((word) => word.capitalize()).join(' ');
  }

  /// Simple pluralization helper. For real i18n, prefer wiring your
  /// translator via [tr] to a proper plural rules engine.
  ///
  /// Usage:
  /// ```dart
  /// final label = 'item'.plural(count,
  ///   zero: 'No items',
  ///   one: '1 item',
  ///   many: '$count items',
  /// );
  /// ```
  String plural(num count, {String? zero, String? one, String? many}) {
    if (count == 0 && zero != null) return zero;
    if (count == 1 && one != null) return one;
    return many ?? this;
  }
}

// ---------------------------
// Additional rich extensions
// ---------------------------

extension StringCaseX on String {
  /// Lowercases only the first character.
  ///
  /// ```dart
  /// 'Hello'.toLowerFirst(); // 'hello'
  /// ```
  String toLowerFirst() {
    if (isEmpty) return this;
    if (length == 1) return toLowerCase();
    return this[0].toLowerCase() + substring(1);
  }

  /// Convert to camelCase.
  ///
  /// ```dart
  /// 'Hello world_example'.toCamelCase(); // 'helloWorldExample'
  /// ```
  String toCamelCase() {
    final words = _splitWords(this);
    if (words.isEmpty) return '';
    final first = words.first.toLowerCase();
    final rest = words.skip(1).map((w) => w.capitalize());
    return ([first, ...rest]).join();
  }

  /// Convert to PascalCase.
  ///
  /// ```dart
  /// 'hello world'.toPascalCase(); // 'HelloWorld'
  /// ```
  String toPascalCase() {
    final words = _splitWords(this);
    return words.map((w) => w.capitalize()).join();
  }

  /// Convert to snake_case.
  ///
  /// ```dart
  /// 'Hello worldExample'.toSnakeCase(); // 'hello_world_example'
  /// ```
  String toSnakeCase() {
    final words = _splitWords(this);
    return words.map((w) => w.toLowerCase()).join('_');
  }

  /// Convert to kebab-case.
  ///
  /// ```dart
  /// 'Hello worldExample'.toKebabCase(); // 'hello-world-example'
  /// ```
  String toKebabCase() {
    final words = _splitWords(this);
    return words.map((w) => w.toLowerCase()).join('-');
  }

  /// URL-friendly slug.
  ///
  /// ```dart
  /// 'Hello, World!'.slugify(); // 'hello-world'
  /// ```
  String slugify() {
    final base = replaceAll(
      RegExp(r"[^A-Za-z0-9\s-]+"),
      '',
    ).trim().replaceAll(RegExp(r"\s+"), '-');
    return base.toLowerCase();
  }
}

extension StringValidationX on String {
  /// Case-insensitive equality.
  ///
  /// ```dart
  /// 'Hello'.equalsIgnoreCase('hello'); // true
  /// 'HELLO'.equalsIgnoreCase('World'); // false
  /// ```
  bool equalsIgnoreCase(String other) => toLowerCase() == other.toLowerCase();

  /// Case-insensitive contains.
  ///
  /// ```dart
  /// 'Hello World'.containsIgnoreCase('world'); // true
  /// 'Hello World'.containsIgnoreCase('mars');  // false
  /// ```
  bool containsIgnoreCase(String other) {
    if (other.isEmpty) return true;
    return toLowerCase().contains(other.toLowerCase());
  }

  /// Returns true if the trimmed string is a number.
  ///
  /// ```dart
  /// '42'.isNumeric;      // true
  /// '-3.14'.isNumeric;   // true
  /// '4.2.0'.isNumeric;   // false
  /// 'abc'.isNumeric;     // false
  /// ```
  bool get isNumeric => RegExp(r'^-?\d+(?:\.\d+)?$').hasMatch(trim());

  /// Basic email format check.
  ///
  /// ```dart
  /// 'user@example.com'.isEmail; // true
  /// 'user@local'.isEmail;       // false
  /// ```
  bool get isEmail => RegExp(
    r'^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$',
    caseSensitive: false,
  ).hasMatch(trim());

  /// Digits only check.
  ///
  /// ```dart
  /// '12345'.isDigitsOnly; // true
  /// '12a45'.isDigitsOnly; // false
  /// ```
  bool get isDigitsOnly => RegExp(r'^\d+$').hasMatch(this);
}

extension StringTransformX on String {
  /// Keep only digits.
  ///
  /// ```dart
  /// '(123) 456-7890'.onlyDigits(); // '1234567890'
  /// ```
  String onlyDigits() => replaceAll(RegExp(r'\D+'), '');

  /// Keep only letters (A-Z, a-z).
  ///
  /// ```dart
  /// 'A1b2C3!'.onlyLetters(); // 'AbC'
  /// ```
  String onlyLetters() => replaceAll(RegExp(r'[^A-Za-z]+'), '');

  /// Keep only alphanumeric characters.
  ///
  /// ```dart
  /// 'abc-123_%'.onlyAlphanumerics(); // 'abc123'
  /// ```
  String onlyAlphanumerics() => replaceAll(RegExp(r'[^A-Za-z0-9]+'), '');

  /// Reverse the string (code-unit based).
  ///
  /// ```dart
  /// 'stressed'.reverse(); // 'desserts'
  /// ```
  String reverse() => split('').reversed.join();

  /// Repeat the string [times] times.
  ///
  /// ```dart
  /// '-'.repeat(5); // '-----'
  /// ```
  String repeat(int times) => List.filled(times.clamp(0, 1000000), this).join();

  /// Truncate to [max] chars and append [ellipsis] if needed.
  ///
  /// ```dart
  /// 'Hello world'.truncate(5); // 'Hello…'
  /// ```
  String truncate(int max, {String ellipsis = '…'}) {
    if (max <= 0) return '';
    if (length <= max) return this;
    if (max <= ellipsis.length) return substring(0, max);
    return substring(0, max - ellipsis.length) + ellipsis;
  }

  /// Safe substring with clamped bounds.
  ///
  /// ```dart
  /// 'abcdef'.safeSubstring(2, 4); // 'cd'
  /// 'abc'.safeSubstring(5, 10);  // '' (clamped)
  /// ```
  String safeSubstring(int start, [int? end]) {
    final s = start.clamp(0, length);
    final e = (end ?? length).clamp(0, length);
    if (e <= s) return '';
    return substring(s, e);
  }

  /// Replace all occurrences of [from] ignoring case.
  ///
  /// ```dart
  /// 'Hello World'.replaceAllIgnoreCase('world', 'Mars'); // 'Hello Mars'
  /// ```
  String replaceAllIgnoreCase(String from, String replace) {
    final pattern = RegExp(_escapeRegExp(from), caseSensitive: false);
    return replaceAll(pattern, replace);
  }

  /// Remove basic HTML tags.
  ///
  /// ```dart
  /// '<b>Hello</b> <i>World</i>'.removeHtmlTags(); // 'Hello World'
  /// ```
  String removeHtmlTags() => replaceAll(RegExp(r'<[^>]*>'), '');

  /// UTF8 -> base64.
  ///
  /// ```dart
  /// 'hello'.toBase64(); // 'aGVsbG8='
  /// ```
  String toBase64() => convert.base64.encode(convert.utf8.encode(this));

  /// base64 -> UTF8. Returns original string if decode fails.
  ///
  /// ```dart
  /// 'aGVsbG8='.fromBase64(); // 'hello'
  /// ```
  String fromBase64() {
    try {
      return convert.utf8.decode(convert.base64.decode(this));
    } catch (_) {
      return this;
    }
  }
}

extension StringParseX on String {
  /// Try parse to int.
  int? toInt() => int.tryParse(trim());

  /// Try parse to double.
  double? toDouble() => double.tryParse(trim());

  /// Try parse to num.
  num? toNum() => num.tryParse(trim());
}

// ---------------------------
// Helpers
// ---------------------------

String _escapeRegExp(String input) =>
    input.replaceAllMapped(RegExp(r'[.*+?^${}()|[\\]\\]'), (m) => '\\${m[0]}');

List<String> _splitWords(String input) {
  if (input.isEmpty) return const [];
  final replaced = input
      .replaceAll(RegExp(r'[_\-]+'), ' ')
      .replaceAll(RegExp(r'([a-z])([A-Z])'), r'$1 $2');
  return replaced.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
}

/// Signature for a translation function used by [LocalizationBridge].
///
/// Example (gen-l10n):
/// ```dart
/// LocalizationBridge.translator = (context, key, {params}) {
///   final l10n = AppLocalizations.of(context)!;
///   final map = <String, String>{
///     'welcome': l10n.welcome,
///   };
///   var value = map[key] ?? key;
///   params?.forEach((k, v) => value = value.replaceAll('{$k}', v));
///   return value;
/// };
/// ```
typedef StringTranslator =
    String Function(
      BuildContext context,
      String key, {
      Map<String, String>? params,
    });

/// Provides a simple bridge so this extension can work with any
/// localization approach (Flutter gen-l10n, intl, custom maps, etc.).
///
/// Set [LocalizationBridge.translator] once at app startup to wire in
/// your own translation lookup. If unset, strings are returned as-is.
class LocalizationBridge {
  /// Set this once during app startup to enable [.tr].
  ///
  /// Example setup in `main.dart`:
  /// ```dart
  /// void main() {
  ///   LocalizationBridge.translator = (context, key, {params}) => key;
  ///   runApp(const MyApp());
  /// }
  /// ```
  static StringTranslator? translator;
}

extension StringLocalizationX on String {
  /// Translate the string as a localization key using the configured
  /// [LocalizationBridge.translator]. If no translator is set, this
  /// returns the original string for graceful fallback.
  ///
  /// Usage:
  /// ```dart
  /// Text('welcome'.tr(context));
  /// Text('greeting_with_name'.tr(context, params: {'name': 'Mia'}));
  /// ```
  String tr(BuildContext context, {Map<String, String>? params}) {
    final fn = LocalizationBridge.translator;
    if (fn == null) return this;
    return fn(context, this, params: params);
  }
}
