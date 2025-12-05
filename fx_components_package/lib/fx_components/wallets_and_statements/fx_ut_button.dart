import 'package:flutter/material.dart';

class FxUTButton extends StatelessWidget {
  const FxUTButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.textStyle,
    this.fontWeight,
    this.fontStyle,
    this.fontColor,
    this.fontSize,
    this.underlineColor,
    this.underlineThickness,
    this.underlineStyle,
    this.padding,
    this.alignment,
    this.showUnderline = true,
    this.disabled = false,
    this.onLongPress,
  });

  /// The text to display on the button
  final String label;

  /// The callback that is called when the button is tapped
  final VoidCallback? onPressed;

  /// Custom text style for the button's label
  final TextStyle? textStyle;

  /// Font weight for the text
  final FontWeight? fontWeight;

  /// Font style for the text (normal, italic)
  final FontStyle? fontStyle;

  /// Font color for the text
  final Color? fontColor;

  /// Font size for the text
  final double? fontSize;

  /// Color of the underline
  final Color? underlineColor;

  /// Thickness of the underline
  final double? underlineThickness;

  /// Style of the underline (solid, dashed, dotted, double)
  final TextDecorationStyle? underlineStyle;

  /// Padding around the button
  final EdgeInsets? padding;

  /// Alignment of the text within the button
  final Alignment? alignment;

  /// Whether to show the underline
  final bool showUnderline;

  /// Whether the button is disabled
  final bool disabled;

  /// Callback for long press
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final isEnabled = !disabled && onPressed != null;
    final effectiveFontColor = isEnabled 
        ? (fontColor ?? const Color(0xFF1A73E8)) 
        : Colors.grey.shade400;
    final effectiveUnderlineColor = isEnabled 
        ? (underlineColor ?? fontColor ?? const Color(0xFF1A73E8)) 
        : Colors.grey.shade400;

    final defaultTextStyle = TextStyle(
      color: effectiveFontColor,
      fontSize: fontSize ?? 14.0,
      fontWeight: fontWeight ?? FontWeight.w400,
      fontStyle: fontStyle ?? FontStyle.normal,
      decoration: showUnderline ? TextDecoration.underline : TextDecoration.none,
      decorationColor: effectiveUnderlineColor,
      decorationThickness: underlineThickness ?? 1.0,
      decorationStyle: underlineStyle ?? TextDecorationStyle.solid,
    );

    return GestureDetector(
      onTap: isEnabled ? onPressed : null,
      onLongPress: isEnabled ? onLongPress : null,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        alignment: alignment ?? Alignment.centerLeft,
        child: Text(
          label,
          style: textStyle != null 
              ? defaultTextStyle.merge(textStyle)
              : defaultTextStyle,
        ),
      ),
    );
  }
}

// Predefined styles for common use cases
extension FxUTButtonPresets on FxUTButton {
  /// Default style matching the design in the image
  static FxUTButton defaultStyle({
    required String label,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    Color? fontColor,
    double? fontSize,
    Color? underlineColor,
    double? underlineThickness,
    TextDecorationStyle? underlineStyle,
    EdgeInsets? padding,
    Alignment? alignment,
    bool showUnderline = true,
    bool disabled = false,
    VoidCallback? onLongPress,
  }) {
    return FxUTButton(
      label: label,
      onPressed: onPressed,
      textStyle: textStyle,
      fontWeight: fontWeight ?? FontWeight.w400,
      fontStyle: fontStyle ?? FontStyle.normal,
      fontColor: fontColor ?? const Color(0xFF1A73E8),
      fontSize: fontSize ?? 14.0,
      underlineColor: underlineColor ?? const Color(0xFF1A73E8),
      underlineThickness: underlineThickness ?? 1.0,
      underlineStyle: underlineStyle ?? TextDecorationStyle.solid,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      alignment: alignment ?? Alignment.centerLeft,
      showUnderline: showUnderline,
      disabled: disabled,
      onLongPress: onLongPress,
    );
  }

  /// Bold underlined button
  static FxUTButton bold({
    required String label,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    FontStyle? fontStyle,
    Color? fontColor,
    double? fontSize,
    Color? underlineColor,
    double? underlineThickness,
    TextDecorationStyle? underlineStyle,
    EdgeInsets? padding,
    Alignment? alignment,
    bool showUnderline = true,
    bool disabled = false,
    VoidCallback? onLongPress,
  }) {
    return FxUTButton(
      label: label,
      onPressed: onPressed,
      textStyle: textStyle,
      fontWeight: FontWeight.bold,
      fontStyle: fontStyle ?? FontStyle.normal,
      fontColor: fontColor ?? const Color(0xFF1A73E8),
      fontSize: fontSize ?? 14.0,
      underlineColor: underlineColor ?? const Color(0xFF1A73E8),
      underlineThickness: underlineThickness ?? 1.0,
      underlineStyle: underlineStyle ?? TextDecorationStyle.solid,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      alignment: alignment ?? Alignment.centerLeft,
      showUnderline: showUnderline,
      disabled: disabled,
      onLongPress: onLongPress,
    );
  }

  /// Italic underlined button
  static FxUTButton italic({
    required String label,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    FontWeight? fontWeight,
    Color? fontColor,
    double? fontSize,
    Color? underlineColor,
    double? underlineThickness,
    TextDecorationStyle? underlineStyle,
    EdgeInsets? padding,
    Alignment? alignment,
    bool showUnderline = true,
    bool disabled = false,
    VoidCallback? onLongPress,
  }) {
    return FxUTButton(
      label: label,
      onPressed: onPressed,
      textStyle: textStyle,
      fontWeight: fontWeight ?? FontWeight.w400,
      fontStyle: FontStyle.italic,
      fontColor: fontColor ?? const Color(0xFF1A73E8),
      fontSize: fontSize ?? 14.0,
      underlineColor: underlineColor ?? const Color(0xFF1A73E8),
      underlineThickness: underlineThickness ?? 1.0,
      underlineStyle: underlineStyle ?? TextDecorationStyle.solid,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      alignment: alignment ?? Alignment.centerLeft,
      showUnderline: showUnderline,
      disabled: disabled,
      onLongPress: onLongPress,
    );
  }

