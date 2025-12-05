import 'package:flutter/material.dart';

/// Button theme describing colors, elevation, shapes and text styling used by
/// [CustomButton]. Use [copyWith] to derive variants.
class CustomButtonTheme {
  /// Background solid color when no [bgGradient] is provided.
  final Color? backgroundColor;

  /// Material elevation for the button.
  final double elevation;

  /// Background gradient. If provided, overrides [backgroundColor].
  final Gradient? bgGradient;

  /// Optional gradient stroke for button border.
  final Gradient? borderGradient; // Added for gradient border

  /// Fixed height for the button.
  final double? height;

  /// Corner radius for the button.
  final double borderRadius;

  /// Padding for the button content.
  final EdgeInsetsGeometry padding;

  /// Width of the gradient border stroke when [borderGradient] is set.
  final double borderWidth; // Added for border width

  /// Static border side used when [borderGradient] is null.
  final BorderSide? borderSide;

  /// Text style for the label.
  final TextStyle textStyle;

  /// Alignment of text and optional icons inside the button.
  final MainAxisAlignment textAlign;

  const CustomButtonTheme({
    this.backgroundColor,
    required this.elevation,
    required this.borderRadius,
    this.height,
    this.bgGradient,
    this.borderGradient, // Added parameter
    this.borderWidth = 1.0, // Added parameter with default
    required this.padding,
    this.borderSide,
    required this.textStyle,
    required this.textAlign,
  });

  /// Returns a copy of this theme, replacing given fields.
  CustomButtonTheme copyWith({
    Color? backgroundColor,
    double? elevation,
    double? borderRadius,
    EdgeInsetsGeometry? padding,
    Gradient? bgGradient,
    Gradient? borderGradient, // Added parameter
    double? borderWidth, // Added parameter
    BorderSide? borderSide,
    TextStyle? textStyle,
    double? height,
    MainAxisAlignment? textAlign,
  }) {
    return CustomButtonTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      bgGradient: bgGradient,
      borderGradient: borderGradient ?? this.borderGradient,
      // Added
      borderWidth: borderWidth ?? this.borderWidth,
      // Added
      elevation: elevation ?? this.elevation,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      borderSide: borderSide ?? this.borderSide,
      textStyle: textStyle ?? this.textStyle,
      textAlign: textAlign ?? this.textAlign,
      height: height ?? this.height,
    );
  }
}

/// A customizable elevated button with optional gradient background and border,
/// tap animation, loading state, and prefix/suffix icons.
class CustomButton extends StatefulWidget {
  /// Text label shown inside the button.
  final String label;

  /// Callback invoked when the button is pressed (and not disabled/loading).
  final VoidCallback? onPressed;

  /// Called when the button is disabled but pressed (if provided).
  final VoidCallback? disabledPressedCallback;

  /// Optional leading widget before the label.
  final Widget? prefixIcon;

  /// Optional trailing widget after the label.
  final Widget? suffixIcon;

  /// Fixed width when [isFullWidth] is false.
  final double? width;

  /// Disables user interaction and dims the button when true.
  final bool isDisabled;

  /// Expands to full available width when true.
  final bool isFullWidth;

  /// Visual configuration for the button.
  final CustomButtonTheme? theme;

  /// Alternate callback to handle disabled presses.
  final VoidCallback? onDisabledPressed;

  /// Shows a loader instead of content when true.
  final bool isLoading;

  /// Fixed height for the button, overriding theme height.
  final double? height;

  /// If true with [isLoading], shows a circular loader with fixed size.
  final bool showCircularLoader;

  /// This is to provide padding to the button
  final EdgeInsetsGeometry? padding;

  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.prefixIcon,
    this.suffixIcon,
    this.height,
    this.isDisabled = false,
    this.width,
    this.isFullWidth = true,
    this.onDisabledPressed,
    this.theme,
    this.isLoading = false,
    this.showCircularLoader = false,
    this.disabledPressedCallback,
    this.padding,
  });

  /// Small, primary-styled button factory.
  factory CustomButton.primarySmall({
    Key? key,
    required String label,
    required VoidCallback onPressed,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool isDisabled = false,
    bool isFullWidth = true,
    double? width,
    double? height,
    CustomButtonTheme? theme,
    bool isLoading = false,
    VoidCallback? onDisabledPressed,
    VoidCallback? disabledPressedCallback,
    bool? showCircularLoader,
    final EdgeInsetsGeometry? padding,
  }) {
    return CustomButton(
      key: key,
      label: label,
      onPressed: onPressed,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      isDisabled: isDisabled,
      isFullWidth: isFullWidth,
      width: width,
      height: height,
      isLoading: isLoading,
      onDisabledPressed: onDisabledPressed,
      disabledPressedCallback: disabledPressedCallback,
      showCircularLoader: showCircularLoader ?? false,
      padding: padding,
      // theme: theme ?? AppButtonThemes.primaryButtonThemeSmall,
    );
  }

  /// Small, outlined-styled button factory.
  factory CustomButton.outlineSmall({
    Key? key,
    required String label,
    required VoidCallback onPressed,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool isDisabled = false,
    bool isFullWidth = true,
    CustomButtonTheme? theme,
    double? width,
    double? height,
    bool isLoading = false,
    VoidCallback? onDisabledPressed,
    VoidCallback? disabledPressedCallback,
    bool? showCircularLoader,
    final EdgeInsetsGeometry? padding,
  }) {
    return CustomButton(
      key: key,
      label: label,
      onPressed: onPressed,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      isDisabled: isDisabled,
      isFullWidth: isFullWidth,
      width: width,
      height: height,
      isLoading: isLoading,
      disabledPressedCallback: disabledPressedCallback,
      onDisabledPressed: onDisabledPressed,
      // theme: theme ?? AppButtonThemes.outlinedButtonThemeSmall,
      showCircularLoader: showCircularLoader ?? false,
      padding: padding,
    );
  }

  /// Outlined button factory.
  factory CustomButton.outlined({
    Key? key,
    required String label,
    required VoidCallback onPressed,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool isDisabled = false,
    bool isFullWidth = true,
    double? width,
    double? height,
    bool isLoading = false,
    VoidCallback? onDisabledPressed,
    VoidCallback? disabledPressedCallback,
    bool? showCircularLoader,
    final EdgeInsetsGeometry? padding,
  }) {
    return CustomButton(
      key: key,
      label: label,
      onPressed: onPressed,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      isDisabled: isDisabled,
      isFullWidth: isFullWidth,
      width: width,
      height: height,
      isLoading: isLoading,
      onDisabledPressed: onDisabledPressed,
      disabledPressedCallback: disabledPressedCallback,
      showCircularLoader: showCircularLoader ?? false,
      // theme: AppButtonThemes.outlinedButtonTheme,
      padding: padding,
    );
  }

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

