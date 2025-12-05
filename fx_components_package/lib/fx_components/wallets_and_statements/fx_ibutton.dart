import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Enhanced customizable button with extensive styling options
class FxIButton extends StatefulWidget {
  /// Button text/label
  final String text;
  
  /// Callback when button is pressed
  final VoidCallback? onPressed;
  
  /// Icon widget to display (typically on the left)
  final Widget? icon;
  
  /// Image asset path (PNG/JPG)
  final String? imageAsset;
  
  /// SVG asset path
  final String? svgAsset;
  
  /// Network image URL
  final String? imageUrl;
  
  /// Icon position - left or right of text
  final IconPosition iconPosition;
  
  /// Button background color
  final Color? backgroundColor;
  
  /// Button background gradient (overrides backgroundColor if provided)
  final Gradient? backgroundGradient;
  
  /// Text color
  final Color? textColor;
  
  /// Icon color (if not provided, uses textColor)
  final Color? iconColor;
  
  /// Button width
  final double? width;
  
  /// Button height
  final double? height;
  
  /// Border radius
  final double borderRadius;
  
  /// Border color
  final Color? borderColor;
  
  /// Border width
  final double borderWidth;
  
  /// Text font size
  final double fontSize;
  
  /// Text font weight
  final FontWeight fontWeight;
  
  /// Text font style (normal, italic)
  final FontStyle fontStyle;
  
  /// Text decoration (underline, etc.)
  final TextDecoration textDecoration;
  
  /// Letter spacing
  final double letterSpacing;
  
  /// Word spacing
  final double wordSpacing;
  
  /// Text height (line height multiplier)
  final double? textHeight;
  
  /// Horizontal padding
  final double horizontalPadding;
  
  /// Vertical padding
  final double verticalPadding;
  
  /// Icon size
  final double iconSize;
  
  /// Spacing between icon and text
  final double iconTextSpacing;
  
  /// Button elevation/shadow
  final double elevation;
  
  /// Shadow color
  final Color? shadowColor;
  
  /// Shadow blur radius
  final double shadowBlurRadius;
  
  /// Shadow offset
  final Offset shadowOffset;
  
  /// Whether button is disabled
  final bool isDisabled;
  
  /// Whether button is loading
  final bool isLoading;
  
  /// Loading widget (if null, shows default CircularProgressIndicator)
  final Widget? loadingWidget;
  
  /// Button state (normal, pressed, hover, disabled)
  final ButtonState state;
  
  /// Custom theme for the button
  final EnhancedButtonTheme? theme;
  
  /// Animation duration for press effects
  final Duration animationDuration;
  
  /// Whether to show press animation
  final bool enablePressAnimation;
  
  /// Press animation scale factor
  final double pressScale;
  
  /// Whether to show ripple effect
  final bool enableRipple;
  
  /// Ripple color
  final Color? rippleColor;
  
  /// Whether button should expand to full width
  final bool isFullWidth;
  
  /// Custom shape for the button
  final OutlinedBorder? customShape;
  
  /// Whether to show glow effect
  final bool showGlow;
  
  /// Glow color
  final Color? glowColor;
  
  /// Glow blur radius
  final double glowBlurRadius;

