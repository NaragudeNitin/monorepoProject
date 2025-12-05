/// Example usage:
///
/// ```dart
/// final appTextTheme = AppTextTheme.fallback();
///
/// // Use in a Text widget
/// Text(
///   'Hello World',
///   style: appTextTheme.displayXl,
/// )
///
/// // Use in ThemeExtension
/// Theme(
///   data: ThemeData(
///     extensions: <ThemeExtension<dynamic>>[
///       appTextTheme,
///     ],
///   ),
///   child: ...,
/// )
/// ```
library;

import 'package:flutter/material.dart';

/// AppTextTheme defines a set of text styles for consistent typography across the app.
/// Extend this class to customize your own text theme.
class AppTextTheme extends ThemeExtension<AppTextTheme> {
  final TextStyle displayXl;
  final TextStyle displayXlSemiBold;
  final TextStyle displayL;
  final TextStyle displayLSemiBold;
  final TextStyle displayM;
  final TextStyle displayMSemiBold;
  final TextStyle displayS;
  final TextStyle displaySSemiBold;
  final TextStyle displayXs;
  final TextStyle displayXsSemiBold;
  final TextStyle displayXxs;
  final TextStyle displayXxsSemiBold;

  final TextStyle textL;
  final TextStyle textLMedium;
  final TextStyle textM;
  final TextStyle textMMedium;
  final TextStyle textS;
  final TextStyle textSMedium;
  final TextStyle textXs;
  final TextStyle textXsMedium;

  final TextStyle buttonL;
  final TextStyle buttonLBold;
  final TextStyle buttonS;
  final TextStyle buttonXs;

  final TextStyle captionXxs;
  final TextStyle captionXxsMedium;

  final TextStyle mobileBodySS;
  final TextStyle mobileBodySSBold;
  final TextStyle mobileBodyXsXs;
  final TextStyle mobileBodyXsXsBold;

  /// Creates an instance of AppTextTheme with all required text styles.
  ///
  /// Each property represents a specific text style variant used in the app.
  const AppTextTheme({
    required this.displayXl,
    required this.displayXlSemiBold,
    required this.displayL,
    required this.displayLSemiBold,
    required this.displayM,
    required this.displayMSemiBold,
    required this.displayS,
    required this.displaySSemiBold,
    required this.displayXs,
    required this.displayXsSemiBold,
    required this.displayXxs,
    required this.displayXxsSemiBold,
    required this.textL,
    required this.textLMedium,
    required this.textM,
    required this.textMMedium,
    required this.textS,
    required this.textSMedium,
    required this.textXs,
    required this.textXsMedium,
    required this.buttonL,
    required this.buttonLBold,
    required this.buttonS,
    required this.buttonXs,
    required this.captionXxs,
    required this.captionXxsMedium,
    required this.mobileBodySS,
    required this.mobileBodySSBold,
    required this.mobileBodyXsXs,
    required this.mobileBodyXsXsBold,
  });

