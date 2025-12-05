import 'package:flutter/material.dart';

/// Clickable inline action text with optional prefix/suffix and a precise
/// underline that applies only to the main text (not to prefix/suffix).
///
/// Highly customizable action text component with the following features:
/// - Customizable text styling (fontSize, fontWeight, color, height)
/// - Flexible layout alignment (crossAxisAlignment, mainAxisAlignment)
/// - Customizable interaction effects (splashColor, highlightColor)
/// - Optional margin and border radius for the tap area
/// - Prefix/Suffix can be text or any widget (icons, badges, etc.)
/// - Only the main [text] gets an underline we draw manually so we can control
///   its gap and thickness.
/// - Entire row is tappable via [onPressed].
///
/// Usage examples:
/// ```dart
/// // Basic usage (backward compatible)
/// AddActionText(
///   text: 'Click here',
///   onPressed: () => print('tapped'),
/// )
///
/// // Custom text styling
/// AddActionText(
///   text: 'Styled Action',
///   fontSize: 18,
///   fontWeight: FontWeight.w600,
///   textColor: Colors.blue,
///   textHeight: 1.5,
///   onPressed: () => print('styled tapped'),
/// )
///
/// // Custom layout and interaction
/// AddActionText(
///   text: 'Interactive Action',
///   crossAxisAlignment: CrossAxisAlignment.center,
///   mainAxisAlignment: MainAxisAlignment.center,
///   splashColor: Colors.blue.withOpacity(0.1),
///   highlightColor: Colors.blue.withOpacity(0.05),
///   borderRadius: BorderRadius.circular(8),
///   margin: EdgeInsets.symmetric(horizontal: 16),
///   onPressed: () => print('interactive tapped'),
/// )
///
/// // With prefix and suffix
/// AddActionText(
///   text: 'Go to',
///   prefixText: '▶',
///   suffix: Icon(Icons.arrow_forward, size: 16),
///   underlineColor: Colors.green,
///   underlineThickness: 2.0,
///   onPressed: () => print('navigation tapped'),
/// )
///
/// // No underline, custom spacing
/// AddActionText(
///   text: 'Simple Link',
///   underlineEnabled: false,
///   spaceBetweenPrefixAndText: 8.0,
///   spaceBetweenTextAndSuffix: 8.0,
///   padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
///   onPressed: () => print('simple tapped'),
/// )
/// ```
class AddActionText extends StatelessWidget {
  final String? text;

  /// Invoked when user taps anywhere on this row.
  final VoidCallback onPressed;
  final TextStyle? style;

  // Text styling customization
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final double? textHeight;

  // Layout customization
  final CrossAxisAlignment? crossAxisAlignment;
  final MainAxisAlignment? mainAxisAlignment;

  // Interaction customization
  final Color? splashColor;
  final Color? highlightColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? margin;

  /// Optional widget to render before the text.
  final Widget? prefix;

  /// Optional plain text prefix (used when [prefix] is null).
  final String? prefixText;
  final TextStyle? prefixTextStyle;
  final double spaceBetweenPrefixAndText;

  // Suffix customization (text or widget)
  /// Optional widget to render after the text.
  final Widget? suffix;

  /// Optional plain text suffix (used when [suffix] is null).
  final String? suffixText;
  final TextStyle? suffixTextStyle;
  final double spaceBetweenTextAndSuffix;

  // Underline customization for the text part
  /// If true, draw a custom underline under the main [text] only.
  final bool underlineEnabled;

  /// Vertical gap between the text baseline and the underline.
  final double underlineGap;

  /// Thickness of the underline.
  final double underlineThickness;

  /// Optional color override for the underline.
  final Color? underlineColor;

  /// Optional padding around the whole tap target.
  final EdgeInsetsGeometry? padding;

  const AddActionText({
    super.key,
    this.text,
    required this.onPressed,
    this.style,
    // Text styling customization
    this.fontSize,
    this.fontWeight,
    this.textColor,
    this.textHeight,
    // Layout customization
    this.crossAxisAlignment,
    this.mainAxisAlignment,
    // Interaction customization
    this.splashColor,
    this.highlightColor,
    this.borderRadius,
    this.margin,
    this.prefix,
    this.prefixText,
    this.prefixTextStyle,
    this.spaceBetweenPrefixAndText = 4.0,
    this.suffix,
    this.suffixText,
    this.suffixTextStyle,
    this.spaceBetweenTextAndSuffix = 4.0,
    this.underlineEnabled = true,
    this.underlineGap = 2.0,
    this.underlineThickness = 1.0,
    this.underlineColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final String textPart = text ?? '';

    final theme = Theme.of(context);
    final Color defaultTextColor =
        textColor ?? theme.textTheme.bodyMedium?.color ?? theme.colorScheme.onSurface;

    final effectiveStyle = style ??
        (theme.textTheme.bodyMedium ?? const TextStyle()).copyWith(
          fontSize: fontSize ?? 16,
          fontWeight: fontWeight ?? FontWeight.bold,
          color: defaultTextColor,
          height: textHeight,
        );

    // We draw a custom underline only under the text part with a configurable gap
    final Color effectiveUnderlineColor =
        underlineColor ?? (effectiveStyle.color ?? defaultTextColor);
    final textWithoutUnderline = effectiveStyle.copyWith(
      decoration: TextDecoration.none,
    );

    // Build the visual row: [prefix?] [underlined text?] [suffix?]
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.end,
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
      children: [
        if (prefix != null ||
            (prefixText != null && prefixText!.isNotEmpty)) ...[
          prefix ??
              Text(
                prefixText!,
                style: (prefixTextStyle ?? textWithoutUnderline),
              ),
          SizedBox(width: spaceBetweenPrefixAndText),
        ],
        // Main action text with adjustable underline drawn manually so
        // prefix/suffix do not get underlined.
        if (textPart.isNotEmpty)
          Stack(
            clipBehavior: Clip.none,
            children: [
              Text(textPart, style: textWithoutUnderline),
              if (underlineEnabled)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: -underlineGap,
                  child: Container(
                    height: underlineThickness,
                    color: effectiveUnderlineColor,
                  ),
                ),
            ],
          ),
        if ((suffix != null ||
                (suffixText != null && suffixText!.isNotEmpty)) &&
            textPart.isNotEmpty)
          SizedBox(width: spaceBetweenTextAndSuffix),
        if (suffix != null || (suffixText != null && suffixText!.isNotEmpty))
          suffix ??
              Text(
                suffixText!,
                style: (suffixTextStyle ?? textWithoutUnderline),
              ),
      ],
    );

    // Apply margin if provided
    final contentWithMargin = margin == null
        ? content
        : Padding(padding: margin!, child: content);

    // Apply padding if provided
    final contentWithPadding = padding == null
        ? contentWithMargin
        : Padding(padding: padding!, child: contentWithMargin);

    // Entire area is tappable with customizable interaction effects
    return InkWell(
      onTap: onPressed,
      splashColor: splashColor ?? Colors.transparent,
      highlightColor: highlightColor ?? Colors.transparent,
      borderRadius: borderRadius,
      child: contentWithPadding,
    );
  }
}