  const FxIButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.imageAsset,
    this.svgAsset,
    this.imageUrl,
    this.iconPosition = IconPosition.left,
    this.backgroundColor,
    this.backgroundGradient,
    this.textColor,
    this.iconColor,
    this.width,
    this.height,
    this.borderRadius = 12.0,
    this.borderColor,
    this.borderWidth = 0.0,
    this.fontSize = 16.0,
    this.fontWeight = FontWeight.w600,
    this.fontStyle = FontStyle.normal,
    this.textDecoration = TextDecoration.none,
    this.letterSpacing = 0.0,
    this.wordSpacing = 0.0,
    this.textHeight,
    this.horizontalPadding = 16.0,
    this.verticalPadding = 12.0,
    this.iconSize = 20.0,
    this.iconTextSpacing = 8.0,
    this.elevation = 0.0,
    this.shadowColor,
    this.shadowBlurRadius = 4.0,
    this.shadowOffset = const Offset(0, 2),
    this.isDisabled = false,
    this.isLoading = false,
    this.loadingWidget,
    this.state = ButtonState.normal,
    this.theme,
    this.animationDuration = const Duration(milliseconds: 150),
    this.enablePressAnimation = true,
    this.pressScale = 0.95,
    this.enableRipple = true,
    this.rippleColor,
    this.isFullWidth = false,
    this.customShape,
    this.showGlow = false,
    this.glowColor,
    this.glowBlurRadius = 8.0,
  });

  /// Factory constructor for a primary button (blue background)
  factory FxIButton.primary({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    Widget? icon,
    String? imageAsset,
    String? svgAsset,
    String? imageUrl,
    IconPosition iconPosition = IconPosition.left,
    Color? backgroundColor,
    Color? textColor,
    Color? iconColor,
    double? width,
    double? height,
    double borderRadius = 12.0,
    double fontSize = 16.0,
    FontWeight fontWeight = FontWeight.w600,
    double iconSize = 20.0,
    bool isDisabled = false,
    bool isLoading = false,
    bool isFullWidth = false,
  }) {
    return FxIButton(
      key: key,
      text: text,
      onPressed: onPressed,
      icon: icon,
      imageAsset: imageAsset,
      svgAsset: svgAsset,
      imageUrl: imageUrl,
      iconPosition: iconPosition,
      backgroundColor: backgroundColor ?? const Color(0xFF2196F3), // Blue color
      textColor: textColor ?? Colors.white,
      iconColor: iconColor ?? Colors.white,
      width: width,
      height: height,
      borderRadius: borderRadius,
      fontSize: fontSize,
      fontWeight: fontWeight,
      iconSize: iconSize,
      isDisabled: isDisabled,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
    );
  }

  /// Factory constructor for an outlined button
  factory FxIButton.outlined({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    Widget? icon,
    String? imageAsset,
    String? svgAsset,
    String? imageUrl,
    IconPosition iconPosition = IconPosition.left,
    Color? borderColor,
    Color? textColor,
    Color? iconColor,
    double? width,
    double? height,
    double borderRadius = 12.0,
    double borderWidth = 1.0,
    double fontSize = 16.0,
    FontWeight fontWeight = FontWeight.w600,
    double iconSize = 20.0,
    bool isDisabled = false,
    bool isLoading = false,
    bool isFullWidth = false,
  }) {
    return FxIButton(
      key: key,
      text: text,
      onPressed: onPressed,
      icon: icon,
      imageAsset: imageAsset,
      svgAsset: svgAsset,
      imageUrl: imageUrl,
      iconPosition: iconPosition,
      borderColor: borderColor ?? const Color(0xFF2196F3),
      textColor: textColor ?? const Color(0xFF2196F3),
      iconColor: iconColor ?? const Color(0xFF2196F3),
      borderWidth: borderWidth,
      width: width,
      height: height,
      borderRadius: borderRadius,
      fontSize: fontSize,
      fontWeight: fontWeight,
      iconSize: iconSize,
      isDisabled: isDisabled,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
    );
  }

  /// Factory constructor for a gradient button
  factory FxIButton.gradient({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    Widget? icon,
    String? imageAsset,
    String? svgAsset,
    String? imageUrl,
    IconPosition iconPosition = IconPosition.left,
    Gradient? gradient,
    Color? textColor,
    Color? iconColor,
    double? width,
    double? height,
    double borderRadius = 12.0,
    double fontSize = 16.0,
    FontWeight fontWeight = FontWeight.w600,
    double iconSize = 20.0,
    bool isDisabled = false,
    bool isLoading = false,
    bool isFullWidth = false,
  }) {
    return FxIButton(
      key: key,
      text: text,
      onPressed: onPressed,
      icon: icon,
      imageAsset: imageAsset,
      svgAsset: svgAsset,
      imageUrl: imageUrl,
      iconPosition: iconPosition,
      backgroundGradient: gradient ?? const LinearGradient(
        colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      textColor: textColor ?? Colors.white,
      iconColor: iconColor ?? Colors.white,
      width: width,
      height: height,
      borderRadius: borderRadius,
      fontSize: fontSize,
      fontWeight: fontWeight,
      iconSize: iconSize,
      isDisabled: isDisabled,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
    );
  }

  @override
  State<FxIButton> createState() => _FxIButtonState();
}