  /// Large underlined button
  static FxUTButton large({
    required String label,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    Color? fontColor,
    Color? underlineColor,
    double? underlineThickness,
    TextDecorationStyle? underlineStyle,
    EdgeInsets? padding,
    Alignment? alignment,
    bool showUnderline = true,
    bool disabled = false,
    VoidCallback? onLongPress,
  }) {
    return FxUTButton(
      label: label,
      onPressed: onPressed,
      textStyle: textStyle,
      fontWeight: fontWeight ?? FontWeight.w500,
      fontStyle: fontStyle ?? FontStyle.normal,
      fontColor: fontColor ?? const Color(0xFF1A73E8),
      fontSize: 16.0,
      underlineColor: underlineColor ?? const Color(0xFF1A73E8),
      underlineThickness: underlineThickness ?? 1.5,
      underlineStyle: underlineStyle ?? TextDecorationStyle.solid,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      alignment: alignment ?? Alignment.centerLeft,
      showUnderline: showUnderline,
      disabled: disabled,
      onLongPress: onLongPress,
    );
  }

  /// Small underlined button
  static FxUTButton small({
    required String label,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    Color? fontColor,
    Color? underlineColor,
    double? underlineThickness,
    TextDecorationStyle? underlineStyle,
    EdgeInsets? padding,
    Alignment? alignment,
    bool showUnderline = true,
    bool disabled = false,
    VoidCallback? onLongPress,
  }) {
    return FxUTButton(
      label: label,
      onPressed: onPressed,
      textStyle: textStyle,
      fontWeight: fontWeight ?? FontWeight.w400,
      fontStyle: fontStyle ?? FontStyle.normal,
      fontColor: fontColor ?? const Color(0xFF1A73E8),
      fontSize: 12.0,
      underlineColor: underlineColor ?? const Color(0xFF1A73E8),
      underlineThickness: underlineThickness ?? 0.8,
      underlineStyle: underlineStyle ?? TextDecorationStyle.solid,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
      alignment: alignment ?? Alignment.centerLeft,
      showUnderline: showUnderline,
      disabled: disabled,
      onLongPress: onLongPress,
    );
  }

  /// Dashed underline button
  static FxUTButton dashed({
    required String label,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    Color? fontColor,
    double? fontSize,
    Color? underlineColor,
    double? underlineThickness,
    EdgeInsets? padding,
    Alignment? alignment,
    bool disabled = false,
    VoidCallback? onLongPress,
  }) {
    return FxUTButton(
      label: label,
      onPressed: onPressed,
      textStyle: textStyle,
      fontWeight: fontWeight ?? FontWeight.w400,
      fontStyle: fontStyle ?? FontStyle.normal,
      fontColor: fontColor ?? const Color(0xFF1A73E8),
      fontSize: fontSize ?? 14.0,
      underlineColor: underlineColor ?? const Color(0xFF1A73E8),
      underlineThickness: underlineThickness ?? 1.0,
      underlineStyle: TextDecorationStyle.dashed,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      alignment: alignment ?? Alignment.centerLeft,
      showUnderline: true,
      disabled: disabled,
      onLongPress: onLongPress,
    );
  }

  /// Dotted underline button
  static FxUTButton dotted({
    required String label,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    Color? fontColor,
    double? fontSize,
    Color? underlineColor,
    double? underlineThickness,
    EdgeInsets? padding,
    Alignment? alignment,
    bool disabled = false,
    VoidCallback? onLongPress,
  }) {
    return FxUTButton(
      label: label,
      onPressed: onPressed,
      textStyle: textStyle,
      fontWeight: fontWeight ?? FontWeight.w400,
      fontStyle: fontStyle ?? FontStyle.normal,
      fontColor: fontColor ?? const Color(0xFF1A73E8),
      fontSize: fontSize ?? 14.0,
      underlineColor: underlineColor ?? const Color(0xFF1A73E8),
      underlineThickness: underlineThickness ?? 1.0,
      underlineStyle: TextDecorationStyle.dotted,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      alignment: alignment ?? Alignment.centerLeft,
      showUnderline: true,
      disabled: disabled,
      onLongPress: onLongPress,
    );
  }

  /// Double underline button
  static FxUTButton doubleUnderline({
    required String label,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    Color? fontColor,
    double? fontSize,
    Color? underlineColor,
    double? underlineThickness,
    EdgeInsets? padding,
    Alignment? alignment,
    bool disabled = false,
    VoidCallback? onLongPress,
  }) {
    return FxUTButton(
      label: label,
      onPressed: onPressed,
      textStyle: textStyle,
      fontWeight: fontWeight ?? FontWeight.w400,
      fontStyle: fontStyle ?? FontStyle.normal,
      fontColor: fontColor ?? const Color(0xFF1A73E8),
      fontSize: fontSize ?? 14.0,
      underlineColor: underlineColor ?? const Color(0xFF1A73E8),
      underlineThickness: underlineThickness ?? 1.0,
      underlineStyle: TextDecorationStyle.double,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      alignment: alignment ?? Alignment.centerLeft,
      showUnderline: true,
      disabled: disabled,
      onLongPress: onLongPress,
    );
  }
}
