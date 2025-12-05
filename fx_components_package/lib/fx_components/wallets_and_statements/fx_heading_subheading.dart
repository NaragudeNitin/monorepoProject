import 'package:flutter/material.dart';

class FxHeadingSubheadingTheme {
  final Color? backgroundColor;
  final EdgeInsetsGeometry padding;
  final double spacing;
  final CrossAxisAlignment alignment;
  final MainAxisAlignment mainAxisAlignment;

  const FxHeadingSubheadingTheme({
    this.backgroundColor,
    required this.padding,
    required this.spacing,
    required this.alignment,
    required this.mainAxisAlignment,
  });

  FxHeadingSubheadingTheme copyWith({
    Color? backgroundColor,
    EdgeInsetsGeometry? padding,
    double? spacing,
    CrossAxisAlignment? alignment,
    MainAxisAlignment? mainAxisAlignment,
  }) {
    return FxHeadingSubheadingTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      padding: padding ?? this.padding,
      spacing: spacing ?? this.spacing,
      alignment: alignment ?? this.alignment,
      mainAxisAlignment: mainAxisAlignment ?? this.mainAxisAlignment,
    );
  }
}

class FxHeadingSubheading extends StatelessWidget {
  final String heading;
  final String subheading;
  final FxHeadingSubheadingTheme? theme;
  
  // Heading customization
  final Color? headingColor;
  final double? headingFontSize;
  final FontWeight? headingFontWeight;
  final FontStyle? headingFontStyle;
  final double? headingLetterSpacing;
  final double? headingWordSpacing;
  final TextDecoration? headingTextDecoration;
  final Color? headingDecorationColor;
  final TextDecorationStyle? headingDecorationStyle;
  final double? headingDecorationThickness;
  
  // Subheading customization
  final Color? subheadingColor;
  final double? subheadingFontSize;
  final FontWeight? subheadingFontWeight;
  final FontStyle? subheadingFontStyle;
  final double? subheadingLetterSpacing;
  final double? subheadingWordSpacing;
  final TextDecoration? subheadingTextDecoration;
  final Color? subheadingDecorationColor;
  final TextDecorationStyle? subheadingDecorationStyle;
  final double? subheadingDecorationThickness;

  const FxHeadingSubheading({
    super.key,
    required this.heading,
    required this.subheading,
    this.theme,
    this.headingColor,
    this.headingFontSize,
    this.headingFontWeight,
    this.headingFontStyle,
    this.headingLetterSpacing,
    this.headingWordSpacing,
    this.headingTextDecoration,
    this.headingDecorationColor,
    this.headingDecorationStyle,
    this.headingDecorationThickness,
    this.subheadingColor,
    this.subheadingFontSize,
    this.subheadingFontWeight,
    this.subheadingFontStyle,
    this.subheadingLetterSpacing,
    this.subheadingWordSpacing,
    this.subheadingTextDecoration,
    this.subheadingDecorationColor,
    this.subheadingDecorationStyle,
    this.subheadingDecorationThickness,
  });

  /// Factory constructor for a dark theme heading-subheading (matching the image)
  factory FxHeadingSubheading.dark({
    Key? key,
    required String heading,
    required String subheading,
    Color? backgroundColor,
    EdgeInsetsGeometry? padding,
    double? spacing,
    CrossAxisAlignment? alignment,
    MainAxisAlignment? mainAxisAlignment,
    // Heading customization
    Color? headingColor,
    double? headingFontSize,
    FontWeight? headingFontWeight,
    FontStyle? headingFontStyle,
    double? headingLetterSpacing,
    double? headingWordSpacing,
    TextDecoration? headingTextDecoration,
    Color? headingDecorationColor,
    TextDecorationStyle? headingDecorationStyle,
    double? headingDecorationThickness,
    // Subheading customization
    Color? subheadingColor,
    double? subheadingFontSize,
    FontWeight? subheadingFontWeight,
    FontStyle? subheadingFontStyle,
    double? subheadingLetterSpacing,
    double? subheadingWordSpacing,
    TextDecoration? subheadingTextDecoration,
    Color? subheadingDecorationColor,
    TextDecorationStyle? subheadingDecorationStyle,
    double? subheadingDecorationThickness,
  }) {
    return FxHeadingSubheading(
      key: key,
      heading: heading,
      subheading: subheading,
      theme: FxHeadingSubheadingTheme(
        backgroundColor: backgroundColor ?? Colors.transparent,
        padding: padding ?? const EdgeInsets.all(16.0),
        spacing: spacing ?? 4.0,
        alignment: alignment ?? CrossAxisAlignment.start,
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
      ),
      headingColor: headingColor ?? Colors.grey.shade400,
      headingFontSize: headingFontSize ?? 14.0,
      headingFontWeight: headingFontWeight ?? FontWeight.w400,
      headingFontStyle: headingFontStyle ?? FontStyle.normal,
      headingLetterSpacing: headingLetterSpacing,
      headingWordSpacing: headingWordSpacing,
      headingTextDecoration: headingTextDecoration,
      headingDecorationColor: headingDecorationColor,
      headingDecorationStyle: headingDecorationStyle,
      headingDecorationThickness: headingDecorationThickness,
      subheadingColor: subheadingColor ?? Colors.grey.shade300,
      subheadingFontSize: subheadingFontSize ?? 18.0,
      subheadingFontWeight: subheadingFontWeight ?? FontWeight.w600,
      subheadingFontStyle: subheadingFontStyle ?? FontStyle.normal,
      subheadingLetterSpacing: subheadingLetterSpacing,
      subheadingWordSpacing: subheadingWordSpacing,
      subheadingTextDecoration: subheadingTextDecoration,
      subheadingDecorationColor: subheadingDecorationColor,
      subheadingDecorationStyle: subheadingDecorationStyle,
      subheadingDecorationThickness: subheadingDecorationThickness,
    );
  }