/// Icon position enum
enum IconPosition {
  left,
  right,
}

/// Button state enum
enum ButtonState {
  normal,
  pressed,
  hover,
  disabled,
}

/// Enhanced button theme class
class EnhancedButtonTheme {
  final Color? backgroundColor;
  final Gradient? backgroundGradient;
  final Color? textColor;
  final Color? iconColor;
  final Color? borderColor;
  final double borderWidth;
  final double borderRadius;
  final double fontSize;
  final FontWeight fontWeight;
  final FontStyle fontStyle;
  final TextDecoration textDecoration;
  final double letterSpacing;
  final double wordSpacing;
  final double? textHeight;
  final double horizontalPadding;
  final double verticalPadding;
  final double iconSize;
  final double iconTextSpacing;
  final double elevation;
  final Color? shadowColor;
  final double shadowBlurRadius;
  final Offset shadowOffset;
  final bool showGlow;
  final Color? glowColor;
  final double glowBlurRadius;

  const EnhancedButtonTheme({
    this.backgroundColor,
    this.backgroundGradient,
    this.textColor,
    this.iconColor,
    this.borderColor,
    this.borderWidth = 0.0,
    this.borderRadius = 12.0,
    this.fontSize = 16.0,
    this.fontWeight = FontWeight.w600,
    this.fontStyle = FontStyle.normal,
    this.textDecoration = TextDecoration.none,
    this.letterSpacing = 0.0,
    this.wordSpacing = 0.0,
    this.textHeight,
    this.horizontalPadding = 16.0,
    this.verticalPadding = 12.0,
    this.iconSize = 20.0,
    this.iconTextSpacing = 8.0,
    this.elevation = 0.0,
    this.shadowColor,
    this.shadowBlurRadius = 4.0,
    this.shadowOffset = const Offset(0, 2),
    this.showGlow = false,
    this.glowColor,
    this.glowBlurRadius = 8.0,
  });

  EnhancedButtonTheme copyWith({
    Color? backgroundColor,
    Gradient? backgroundGradient,
    Color? textColor,
    Color? iconColor,
    Color? borderColor,
    double? borderWidth,
    double? borderRadius,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    TextDecoration? textDecoration,
    double? letterSpacing,
    double? wordSpacing,
    double? textHeight,
    double? horizontalPadding,
    double? verticalPadding,
    double? iconSize,
    double? iconTextSpacing,
    double? elevation,
    Color? shadowColor,
    double? shadowBlurRadius,
    Offset? shadowOffset,
    bool? showGlow,
    Color? glowColor,
    double? glowBlurRadius,
  }) {
    return EnhancedButtonTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      backgroundGradient: backgroundGradient ?? this.backgroundGradient,
      textColor: textColor ?? this.textColor,
      iconColor: iconColor ?? this.iconColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      fontStyle: fontStyle ?? this.fontStyle,
      textDecoration: textDecoration ?? this.textDecoration,
      letterSpacing: letterSpacing ?? this.letterSpacing,
      wordSpacing: wordSpacing ?? this.wordSpacing,
      textHeight: textHeight ?? this.textHeight,
      horizontalPadding: horizontalPadding ?? this.horizontalPadding,
      verticalPadding: verticalPadding ?? this.verticalPadding,
      iconSize: iconSize ?? this.iconSize,
      iconTextSpacing: iconTextSpacing ?? this.iconTextSpacing,
      elevation: elevation ?? this.elevation,
      shadowColor: shadowColor ?? this.shadowColor,
      shadowBlurRadius: shadowBlurRadius ?? this.shadowBlurRadius,
      shadowOffset: shadowOffset ?? this.shadowOffset,
      showGlow: showGlow ?? this.showGlow,
      glowColor: glowColor ?? this.glowColor,
      glowBlurRadius: glowBlurRadius ?? this.glowBlurRadius,
    );
  }
}

