import 'package:flutter/material.dart';

/// Reusable button that follows the app theme by default.
///
/// Rationale:
/// - Uses Theme colors (primary/onPrimary) when no explicit colors provided

/// - Keeps disabled state predictable (reduced opacity, no elevation)
class FxButton extends StatelessWidget {
  /// Button text. If null and no icon is provided, an empty string is used.
  final String? text;

  /// Callback when the button is pressed.
  final VoidCallback? onPressed;

  /// Whether the button is disabled. When true, the button will be visually
  /// disabled and won't respond to touch events.
  final bool isDisabled;

  /// Whether the button is in a processing state. When true, shows a loading indicator
  /// and disables the button.
  final bool isProcessing;

  /// Optional loading widget. If not provided, a default CircularProgressIndicator will be used.
  final Widget? loadingIndicator;

  /// Fixed width of the button. If null, the width will be determined by the
  /// content and padding.
  final double? width;

  /// Height of the button.
  final double? height;

  /// Border radius of the button.
  final double borderRadius;

  /// Padding around the button's content.
  final EdgeInsetsGeometry padding;

  /// Optional icon widget to display before the text.
  final Widget? icon;

  /// Size of the icon.
  final double iconSize;

  /// Space between the icon and text.
  final double gap;

  /// Optional gradient for the button background. If both [gradient] and
  /// [backgroundColor] are provided, [gradient] takes precedence.
  final LinearGradient? gradient;

  /// Background color of the button. If [gradient] is provided, this will be
  /// used as a fallback when the button is disabled.
  final Color? backgroundColor;

  /// Text color of the button.
  final Color? textColor;

  /// Whether the button should expand to fill the available width.
  final bool isFullWidth;

  /// Custom text style for the button text.
  final TextStyle? textStyle;

  /// Elevation of the button.
  final double elevation;

  /// Whether the button should be circular. If true, the button will ignore
  /// the [borderRadius] and [isFullWidth] properties.
  final bool isCircle;

  /// Default blue gradient used when no gradient or background color is provided
  static final LinearGradient defaultGradient = LinearGradient(
    colors: [Color(0xFF1976D2), Color(0xFF2196F3)], // Darker blue to blue
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // Disabled background color (50% opacity of primary color)
  static Color getDisabledBackgroundColor(Color color) =>
      color.withOpacity(0.5);

  // Disabled text color (70% opacity of white)
  static Color getDisabledTextColor() => Colors.white.withOpacity(0.7);

  /// Creates a new FxButton.
  ///
  /// The [isDisabled] parameter defaults to false, making the button enabled
  /// by default.
  ///
  /// When [isProcessing] is true, the button will show a loading indicator
  /// and be disabled until processing is complete.
  FxButton({
    super.key,
    this.text,
    this.onPressed,
    this.isDisabled = false,
    this.isProcessing = false,
    this.loadingIndicator,
    this.width,
    this.height = 40,
    this.borderRadius = 4.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    this.icon,
    this.iconSize = 24,
    this.gap = 8,
    this.gradient,
    // If null, background comes from theme.primaryColor. Prefer letting
    // the theme drive colors unless a custom color/gradient is required.
    this.backgroundColor,
    // If null, text color comes from theme (onPrimary) for good contrast.
    this.textColor,
    this.isFullWidth = false,
    this.textStyle,
    this.elevation = 2.0,
    this.isCircle = false,
  }) : assert(
         text != null || icon != null,
         'Either text or icon must be provided',
       );

  @override
  Widget build(BuildContext context) {
    final isButtonDisabled = isDisabled || isProcessing || onPressed == null;
    final theme = Theme.of(context);
    // Choose text color from theme unless explicitly overridden.
    final effectiveTextColor = isButtonDisabled
        ? getDisabledTextColor()
        : (textColor ?? theme.colorScheme.onPrimary);

    // Determine the button's background
    // Prefer solid color from theme unless a custom gradient is provided.
    final effectiveGradient = isButtonDisabled ? null : gradient;

    final effectiveBackgroundColor = isButtonDisabled
        ? (backgroundColor ?? theme.primaryColor).withOpacity(0.6)
        : (gradient == null ? (backgroundColor ?? theme.primaryColor) : null);

    // Determine the button's elevation
    final effectiveElevation = isButtonDisabled ? 0.0 : elevation;

    // Build the button content
    final content = Padding(
      padding: padding,
      child: _buildContent(context, effectiveTextColor),
    );

    // Create the button's background decoration
    final decoration = BoxDecoration(
      gradient: effectiveGradient,
      color: effectiveBackgroundColor,
      borderRadius: isCircle ? null : BorderRadius.circular(borderRadius),
      shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
      boxShadow: effectiveElevation > 0
          ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: effectiveElevation,
                offset: Offset(0, effectiveElevation / 2),
              ),
            ]
          : null,
    );

    // Calculate button dimensions
    final buttonHeight = height;
    final buttonWidth = isFullWidth ? double.infinity : width;

    return SizedBox(
      width: buttonWidth,
      height: buttonHeight,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isButtonDisabled ? null : onPressed,
          borderRadius: isCircle ? null : BorderRadius.circular(borderRadius),
          child: Ink(
            decoration: decoration,
            child: Center(child: content),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Color textColor) {
    // If processing, show loading indicator
    if (isProcessing) {
      return loadingIndicator ??
          SizedBox(
            width: iconSize,
            height: iconSize,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(textColor),
              strokeWidth: 2.0,
            ),
          );
    }

    // Base text style from theme
    final theme = Theme.of(context);
    final defaultTextStyle = (theme.textTheme.labelLarge ?? const TextStyle())
        .copyWith(color: textColor, fontWeight: FontWeight.w500);

    final textWidget = Text(
      text ?? '',
      style: (textStyle ?? defaultTextStyle).copyWith(color: textColor),
      textAlign: TextAlign.center,
      overflow: TextOverflow.ellipsis,
    );

    if (isCircle && icon != null) {
      return IconTheme(
        data: IconThemeData(color: textColor, size: iconSize),
        child: icon!,
      );
    }

    if (text != null && icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconTheme(
            data: IconThemeData(color: textColor, size: iconSize),
            child: icon!,
          ),
          SizedBox(width: gap),
          Flexible(child: textWidget),
        ],
      );
    } else if (icon != null) {
      return IconTheme(
        data: IconThemeData(color: textColor, size: iconSize),
        child: icon!,
      );
    }

    return textWidget;
  }
}
