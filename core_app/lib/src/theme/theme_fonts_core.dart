import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Core font management system that reads font configuration from JSON
/// and provides styling helpers for headings and body text.
///
/// This class integrates with Google Fonts and provides fallback fonts
/// if the requested fonts are not available.
///
/// Example usage:
/// ```dart
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///
///   // Load config from JSON file or API
///   final config = await loadConfigFromJson('assets/data/tenant_config.json');
///
///   // Initialize fonts
///   await FontCore.initFromConfig(config);
///
///   runApp(MyApp());
/// }
///
/// class MyApp extends StatelessWidget {
///   @override
///   Widget build(BuildContext context) {
///     return MaterialApp(
///       theme: FontCore.themeDataFromConfig(config),
///       home: MyHomePage(),
///     );
///   }
/// }
/// ```
class FontCore {
  FontCore._();

  // Default font names (safe Google Fonts)
  static const String _defaultHeadingFont = 'Roboto';
  static const String _defaultBodyFont = 'Inter';

  // Default scale values (percentage of base size)
  static const double _defaultHeadingScale = 100.0;
  static const double _defaultBodyScale = 100.0;

  // Base font sizes (in pixels)
  static const double _baseHeadingSize = 24.0;
  static const double _baseBodySize = 16.0;

  // Cached font names and scales
  static String _headingFontName = _defaultHeadingFont;
  static String _bodyFontName = _defaultBodyFont;
  static double _headingScale = _defaultHeadingScale;
  static double _bodyScale = _defaultBodyScale;

  /// Initialize fonts from a configuration map.
  ///
  /// The config should have this structure:
  /// ```json
  /// {
  ///   "typography": {
  ///     "heading": { "font": "Roboto", "scale": 100 },
  ///     "body": { "font": "Inter", "scale": 100 }
  ///   }
  /// }
  /// ```
  ///
  /// This method is resilient to nulls/errors and will use defaults
  /// if the config is invalid or missing.
  ///
  /// Returns `true` if initialization was successful, `false` otherwise.
  static Future<bool> initFromConfig(Map<String, dynamic>? config) async {
    try {
      if (config == null) {
        _useDefaults();
        return false;
      }

      final typography = config['typography'];
      if (typography == null || typography is! Map<String, dynamic>) {
        _useDefaults();
        return false;
      }

      // Extract heading font config
      final heading = typography['heading'];
      if (heading is Map<String, dynamic>) {
        final fontName = heading['font']?.toString();
        final scale = _parseScale(heading['scale']);

        if (fontName != null && fontName.isNotEmpty) {
          _headingFontName = fontName;
          _headingScale = scale;
        } else {
          _useDefaultHeading();
        }
      } else {
        _useDefaultHeading();
      }

      // Extract body font config
      final body = typography['body'];
      if (body is Map<String, dynamic>) {
        final fontName = body['font']?.toString();
        final scale = _parseScale(body['scale']);

        if (fontName != null && fontName.isNotEmpty) {
          _bodyFontName = fontName;
          _bodyScale = scale;
        } else {
          _useDefaultBody();
        }
      } else {
        _useDefaultBody();
      }

      // Validate fonts by attempting to load them
      await _validateAndSetFonts();

      return true;
    } catch (e) {
      debugPrint('FontCore.initFromConfig error: $e');
      _useDefaults();
      return false;
    }
  }

  /// Parse scale value from config, ensuring it's a valid number.
  static double _parseScale(dynamic value) {
    if (value == null) return 100.0;
    if (value is num) return value.toDouble();
    if (value is String) {
      final parsed = double.tryParse(value);
      return parsed ?? 100.0;
    }
    return 100.0;
  }

  /// Use default font settings.
  static void _useDefaults() {
    _useDefaultHeading();
    _useDefaultBody();
  }

  /// Use default heading font settings.
  static void _useDefaultHeading() {
    _headingFontName = _defaultHeadingFont;
    _headingScale = _defaultHeadingScale;
  }

  /// Use default body font settings.
  static void _useDefaultBody() {
    _bodyFontName = _defaultBodyFont;
    _bodyScale = _defaultBodyScale;
  }