class _FxIButtonState extends State<FxIButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: widget.pressScale,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handlePressStart() {
    if (!widget.isDisabled && !widget.isLoading && widget.enablePressAnimation) {
      _animationController.forward();
    }
  }

  void _handlePressEnd() {
    if (!widget.isDisabled && !widget.isLoading && widget.enablePressAnimation) {
      _animationController.reverse();
    }
  }

  void _handlePressCancel() {
    if (!widget.isDisabled && !widget.isLoading && widget.enablePressAnimation) {
      _animationController.reverse();
    }
  }

  void _handleTap() {
    if (!widget.isDisabled && !widget.isLoading) {
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? const EnhancedButtonTheme();
    
    // Merge theme with widget properties
    final effectiveBackgroundColor = widget.backgroundColor ?? theme.backgroundColor;
    final effectiveBackgroundGradient = widget.backgroundGradient ?? theme.backgroundGradient;
    final effectiveTextColor = widget.textColor ?? theme.textColor ?? Colors.black;
    final effectiveIconColor = widget.iconColor ?? theme.iconColor ?? effectiveTextColor;
    final effectiveBorderColor = widget.borderColor ?? theme.borderColor;
    final effectiveBorderWidth = widget.borderWidth > 0 ? widget.borderWidth : theme.borderWidth;
    final effectiveBorderRadius = widget.borderRadius;
    final effectiveFontSize = widget.fontSize;
    final effectiveFontWeight = widget.fontWeight;
    final effectiveFontStyle = widget.fontStyle;
    final effectiveTextDecoration = widget.textDecoration;
    final effectiveLetterSpacing = widget.letterSpacing;
    final effectiveWordSpacing = widget.wordSpacing;
    final effectiveTextHeight = widget.textHeight ?? theme.textHeight;
    final effectiveHorizontalPadding = widget.horizontalPadding;
    final effectiveVerticalPadding = widget.verticalPadding;
    final effectiveIconSize = widget.iconSize;
    final effectiveIconTextSpacing = widget.iconTextSpacing;
    final effectiveElevation = widget.elevation;
    final effectiveShadowColor = widget.shadowColor ?? theme.shadowColor ?? Colors.black26;
    final effectiveShadowBlurRadius = widget.shadowBlurRadius;
    final effectiveShadowOffset = widget.shadowOffset;
    final effectiveShowGlow = widget.showGlow;
    final effectiveGlowColor = widget.glowColor ?? theme.glowColor ?? effectiveBackgroundColor;
    final effectiveGlowBlurRadius = widget.glowBlurRadius;

    // Create text style
    final textStyle = TextStyle(
      color: effectiveTextColor,
      fontSize: effectiveFontSize,
      fontWeight: effectiveFontWeight,
      fontStyle: effectiveFontStyle,
      decoration: effectiveTextDecoration,
      letterSpacing: effectiveLetterSpacing,
      wordSpacing: effectiveWordSpacing,
      height: effectiveTextHeight,
    );

    // Create icon widget if provided
    Widget? iconWidget;
    if (widget.icon != null || widget.imageAsset != null || widget.svgAsset != null || widget.imageUrl != null) {
      if (widget.icon != null) {
        // Use custom icon widget
        iconWidget = SizedBox(
          width: effectiveIconSize,
          height: effectiveIconSize,
          child: IconTheme(
            data: IconThemeData(
              color: effectiveIconColor,
              size: effectiveIconSize,
            ),
            child: widget.icon!,
          ),
        );
      } else if (widget.svgAsset != null) {
        // Use SVG asset
        iconWidget = SizedBox(
          width: effectiveIconSize,
          height: effectiveIconSize,
          child: SvgPicture.asset(
            widget.svgAsset!,
            width: effectiveIconSize,
            height: effectiveIconSize,
            colorFilter: ColorFilter.mode(effectiveIconColor, BlendMode.srcIn),
          ),
        );
      } else if (widget.imageAsset != null) {
        // Use image asset (PNG/JPG)
        iconWidget = SizedBox(
          width: effectiveIconSize,
          height: effectiveIconSize,
          child: Image.asset(
            widget.imageAsset!,
            width: effectiveIconSize,
            height: effectiveIconSize,
            color: effectiveIconColor,
            colorBlendMode: BlendMode.srcIn,
          ),
        );
      } else if (widget.imageUrl != null) {
        // Use network image
        iconWidget = SizedBox(
          width: effectiveIconSize,
          height: effectiveIconSize,
          child: Image.network(
            widget.imageUrl!,
            width: effectiveIconSize,
            height: effectiveIconSize,
            color: effectiveIconColor,
            colorBlendMode: BlendMode.srcIn,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.error,
                color: effectiveIconColor,
                size: effectiveIconSize,
              );
            },
          ),
        );
      }
    }

    // Create content row
    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (iconWidget != null && widget.iconPosition == IconPosition.left) ...[
          iconWidget,
          SizedBox(width: effectiveIconTextSpacing),
        ],
        Text(
          widget.text,
          style: textStyle,
          textAlign: TextAlign.center,
        ),
        if (iconWidget != null && widget.iconPosition == IconPosition.right) ...[
          SizedBox(width: effectiveIconTextSpacing),
          iconWidget,
        ],
      ],
    );

    // Create loading widget
    if (widget.isLoading) {
      content = widget.loadingWidget ?? 
        SizedBox(
          width: effectiveIconSize,
          height: effectiveIconSize,
          child: CircularProgressIndicator(
            color: effectiveTextColor,
            strokeWidth: 2.0,
          ),
        );
    }

    // Create button container
    Widget button = Container(
      width: widget.isFullWidth ? double.infinity : null,
      height: widget.height,
      padding: EdgeInsets.symmetric(
        horizontal: effectiveHorizontalPadding,
        vertical: effectiveVerticalPadding,
      ),
      decoration: BoxDecoration(
        color: effectiveBackgroundGradient == null ? effectiveBackgroundColor : null,
        gradient: effectiveBackgroundGradient,
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
        border: effectiveBorderWidth > 0 && effectiveBorderColor != null
            ? Border.all(
                color: effectiveBorderColor,
                width: effectiveBorderWidth,
              )
            : null,
        boxShadow: effectiveElevation > 0
            ? [
                BoxShadow(
                  color: effectiveShadowColor,
                  blurRadius: effectiveShadowBlurRadius,
                  offset: effectiveShadowOffset,
                ),
              ]
            : null,
      ),
      child: Center(child: content),
    );

    // Add glow effect if enabled
    if (effectiveShowGlow && effectiveBackgroundColor != null) {
      button = Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(effectiveBorderRadius),
          boxShadow: [
            BoxShadow(
              color: effectiveGlowColor?.withOpacity(0.3) ?? Colors.blue.withOpacity(0.3),
              blurRadius: effectiveGlowBlurRadius,
              spreadRadius: 2.0,
            ),
          ],
        ),
        child: button,
      );
    }

    // Add press animation
    if (widget.enablePressAnimation) {
      button = AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: button,
      );
    }

    // Add opacity for disabled state
    if (widget.isDisabled) {
      button = Opacity(
        opacity: 0.6,
        child: button,
      );
    }

    // Create gesture detector
    Widget gestureDetector = GestureDetector(
      onTapDown: (_) => _handlePressStart(),
      onTapUp: (_) => _handlePressEnd(),
      onTapCancel: _handlePressCancel,
      onTap: _handleTap,
      child: button,
    );

    // Add ripple effect if enabled
    if (widget.enableRipple && !widget.isDisabled && !widget.isLoading) {
      gestureDetector = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _handleTap,
          borderRadius: BorderRadius.circular(effectiveBorderRadius),
          splashColor: widget.rippleColor ?? effectiveTextColor.withOpacity(0.1),
          highlightColor: widget.rippleColor ?? effectiveTextColor.withOpacity(0.05),
          child: button,
        ),
      );
    }

    // Wrap in IntrinsicWidth for flexible width when not full width
    if (!widget.isFullWidth) {
      gestureDetector = IntrinsicWidth(child: gestureDetector);
    }

    return gestureDetector;
  }
}