  /// Returns a default AppTextTheme using a standard gray color and a specified font family.
  ///
  /// This factory provides fallback text styles for all variants.
  factory AppTextTheme.fallback() {
    final color = Colors.grey.shade600;
    const fontFamily = 'YourFontFamily';

    return AppTextTheme(
      displayXl: _ts(48, FontWeight.w400, 1.5, color, fontFamily),
      displayXlSemiBold: _ts(48, FontWeight.w700, 1.5, color, fontFamily),
      displayL: _ts(32, FontWeight.w400, 1.5, color, fontFamily),
      displayLSemiBold: _ts(32, FontWeight.w700, 1.5, color, fontFamily),
      displayM: _ts(24, FontWeight.w400, 1.5, color, fontFamily),
      displayMSemiBold: _ts(24, FontWeight.w700, 1.5, color, fontFamily),
      displayS: _ts(20, FontWeight.w400, 1.4, color, fontFamily),
      displaySSemiBold: _ts(20, FontWeight.w700, 1.4, color, fontFamily),
      displayXs: _ts(16, FontWeight.w400, 1.5, color, fontFamily),
      displayXsSemiBold: _ts(16, FontWeight.w700, 1.5, color, fontFamily),
      displayXxs: _ts(14, FontWeight.w400, 1.43, color, fontFamily),
      displayXxsSemiBold: _ts(14, FontWeight.w700, 1.43, color, fontFamily),
      textL: _ts(20, FontWeight.w400, 1.4, color, fontFamily),
      textLMedium: _ts(20, FontWeight.w500, 1.4, color, fontFamily),
      textM: _ts(16, FontWeight.w400, 1.5, color, fontFamily),
      textMMedium: _ts(16, FontWeight.w500, 1.5, color, fontFamily),
      textS: _ts(14, FontWeight.w400, 1.43, color, fontFamily),
      textSMedium: _ts(14, FontWeight.w500, 1.43, color, fontFamily),
      textXs: _ts(12, FontWeight.w400, 1.33, color, fontFamily),
      textXsMedium: _ts(12, FontWeight.w500, 1.33, color, fontFamily),
      buttonL: _ts(
        16,
        FontWeight.w400,
        1.5,
        color,
        fontFamily,
        letterSpacing: 0.16,
      ),
      buttonLBold: _ts(
        16,
        FontWeight.w700,
        1.5,
        color,
        fontFamily,
        letterSpacing: 0.2,
      ),
      buttonS: _ts(
        14,
        FontWeight.w400,
        1.43,
        color,
        fontFamily,
        letterSpacing: 0.18,
      ),
      buttonXs: _ts(
        12,
        FontWeight.w400,
        1.33,
        color,
        fontFamily,
        letterSpacing: 0.15,
      ),
      captionXxs: _ts(10, FontWeight.w400, 1.2, color, fontFamily),
      captionXxsMedium: _ts(10, FontWeight.w500, 1.2, color, fontFamily),
      mobileBodySS: _ts(10, FontWeight.w400, 1.2, color, fontFamily),
      mobileBodySSBold: _ts(10, FontWeight.w700, 1.2, color, fontFamily),
      mobileBodyXsXs: _ts(8, FontWeight.w400, 1.25, color, fontFamily),
      mobileBodyXsXsBold: _ts(8, FontWeight.w700, 1.25, color, fontFamily),
    );
  }

  /// Utility builder for text styles.
  ///
  /// [fontSize] - The size of the font.
  /// [fontWeight] - The weight of the font.
  /// [height] - The line height multiplier.
  /// [color] - The color of the text.
  /// [fontFamily] - The font family to use.
  /// [fontStyle] - The style of the font (normal/italic).
  /// [decoration] - Text decoration (underline/none/etc).
  /// [letterSpacing] - Optional letter spacing.
  static TextStyle _ts(
    double fontSize,
    FontWeight fontWeight,
    double height,
    Color color,
    String fontFamily, {
    FontStyle fontStyle = FontStyle.normal,
    TextDecoration decoration = TextDecoration.none,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      color: color,
      fontFamily: fontFamily,
      fontStyle: fontStyle,
      decoration: decoration,
      letterSpacing: letterSpacing,
    );
  }

  /// Returns a copy of this AppTextTheme with the given fields replaced by new values.
  @override
  AppTextTheme copyWith({
    TextStyle? displayXl,
    TextStyle? displayXlSemiBold,
    TextStyle? displayL,
    TextStyle? displayLSemiBold,
    TextStyle? displayM,
    TextStyle? displayMSemiBold,
    TextStyle? displayS,
    TextStyle? displaySSemiBold,
    TextStyle? displayXs,
    TextStyle? displayXsSemiBold,
    TextStyle? displayXxs,
    TextStyle? displayXxsSemiBold,
    TextStyle? textL,
    TextStyle? textLMedium,
    TextStyle? textM,
    TextStyle? textMMedium,
    TextStyle? textS,
    TextStyle? textSMedium,
    TextStyle? textXs,
    TextStyle? textXsMedium,
    TextStyle? buttonL,
    TextStyle? buttonLBold,
    TextStyle? buttonS,
    TextStyle? buttonXs,
    TextStyle? captionXxs,
    TextStyle? captionXxsMedium,
    TextStyle? mobileBodySS,
    TextStyle? mobileBodySSBold,
    TextStyle? mobileBodyXsXs,
    TextStyle? mobileBodyXsXsBold,
  }) {
    return AppTextTheme(
      displayXl: displayXl ?? this.displayXl,
      displayXlSemiBold: displayXlSemiBold ?? this.displayXlSemiBold,
      displayL: displayL ?? this.displayL,
      displayLSemiBold: displayLSemiBold ?? this.displayLSemiBold,
      displayM: displayM ?? this.displayM,
      displayMSemiBold: displayMSemiBold ?? this.displayMSemiBold,
      displayS: displayS ?? this.displayS,
      displaySSemiBold: displaySSemiBold ?? this.displaySSemiBold,
      displayXs: displayXs ?? this.displayXs,
      displayXsSemiBold: displayXsSemiBold ?? this.displayXsSemiBold,
      displayXxs: displayXxs ?? this.displayXxs,
      displayXxsSemiBold: displayXxsSemiBold ?? this.displayXxsSemiBold,
      textL: textL ?? this.textL,
      textLMedium: textLMedium ?? this.textLMedium,
      textM: textM ?? this.textM,
      textMMedium: textMMedium ?? this.textMMedium,
      textS: textS ?? this.textS,
      textSMedium: textSMedium ?? this.textSMedium,
      textXs: textXs ?? this.textXs,
      textXsMedium: textXsMedium ?? this.textXsMedium,
      buttonL: buttonL ?? this.buttonL,
      buttonLBold: buttonLBold ?? this.buttonLBold,
      buttonS: buttonS ?? this.buttonS,
      buttonXs: buttonXs ?? this.buttonXs,
      captionXxs: captionXxs ?? this.captionXxs,
      captionXxsMedium: captionXxsMedium ?? this.captionXxsMedium,
      mobileBodySS: mobileBodySS ?? this.mobileBodySS,
      mobileBodySSBold: mobileBodySSBold ?? this.mobileBodySSBold,
      mobileBodyXsXs: mobileBodyXsXs ?? this.mobileBodyXsXs,
      mobileBodyXsXsBold: mobileBodyXsXsBold ?? this.mobileBodyXsXsBold,
    );
  }

