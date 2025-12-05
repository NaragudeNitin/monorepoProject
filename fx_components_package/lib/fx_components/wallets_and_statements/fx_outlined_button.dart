import 'package:flutter/material.dart';

class FxOutlinedButtonTheme {
  final Color? backgroundColor;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final double? height;
  final double? width;
  final EdgeInsetsGeometry padding;
  final TextStyle textStyle;
  final MainAxisAlignment textAlign;
  final double elevation;
  final Color? splashColor;
  final Color? highlightColor;
  final Duration animationDuration;
  final Curve animationCurve;
  final Color? textColor;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final double? fontSize;
  final double? letterSpacing;
  final double? wordSpacing;
  final TextDecoration? textDecoration;
  final Color? decorationColor;
  final TextDecorationStyle? decorationStyle;
  final double? decorationThickness;

  const FxOutlinedButtonTheme({
    this.backgroundColor,
    required this.borderColor,
    this.borderWidth = 1.0,
    required this.borderRadius,
    this.height,
    this.width,
    required this.padding,
    required this.textStyle,
    required this.textAlign,
    this.elevation = 0.0,
    this.splashColor,
    this.highlightColor,
    this.animationDuration = const Duration(milliseconds: 150),
    this.animationCurve = Curves.easeInOut,
    this.textColor,
    this.fontWeight,
    this.fontStyle,
    this.fontSize,
    this.letterSpacing,
    this.wordSpacing,
    this.textDecoration,
    this.decorationColor,
    this.decorationStyle,
    this.decorationThickness,
  });

  FxOutlinedButtonTheme copyWith({
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    double? borderRadius,
    double? height,
    double? width,
    EdgeInsetsGeometry? padding,
    TextStyle? textStyle,
    MainAxisAlignment? textAlign,
    double? elevation,
    Color? splashColor,
    Color? highlightColor,
    Duration? animationDuration,
    Curve? animationCurve,
    Color? textColor,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    double? fontSize,
    double? letterSpacing,
    double? wordSpacing,
    TextDecoration? textDecoration,
    Color? decorationColor,
    TextDecorationStyle? decorationStyle,
    double? decorationThickness,
  }) {
    return FxOutlinedButtonTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      height: height ?? this.height,
      width: width ?? this.width,
      padding: padding ?? this.padding,
      textStyle: textStyle ?? this.textStyle,
      textAlign: textAlign ?? this.textAlign,
      elevation: elevation ?? this.elevation,
      splashColor: splashColor ?? this.splashColor,
      highlightColor: highlightColor ?? this.highlightColor,
      animationDuration: animationDuration ?? this.animationDuration,
      animationCurve: animationCurve ?? this.animationCurve,
      textColor: textColor ?? this.textColor,
      fontWeight: fontWeight ?? this.fontWeight,
      fontStyle: fontStyle ?? this.fontStyle,
      fontSize: fontSize ?? this.fontSize,
      letterSpacing: letterSpacing ?? this.letterSpacing,
      wordSpacing: wordSpacing ?? this.wordSpacing,
      textDecoration: textDecoration ?? this.textDecoration,
      decorationColor: decorationColor ?? this.decorationColor,
      decorationStyle: decorationStyle ?? this.decorationStyle,
      decorationThickness: decorationThickness ?? this.decorationThickness,
    );
  }
}

class FxOutlinedButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isDisabled;
  final bool isLoading;
  final FxOutlinedButtonTheme? theme;
  final double? height;
  final double? width;
  final bool isFullWidth;
  final VoidCallback? onDisabledPressed;
  final bool showCircularLoader;

  const FxOutlinedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.prefixIcon,
    this.suffixIcon,
    this.isDisabled = false,
    this.isLoading = false,
    this.theme,
    this.height,
    this.width,
    this.isFullWidth = false,
    this.onDisabledPressed,
    this.showCircularLoader = true,
  });

  /// Factory constructor for a primary blue outlined button (matching the image)
  factory FxOutlinedButton.primary({
    Key? key,
    required String text,
    required VoidCallback onPressed,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool isDisabled = false,
    bool isLoading = false,
    double? height,
    double? width,
    bool isFullWidth = false,
    VoidCallback? onDisabledPressed,
    bool showCircularLoader = true,
    FxOutlinedButtonTheme? theme,
  }) {
    return FxOutlinedButton(
      key: key,
      text: text,
      onPressed: onPressed,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      isDisabled: isDisabled,
      isLoading: isLoading,
      height: height,
      width: width,
      isFullWidth: isFullWidth,
      onDisabledPressed: onDisabledPressed,
      showCircularLoader: showCircularLoader,
      theme: theme ?? _defaultPrimaryTheme,
    );
  }

  /// Factory constructor for a custom colored outlined button
  factory FxOutlinedButton.custom({
    Key? key,
    required String text,
    required VoidCallback onPressed,
    required Color borderColor,
    required Color textColor,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool isDisabled = false,
    bool isLoading = false,
    double? height,
    double? width,
    bool isFullWidth = false,
    VoidCallback? onDisabledPressed,
    bool showCircularLoader = true,
    double borderRadius = 8.0,
    double borderWidth = 1.0,
    Color? backgroundColor,
    EdgeInsetsGeometry? padding,
    TextStyle? textStyle,
  }) {
    return FxOutlinedButton(
      key: key,
      text: text,
      onPressed: onPressed,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      isDisabled: isDisabled,
      isLoading: isLoading,
      height: height,
      width: width,
      isFullWidth: isFullWidth,
      onDisabledPressed: onDisabledPressed,
      showCircularLoader: showCircularLoader,
      theme: FxOutlinedButtonTheme(
        backgroundColor: backgroundColor,
        borderColor: borderColor,
        borderWidth: borderWidth,
        borderRadius: borderRadius,
        height: height,
        width: width,
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        textStyle: textStyle ?? TextStyle(
          color: textColor,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        textAlign: MainAxisAlignment.center,
      ),
    );
  }

  /// Factory constructor for a fully customizable outlined button
  factory FxOutlinedButton.fullyCustomizable({
    Key? key,
    required String text,
    required VoidCallback onPressed,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool isDisabled = false,
    bool isLoading = false,
    double? height,
    double? width,
    bool isFullWidth = false,
    VoidCallback? onDisabledPressed,
    bool showCircularLoader = true,
    // Border customization
    Color borderColor = Colors.blue,
    double borderWidth = 1.0,
    double borderRadius = 8.0,
    // Background customization
    Color? backgroundColor,
    // Text customization
    Color? textColor,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    double? fontSize,
    double? letterSpacing,
    double? wordSpacing,
    TextDecoration? textDecoration,
    Color? decorationColor,
    TextDecorationStyle? decorationStyle,
    double? decorationThickness,
    // Layout customization
    EdgeInsetsGeometry? padding,
    MainAxisAlignment? textAlign,
    // Animation customization
    Duration? animationDuration,
    Curve? animationCurve,
    // Touch feedback customization
    Color? splashColor,
    Color? highlightColor,
    // Elevation
    double? elevation,
  }) {
    return FxOutlinedButton(
      key: key,
      text: text,
      onPressed: onPressed,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      isDisabled: isDisabled,
      isLoading: isLoading,
      height: height,
      width: width,
      isFullWidth: isFullWidth,
      onDisabledPressed: onDisabledPressed,
      showCircularLoader: showCircularLoader,
      theme: FxOutlinedButtonTheme(
        backgroundColor: backgroundColor,
        borderColor: borderColor,
        borderWidth: borderWidth,
        borderRadius: borderRadius,
        height: height,
        width: width,
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        textStyle: const TextStyle(
          color: Colors.blue,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        textAlign: textAlign ?? MainAxisAlignment.center,
        elevation: elevation ?? 0.0,
        splashColor: splashColor,
        highlightColor: highlightColor,
        animationDuration: animationDuration ?? const Duration(milliseconds: 150),
        animationCurve: animationCurve ?? Curves.easeInOut,
        textColor: textColor,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
        fontSize: fontSize,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        textDecoration: textDecoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        decorationThickness: decorationThickness,
      ),
    );
  }

  @override
  State<FxOutlinedButton> createState() => _FxOutlinedButtonState();
}

class _FxOutlinedButtonState extends State<FxOutlinedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.theme?.animationDuration ?? const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.theme?.animationCurve ?? Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handlePressed() {
    if (widget.isDisabled) {
      widget.onDisabledPressed?.call();
      return;
    }

    if (!widget.isDisabled && !widget.isLoading) {
      _controller.forward().then((_) {
        _controller.reverse();
      });
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final FxOutlinedButtonTheme effectiveTheme = widget.theme ?? _defaultTheme;

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        );
      },
      child: Opacity(
        opacity: widget.isDisabled ? 0.5 : 1.0,
        child: Container(
          height: widget.height ?? effectiveTheme.height,
          width: widget.isFullWidth ? double.infinity : (widget.width ?? effectiveTheme.width),
          decoration: BoxDecoration(
            color: effectiveTheme.backgroundColor,
            borderRadius: BorderRadius.circular(effectiveTheme.borderRadius),
            border: Border.all(
              color: effectiveTheme.borderColor,
              width: effectiveTheme.borderWidth,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            elevation: effectiveTheme.elevation,
            borderRadius: BorderRadius.circular(effectiveTheme.borderRadius),
            child: InkWell(
              onTap: widget.isLoading ? null : _handlePressed,
              borderRadius: BorderRadius.circular(effectiveTheme.borderRadius),
              splashColor: effectiveTheme.splashColor,
              highlightColor: effectiveTheme.highlightColor,
              child: Container(
                padding: effectiveTheme.padding,
                child: widget.isLoading
                    ? _buildLoadingWidget()
                    : _buildContentWidget(effectiveTheme),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return Center(
      child: widget.showCircularLoader
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  widget.theme?.textStyle.color ?? Colors.blue,
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildContentWidget(FxOutlinedButtonTheme theme) {
    // Create enhanced text style with all customizable options
    final enhancedTextStyle = theme.textStyle.copyWith(
      color: theme.textColor ?? theme.textStyle.color,
      fontWeight: theme.fontWeight ?? theme.textStyle.fontWeight,
      fontStyle: theme.fontStyle ?? theme.textStyle.fontStyle,
      fontSize: theme.fontSize ?? theme.textStyle.fontSize,
      letterSpacing: theme.letterSpacing ?? theme.textStyle.letterSpacing,
      wordSpacing: theme.wordSpacing ?? theme.textStyle.wordSpacing,
      decoration: theme.textDecoration ?? theme.textStyle.decoration,
      decorationColor: theme.decorationColor ?? theme.textStyle.decorationColor,
      decorationStyle: theme.decorationStyle ?? theme.textStyle.decorationStyle,
      decorationThickness: theme.decorationThickness ?? theme.textStyle.decorationThickness,
    );

    return Row(
      mainAxisAlignment: theme.textAlign,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.prefixIcon != null) ...[
          widget.prefixIcon!,
          const SizedBox(width: 8),
        ],
        Text(
          widget.text,
          style: enhancedTextStyle,
        ),
        if (widget.suffixIcon != null) ...[
          const SizedBox(width: 8),
          widget.suffixIcon!,
        ],
      ],
    );
  }
}

// Default theme matching the image (blue outline, white background, blue text)
const FxOutlinedButtonTheme _defaultTheme = FxOutlinedButtonTheme(
  backgroundColor: Colors.white,
  borderColor: Colors.blue,
  borderWidth: 1.0,
  borderRadius: 8.0,
  height: 36.0,
  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
  textStyle: TextStyle(
    color: Colors.blue,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  ),
  textAlign: MainAxisAlignment.center,
);

// Primary theme for the primary factory constructor
FxOutlinedButtonTheme get _defaultPrimaryTheme => FxOutlinedButtonTheme(
  backgroundColor: Colors.white,
  borderColor: Colors.blue,
  borderWidth: 1.0,
  borderRadius: 8.0,
  height: 36.0,
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
  textStyle: const TextStyle(
    color: Colors.blue,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  ),
  textAlign: MainAxisAlignment.center,
  splashColor: Colors.blue.withOpacity(0.1),
  highlightColor: Colors.blue.withOpacity(0.1),
);