  /// Validate fonts and set fallbacks if needed.
  static Future<void> _validateAndSetFonts() async {
    try {
      // Try to load heading font
      try {
        await GoogleFonts.pendingFonts([
          GoogleFonts.getFont(_headingFontName),
        ]);
      } catch (e) {
        debugPrint(
            'FontCore: Heading font "$_headingFontName" not available, using fallback');
        _headingFontName = _defaultHeadingFont;
      }

      // Try to load body font
      try {
        await GoogleFonts.pendingFonts([
          GoogleFonts.getFont(_bodyFontName),
        ]);
      } catch (e) {
        debugPrint(
            'FontCore: Body font "$_bodyFontName" not available, using fallback');
        _bodyFontName = _defaultBodyFont;
      }
    } catch (e) {
      debugPrint('FontCore: Font validation error: $e');
      _useDefaults();
    }
  }

  /// Get a heading text style with customizable properties.
  ///
  /// Parameters:
  /// - [sizePx]: Font size in pixels. If null, uses base size * scale.
  /// - [fontWeight]: Font weight (default: FontWeight.w600).
  /// - [color]: Text color (default: Colors.black).
  /// - [letterSpacing]: Letter spacing (default: null).
  /// - [height]: Line height multiplier (default: null).
  ///
  /// Example:
  /// ```dart
  /// Text(
  ///   'Heading',
  ///   style: FontCore.headingStyle(
  ///     sizePx: 32,
  ///     fontWeight: FontWeight.bold,
  ///     color: Colors.blue,
  ///   ),
  /// )
  /// ```
  static TextStyle headingStyle({
    double? sizePx,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    final fontSize = sizePx ?? (_baseHeadingSize * _headingScale / 100.0);
    final font = GoogleFonts.getFont(
      _headingFontName,
      fontSize: fontSize,
      fontWeight: fontWeight ?? FontWeight.w600,
      letterSpacing: letterSpacing,
      height: height,
      color: color,
    );

    return font.copyWith(
      color: color,
      fontWeight: fontWeight ?? FontWeight.w600,
    );
  }

  /// Get a body text style with customizable properties.
  ///
  /// Parameters:
  /// - [sizePx]: Font size in pixels. If null, uses base size * scale.
  /// - [fontWeight]: Font weight (default: FontWeight.normal).
  /// - [color]: Text color (default: Colors.black87).
  /// - [letterSpacing]: Letter spacing (default: null).
  /// - [height]: Line height multiplier (default: null).
  ///
  /// Example:
  /// ```dart
  /// Text(
  ///   'Body text',
  ///   style: FontCore.bodyStyle(
  ///     sizePx: 16,
  ///     color: Colors.grey[700],
  ///   ),
  /// )
  /// ```
  static TextStyle bodyStyle({
    double? sizePx,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    final fontSize = sizePx ?? (_baseBodySize * _bodyScale / 100.0);
    final font = GoogleFonts.getFont(
      _bodyFontName,
      fontSize: fontSize,
      fontWeight: fontWeight ?? FontWeight.normal,
      letterSpacing: letterSpacing,
      height: height,
      color: color,
    );

    return font.copyWith(
      color: color,
      fontWeight: fontWeight ?? FontWeight.normal,
    );
  }

  /// Generate a complete TextTheme with heading and body colors.
  ///
  /// Parameters:
  /// - [headingColor]: Color for all heading styles (default: Colors.black).
  /// - [bodyColor]: Color for all body styles (default: Colors.black87).
  ///
  /// Returns a [TextTheme] that can be used in [ThemeData.textTheme].
  ///
  /// Example:
  /// ```dart
  /// ThemeData(
  ///   textTheme: FontCore.textTheme(
  ///     headingColor: Colors.blue,
  ///     bodyColor: Colors.grey[800],
  ///   ),
  /// )
  /// ```
  static TextTheme textTheme({
    Color? headingColor,
    Color? bodyColor,
  }) {
    final heading = headingColor ?? Colors.black;
    final body = bodyColor ?? Colors.black87;

    return TextTheme(
      displayLarge: headingStyle(
        sizePx: 57,
        fontWeight: FontWeight.w400,
        color: heading,
      ),
      displayMedium: headingStyle(
        sizePx: 45,
        fontWeight: FontWeight.w400,
        color: heading,
      ),
      displaySmall: headingStyle(
        sizePx: 36,
        fontWeight: FontWeight.w400,
        color: heading,
      ),
      headlineLarge: headingStyle(
        sizePx: 32,
        fontWeight: FontWeight.w400,
        color: heading,
      ),
      headlineMedium: headingStyle(
        sizePx: 28,
        fontWeight: FontWeight.w400,
        color: heading,
      ),
      headlineSmall: headingStyle(
        sizePx: 24,
        fontWeight: FontWeight.w400,
        color: heading,
      ),
      titleLarge: headingStyle(
        sizePx: 22,
        fontWeight: FontWeight.w500,
        color: heading,
      ),
      titleMedium: headingStyle(
        sizePx: 16,
        fontWeight: FontWeight.w500,
        color: heading,
      ),
      titleSmall: headingStyle(
        sizePx: 14,
        fontWeight: FontWeight.w500,
        color: heading,
      ),
      bodyLarge: bodyStyle(
        sizePx: 16,
        fontWeight: FontWeight.w400,
        color: body,
      ),
      bodyMedium: bodyStyle(
        sizePx: 14,
        fontWeight: FontWeight.w400,
        color: body,
      ),
      bodySmall: bodyStyle(
        sizePx: 12,
        fontWeight: FontWeight.w400,
        color: body,
      ),
      labelLarge: bodyStyle(
        sizePx: 14,
        fontWeight: FontWeight.w500,
        color: body,
      ),
      labelMedium: bodyStyle(
        sizePx: 12,
        fontWeight: FontWeight.w500,
        color: body,
      ),
      labelSmall: bodyStyle(
        sizePx: 11,
        fontWeight: FontWeight.w500,
        color: body,
      ),
    );
  }

  /// Build a complete ThemeData from configuration.
  ///
  /// This helper integrates textTheme with basic colors from the config.
  /// The config should have this structure:
  /// ```json
  /// {
  ///   "typography": {
  ///     "heading": { "font": "Roboto", "scale": 100 },
  ///     "body": { "font": "Inter", "scale": 100 }
  ///   },
  ///   "colors": {
  ///     "general": {
  ///       "primary": "#5869FD",
  ///       "background": "#F0F0F0"
  ///     },
  ///     "typography": {
  ///       "headingText": "#000000",
  ///       "bodyText": "#4C4C4C"
  ///     }
  ///   }
  /// }
  /// ```
  ///
  /// Returns a [ThemeData] with textTheme and basic color scheme.
  ///
  /// Example:
  /// ```dart
  /// final theme = FontCore.themeDataFromConfig(config);
  /// MaterialApp(theme: theme, ...)
  /// ```
  static ThemeData themeDataFromConfig(Map<String, dynamic>? config) {
    // Extract colors from config
    Color? headingColor;
    Color? bodyColor;
    Color? primaryColor;
    Color? backgroundColor;

    try {
      final colors = config?['colors'];
      if (colors is Map<String, dynamic>) {
        // Extract typography colors
        final typography = colors['typography'];
        if (typography is Map<String, dynamic>) {
          headingColor = _parseColor(typography['headingText']);
          bodyColor = _parseColor(typography['bodyText']);
        }

        // Extract general colors
        final general = colors['general'];
        if (general is Map<String, dynamic>) {
          primaryColor = _parseColor(general['primary']);
          backgroundColor = _parseColor(general['background']);
        }
      }
    } catch (e) {
      debugPrint('FontCore.themeDataFromConfig: Error parsing colors: $e');
    }

    return ThemeData(
      useMaterial3: true,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      textTheme: textTheme(
        headingColor: headingColor,
        bodyColor: bodyColor,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor ?? const Color(0xFF5869FD),
        brightness: Brightness.light,
      ),
    );
  }

  /// Parse a color from hex string or return null.
  static Color? _parseColor(dynamic value) {
    if (value == null) return null;
    if (value is String) {
      final hex = value.replaceAll('#', '');
      if (hex.length == 6 || hex.length == 8) {
        try {
          return Color(int.parse('FF$hex', radix: 16));
        } catch (e) {
          return null;
        }
      }
    }
    return null;
  }

  /// Get the current heading font name.
  static String get headingFontName => _headingFontName;

  /// Get the current body font name.
  static String get bodyFontName => _bodyFontName;

  /// Get the current heading scale.
  static double get headingScale => _headingScale;

  /// Get the current body scale.
  static double get bodyScale => _bodyScale;
}
