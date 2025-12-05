import 'package:flutter/material.dart';

/// A lightweight, opinionated text widget with handy presets.
///
/// This widget DOES NOT perform any translation. Pass already-localized
/// strings from your own i18n setup.
///
/// Example:
/// ```dart
/// FxText('Hello', size: 16, weight: FontWeight.w600);
/// FxText.h1('Title');
/// FxText.caption('Small note', color: Colors.grey);
/// ```
class FxText extends StatelessWidget {
  final String text;
  final double? size; // font size override
  final FontWeight? weight;
  final Color? color;
  final TextAlign? align;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? height; // line height (height multiple)
  final TextDecoration? decoration;
  final TextStyle? style; // additional style to merge last
  final String? fontFamily;
  final List<String>? fontFamilyFallback;
  final FontStyle? fontStyle;

  const FxText(
    this.text, {
    super.key,
    this.size,
    this.weight,
    this.color,
    this.align,
    this.overflow,
    this.maxLines,
    this.height,
    this.decoration,
    this.style,
    this.fontFamily,
    this.fontFamilyFallback,
    this.fontStyle,
  });

  /// Display styles based on Theme textTheme.
  const FxText.h1(
    this.text, {
    super.key,
    this.color,
    this.align,
    this.overflow,
    this.maxLines,
    this.decoration,
    this.style,
    this.fontFamily,
    this.fontFamilyFallback,
    this.fontStyle,
  }) : size = null,
       weight = FontWeight.w700,
       height = null;

  const FxText.h2(
    this.text, {
    super.key,
    this.color,
    this.align,
    this.overflow,
    this.maxLines,
    this.decoration,
    this.style,
    this.fontFamily,
    this.fontFamilyFallback,
    this.fontStyle,
  }) : size = null,
       weight = FontWeight.w700,
       height = null;

  const FxText.subtitle(
    this.text, {
    super.key,
    this.color,
    this.align,
    this.overflow,
    this.maxLines,
    this.decoration,
    this.style,
    this.fontFamily,
    this.fontFamilyFallback,
    this.fontStyle,
  }) : size = null,
       weight = FontWeight.w600,
       height = null;

  const FxText.body(
    this.text, {
    super.key,
    this.color,
    this.align,
    this.overflow,
    this.maxLines,
    this.decoration,
    this.style,
    this.fontFamily,
    this.fontFamilyFallback,
    this.fontStyle,
  }) : size = null,
       weight = FontWeight.w400,
       height = null;

  const FxText.caption(
    this.text, {
    super.key,
    this.color,
    this.align,
    this.overflow,
    this.maxLines,
    this.decoration,
    this.style,
    this.fontFamily,
    this.fontFamilyFallback,
    this.fontStyle,
  }) : size = 12,
       weight = FontWeight.w400,
       height = null;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // Start with a reasonable base depending on named constructor
    TextStyle base = textTheme.bodyMedium ?? const TextStyle();

    // Heuristic mapping for named constructors
    if (identical(weight, FontWeight.w700) && size == null && style == null) {
      // Could be h1 or h2; pick displayLarge/medium when available
      base = textTheme.displaySmall ?? textTheme.headlineMedium ?? base;
    }
    if (identical(weight, FontWeight.w600) && size == null && style == null) {
      base = textTheme.titleMedium ?? base;
    }
    if (size == 12 && style == null && weight == FontWeight.w400) {
      base = textTheme.labelSmall ?? textTheme.bodySmall ?? base;
    }

    TextStyle resolved = base;
    if (size != null) resolved = resolved.copyWith(fontSize: size);
    if (weight != null) resolved = resolved.copyWith(fontWeight: weight);
    if (color != null) resolved = resolved.copyWith(color: color);
    if (height != null) resolved = resolved.copyWith(height: height);
    if (decoration != null) {
      resolved = resolved.copyWith(decoration: decoration);
    }
    if (fontFamily != null || fontFamilyFallback != null || fontStyle != null) {
      resolved = resolved.copyWith(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFamilyFallback,
        fontStyle: fontStyle,
      );
    }
    if (style != null) resolved = resolved.merge(style);

    return Text(
      text,
      textAlign: align,
      overflow: overflow,
      maxLines: maxLines,
      style: resolved,
    );
  }
}