/// Paints a rounded rectangle gradient stroke around the button when
/// [CustomButtonTheme.borderGradient] is used.
class _GradientPainter extends CustomPainter {
  final Gradient gradient;
  final double borderRadius;
  final double borderWidth;

  _GradientPainter({
    required this.gradient,
    required this.borderRadius,
    required this.borderWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rRect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke;

    canvas.drawRRect(rRect, paint);
  }

  @override
  bool shouldRepaint(_GradientPainter oldDelegate) => true;
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handlePressed() {
    if (widget.isDisabled) {
      widget.disabledPressedCallback?.call();
    }

    if (!widget.isDisabled && !widget.isLoading) {
      _controller.forward().then((_) {
        _controller.reverse();
      });

      widget.onPressed?.call();
    } else if (widget.isDisabled) {
      widget.onDisabledPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final CustomButtonTheme effectiveTheme = widget.theme ?? primaryButtonTheme;

    Widget buttonContent = AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(scale: _scaleAnimation.value, child: child);
      },
      child: Opacity(
        opacity: widget.isDisabled ? 0.5 : 1.0,
        child: Container(
          height: widget.height ?? effectiveTheme.height,
          padding: widget.padding ?? effectiveTheme.padding,
          width: widget.isFullWidth == true ? double.infinity : widget.width,
          decoration: BoxDecoration(
            gradient: effectiveTheme.bgGradient,
            color: effectiveTheme.backgroundColor,
            borderRadius: BorderRadius.circular(effectiveTheme.borderRadius),
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              splashFactory: NoSplash.splashFactory,
              foregroundColor: effectiveTheme.textStyle.color,
              backgroundColor: effectiveTheme.bgGradient != null
                  ? Colors.transparent
                  : effectiveTheme.backgroundColor,
              elevation: effectiveTheme.elevation,
              padding: effectiveTheme.padding,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  effectiveTheme.borderRadius,
                ),
                side: effectiveTheme.borderGradient == null
                    ? (effectiveTheme.borderSide ?? BorderSide.none)
                    : BorderSide.none,
              ),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: widget.isLoading ? () {} : _handlePressed,
            child: widget.isLoading
                ? SizedBox(
                    width: 100,
                    height: 25,
                    child: widget.showCircularLoader
                        ? Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                // color: ThemeHandler.currentTheme.primaryWhite,
                                strokeWidth: 2,
                              ),
                            ),
                          )
                        : /* const ButtonLoader(), */ CircularProgressIndicator(),
                  )
                : Row(
                    mainAxisAlignment: effectiveTheme.textAlign,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.prefixIcon != null) ...[widget.prefixIcon!],
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          widget.label,
                          style: effectiveTheme.textStyle,
                        ),
                      ),
                      if (widget.suffixIcon != null) ...[widget.suffixIcon!],
                    ],
                  ),
          ),
        ),
      ),
    );

    // If there's a gradient border, wrap the button with CustomPaint
    if (effectiveTheme.borderGradient != null) {
      return CustomPaint(
        painter: _GradientPainter(
          gradient: effectiveTheme.borderGradient!,
          borderRadius: effectiveTheme.borderRadius,
          borderWidth: effectiveTheme.borderWidth,
        ),
        child: buttonContent,
      );
    }

    return buttonContent;
  }
}

/// Default theme used when no [CustomButton.theme] is supplied.
/// Change the colors when design is completed.
final CustomButtonTheme primaryButtonTheme = CustomButtonTheme(
  bgGradient: LinearGradient(
    colors: [Colors.black12, Colors.blueGrey],
  ) /* ThemeHandler.currentTheme.primaryButtonGradient */,
  elevation: 0.0,
  borderRadius: 16.0,
  backgroundColor: Colors.blue /* ThemeHandler.currentTheme.newBlue */,
  height: 56,
  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
  borderSide: BorderSide.none, // No border if not specified
  textStyle: TextStyle(
    color: Colors.grey, // ThemeHandler.currentTheme.primaryWhite,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  ),
  /* TextStyles.bodytextStyleSemiBoldsm.copyWith(
    color: ThemeHandler.currentTheme.gray1,
  ) */
  textAlign: MainAxisAlignment.center,
);