  /// Linearly interpolate between two AppTextTheme objects.
  /// Useful for theme transitions and animations.
  @override
  AppTextTheme lerp(ThemeExtension<AppTextTheme>? other, double t) {
    if (other is! AppTextTheme) return this;

    return AppTextTheme(
      displayXl: TextStyle.lerp(displayXl, other.displayXl, t)!,
      displayXlSemiBold: TextStyle.lerp(
        displayXlSemiBold,
        other.displayXlSemiBold,
        t,
      )!,
      displayL: TextStyle.lerp(displayL, other.displayL, t)!,
      displayLSemiBold: TextStyle.lerp(
        displayLSemiBold,
        other.displayLSemiBold,
        t,
      )!,
      displayM: TextStyle.lerp(displayM, other.displayM, t)!,
      displayMSemiBold: TextStyle.lerp(
        displayMSemiBold,
        other.displayMSemiBold,
        t,
      )!,
      displayS: TextStyle.lerp(displayS, other.displayS, t)!,
      displaySSemiBold: TextStyle.lerp(
        displaySSemiBold,
        other.displaySSemiBold,
        t,
      )!,
      displayXs: TextStyle.lerp(displayXs, other.displayXs, t)!,
      displayXsSemiBold: TextStyle.lerp(
        displayXsSemiBold,
        other.displayXsSemiBold,
        t,
      )!,
      displayXxs: TextStyle.lerp(displayXxs, other.displayXxs, t)!,
      displayXxsSemiBold: TextStyle.lerp(
        displayXxsSemiBold,
        other.displayXxsSemiBold,
        t,
      )!,
      textL: TextStyle.lerp(textL, other.textL, t)!,
      textLMedium: TextStyle.lerp(textLMedium, other.textLMedium, t)!,
      textM: TextStyle.lerp(textM, other.textM, t)!,
      textMMedium: TextStyle.lerp(textMMedium, other.textMMedium, t)!,
      textS: TextStyle.lerp(textS, other.textS, t)!,
      textSMedium: TextStyle.lerp(textSMedium, other.textSMedium, t)!,
      textXs: TextStyle.lerp(textXs, other.textXs, t)!,
      textXsMedium: TextStyle.lerp(textXsMedium, other.textXsMedium, t)!,
      buttonL: TextStyle.lerp(buttonL, other.buttonL, t)!,
      buttonLBold: TextStyle.lerp(buttonLBold, other.buttonLBold, t)!,
      buttonS: TextStyle.lerp(buttonS, other.buttonS, t)!,
      buttonXs: TextStyle.lerp(buttonXs, other.buttonXs, t)!,
      captionXxs: TextStyle.lerp(captionXxs, other.captionXxs, t)!,
      captionXxsMedium: TextStyle.lerp(
        captionXxsMedium,
        other.captionXxsMedium,
        t,
      )!,
      mobileBodySS: TextStyle.lerp(mobileBodySS, other.mobileBodySS, t)!,
      mobileBodySSBold: TextStyle.lerp(
        mobileBodySSBold,
        other.mobileBodySSBold,
        t,
      )!,
      mobileBodyXsXs: TextStyle.lerp(mobileBodyXsXs, other.mobileBodyXsXs, t)!,
      mobileBodyXsXsBold: TextStyle.lerp(
        mobileBodyXsXsBold,
        other.mobileBodyXsXsBold,
        t,
      )!,
    );
  }
}