  /// Factory constructor for a fully customizable heading-subheading
  factory FxHeadingSubheading.fullyCustomizable({
    Key? key,
    required String heading,
    required String subheading,
    Color? backgroundColor,
    EdgeInsetsGeometry? padding,
    double? spacing,
    CrossAxisAlignment? alignment,
    MainAxisAlignment? mainAxisAlignment,
    // Heading customization
    Color? headingColor,
    double? headingFontSize,
    FontWeight? headingFontWeight,
    FontStyle? headingFontStyle,
    double? headingLetterSpacing,
    double? headingWordSpacing,
    TextDecoration? headingTextDecoration,
    Color? headingDecorationColor,
    TextDecorationStyle? headingDecorationStyle,
    double? headingDecorationThickness,
    // Subheading customization
    Color? subheadingColor,
    double? subheadingFontSize,
    FontWeight? subheadingFontWeight,
    FontStyle? subheadingFontStyle,
    double? subheadingLetterSpacing,
    double? subheadingWordSpacing,
    TextDecoration? subheadingTextDecoration,
    Color? subheadingDecorationColor,
    TextDecorationStyle? subheadingDecorationStyle,
    double? subheadingDecorationThickness,
  }) {
    return FxHeadingSubheading(
      key: key,
      heading: heading,
      subheading: subheading,
      theme: FxHeadingSubheadingTheme(
        backgroundColor: backgroundColor,
        padding: padding ?? const EdgeInsets.all(16.0),
        spacing: spacing ?? 4.0,
        alignment: alignment ?? CrossAxisAlignment.start,
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
      ),
      headingColor: headingColor,
      headingFontSize: headingFontSize,
      headingFontWeight: headingFontWeight,
      headingFontStyle: headingFontStyle,
      headingLetterSpacing: headingLetterSpacing,
      headingWordSpacing: headingWordSpacing,
      headingTextDecoration: headingTextDecoration,
      headingDecorationColor: headingDecorationColor,
      headingDecorationStyle: headingDecorationStyle,
      headingDecorationThickness: headingDecorationThickness,
      subheadingColor: subheadingColor,
      subheadingFontSize: subheadingFontSize,
      subheadingFontWeight: subheadingFontWeight,
      subheadingFontStyle: subheadingFontStyle,
      subheadingLetterSpacing: subheadingLetterSpacing,
      subheadingWordSpacing: subheadingWordSpacing,
      subheadingTextDecoration: subheadingTextDecoration,
      subheadingDecorationColor: subheadingDecorationColor,
      subheadingDecorationStyle: subheadingDecorationStyle,
      subheadingDecorationThickness: subheadingDecorationThickness,
    );
  }

  @override
  Widget build(BuildContext context) {
    final FxHeadingSubheadingTheme effectiveTheme = theme ?? _defaultTheme;

    // Create heading text style with all customizable options
    final headingTextStyle = TextStyle(
      color: headingColor ?? Colors.grey.shade600,
      fontSize: headingFontSize ?? 14.0,
      fontWeight: headingFontWeight ?? FontWeight.w400,
      fontStyle: headingFontStyle ?? FontStyle.normal,
      letterSpacing: headingLetterSpacing,
      wordSpacing: headingWordSpacing,
      decoration: headingTextDecoration,
      decorationColor: headingDecorationColor,
      decorationStyle: headingDecorationStyle,
      decorationThickness: headingDecorationThickness,
    );

    // Create subheading text style with all customizable options
    final subheadingTextStyle = TextStyle(
      color: subheadingColor ?? Colors.grey.shade800,
      fontSize: subheadingFontSize ?? 18.0,
      fontWeight: subheadingFontWeight ?? FontWeight.w600,
      fontStyle: subheadingFontStyle ?? FontStyle.normal,
      letterSpacing: subheadingLetterSpacing,
      wordSpacing: subheadingWordSpacing,
      decoration: subheadingTextDecoration,
      decorationColor: subheadingDecorationColor,
      decorationStyle: subheadingDecorationStyle,
      decorationThickness: subheadingDecorationThickness,
    );

    return Container(
      color: effectiveTheme.backgroundColor,
      padding: effectiveTheme.padding,
      child: Column(
        crossAxisAlignment: effectiveTheme.alignment,
        mainAxisAlignment: effectiveTheme.mainAxisAlignment,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            heading,
            style: headingTextStyle,
          ),
          SizedBox(height: effectiveTheme.spacing),
          Text(
            subheading,
            style: subheadingTextStyle,
          ),
        ],
      ),
    );
  }
}

// Default theme
const FxHeadingSubheadingTheme _defaultTheme = FxHeadingSubheadingTheme(
  backgroundColor: Colors.transparent,
  padding: EdgeInsets.all(16.0),
  spacing: 4.0,
  alignment: CrossAxisAlignment.start,
  mainAxisAlignment: MainAxisAlignment.start,
);
