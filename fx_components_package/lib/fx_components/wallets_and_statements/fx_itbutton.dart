import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Customizable filter button component matching the design
class FxITButton extends StatefulWidget {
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
  
  /// Text color
  final Color textColor;
  
  /// Icon/image color (only applies to icons and SVGs)
  final Color? iconColor;
  
  /// Button width
  final double? width;
  
  /// Button height
  final double? height;
  
  /// Border radius
  final double borderRadius;
  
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
  
  /// Whether button is disabled
  final bool isDisabled;
  
  /// Whether button is loading
  final bool isLoading;
  
  /// Loading widget (if null, shows default CircularProgressIndicator)
  final Widget? loadingWidget;
  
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

  const FxITButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.imageAsset,
    this.svgAsset,
    this.imageUrl,
    this.iconPosition = IconPosition.left,
    this.textColor = const Color(0xFF666666), // Dark gray default
    this.iconColor,
    this.width,
    this.height,
    this.borderRadius = 8.0,
    this.fontSize = 16.0,
    this.fontWeight = FontWeight.w600,
    this.fontStyle = FontStyle.normal,
    this.textDecoration = TextDecoration.none,
    this.letterSpacing = 0.0,
    this.wordSpacing = 0.0,
    this.textHeight,
    this.horizontalPadding = 12.0,
    this.verticalPadding = 8.0,
    this.iconSize = 20.0,
    this.iconTextSpacing = 8.0,
    this.isDisabled = false,
    this.isLoading = false,
    this.loadingWidget,
    this.animationDuration = const Duration(milliseconds: 150),
    this.enablePressAnimation = true,
    this.pressScale = 0.95,
    this.enableRipple = true,
    this.rippleColor,
    this.isFullWidth = false,
    this.customShape,
  });

  /// Factory constructor for a filter button with icon
  factory FxITButton.withIcon({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    IconData? iconData,
    Color textColor = const Color(0xFF666666),
    Color? iconColor,
    double? width,
    double? height,
    double borderRadius = 8.0,
    double fontSize = 16.0,
    FontWeight fontWeight = FontWeight.w600,
    double iconSize = 20.0,
    bool isDisabled = false,
    bool isLoading = false,
    bool isFullWidth = false,
  }) {
    return FxITButton(
      key: key,
      text: text,
      onPressed: onPressed,
      icon: iconData != null ? Icon(iconData) : null,
      textColor: textColor,
      iconColor: iconColor ?? textColor,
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

  /// Factory constructor for a filter button with SVG
  factory FxITButton.withSvg({
    Key? key,
    required String text,
    required String svgAsset,
    VoidCallback? onPressed,
    Color textColor = const Color(0xFF666666),
    Color? iconColor,
    double? width,
    double? height,
    double borderRadius = 8.0,
    double fontSize = 16.0,
    FontWeight fontWeight = FontWeight.w600,
    double iconSize = 20.0,
    bool isDisabled = false,
    bool isLoading = false,
    bool isFullWidth = false,
  }) {
    return FxITButton(
      key: key,
      text: text,
      onPressed: onPressed,
      svgAsset: svgAsset,
      textColor: textColor,
      iconColor: iconColor ?? textColor,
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

  /// Factory constructor for a filter button with image
  factory FxITButton.withImage({
    Key? key,
    required String text,
    required String imageAsset,
    VoidCallback? onPressed,
    Color textColor = const Color(0xFF666666),
    double? width,
    double? height,
    double borderRadius = 8.0,
    double fontSize = 16.0,
    FontWeight fontWeight = FontWeight.w600,
    double iconSize = 20.0,
    bool isDisabled = false,
    bool isLoading = false,
    bool isFullWidth = false,
  }) {
    return FxITButton(
      key: key,
      text: text,
      onPressed: onPressed,
      imageAsset: imageAsset,
      textColor: textColor,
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
  State<FxITButton> createState() => _FxITButtonState();
}

/// Icon position enum
enum IconPosition {
  left,
  right,
}

class _FxITButtonState extends State<FxITButton>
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
    // Create text style
    final textStyle = TextStyle(
      color: widget.textColor,
      fontSize: widget.fontSize,
      fontWeight: widget.fontWeight,
      fontStyle: widget.fontStyle,
      decoration: widget.textDecoration,
      letterSpacing: widget.letterSpacing,
      wordSpacing: widget.wordSpacing,
      height: widget.textHeight,
    );

    // Create icon widget if provided
    Widget? iconWidget;
    if (widget.icon != null || widget.imageAsset != null || widget.svgAsset != null || widget.imageUrl != null) {
      if (widget.icon != null) {
        // Use custom icon widget
        iconWidget = SizedBox(
          width: widget.iconSize,
          height: widget.iconSize,
          child: IconTheme(
            data: IconThemeData(
              color: widget.iconColor ?? widget.textColor,
              size: widget.iconSize,
            ),
            child: widget.icon!,
          ),
        );
      } else if (widget.svgAsset != null) {
        // Use SVG asset
        iconWidget = SizedBox(
          width: widget.iconSize,
          height: widget.iconSize,
          child: SvgPicture.asset(
            widget.svgAsset!,
            width: widget.iconSize,
            height: widget.iconSize,
            colorFilter: widget.iconColor != null 
                ? ColorFilter.mode(widget.iconColor!, BlendMode.srcIn)
                : null,
          ),
        );
      } else if (widget.imageAsset != null) {
        // Use image asset (PNG/JPG) - no color tinting for normal images
        iconWidget = SizedBox(
          width: widget.iconSize,
          height: widget.iconSize,
          child: Image.asset(
            widget.imageAsset!,
            width: widget.iconSize,
            height: widget.iconSize,
            // No color tinting for normal images
          ),
        );
      } else if (widget.imageUrl != null) {
        // Use network image - no color tinting for normal images
        iconWidget = SizedBox(
          width: widget.iconSize,
          height: widget.iconSize,
          child: Image.network(
            widget.imageUrl!,
            width: widget.iconSize,
            height: widget.iconSize,
            // No color tinting for normal images
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.error,
                color: widget.textColor,
                size: widget.iconSize,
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
          SizedBox(width: widget.iconTextSpacing),
        ],
        Text(
          widget.text,
          style: textStyle,
          textAlign: TextAlign.center,
        ),
        if (iconWidget != null && widget.iconPosition == IconPosition.right) ...[
          SizedBox(width: widget.iconTextSpacing),
          iconWidget,
        ],
      ],
    );

    // Create loading widget
    if (widget.isLoading) {
      content = widget.loadingWidget ?? 
        SizedBox(
          width: widget.iconSize,
          height: widget.iconSize,
          child: CircularProgressIndicator(
            color: widget.textColor,
            strokeWidth: 2.0,
          ),
        );
    }

    // Create button container (transparent background)
    Widget button = Container(
      width: widget.isFullWidth ? double.infinity : widget.width,
      height: widget.height,
      padding: EdgeInsets.symmetric(
        horizontal: widget.horizontalPadding,
        vertical: widget.verticalPadding,
      ),
      decoration: BoxDecoration(
        // No background color - transparent
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: Center(child: content),
    );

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
          borderRadius: BorderRadius.circular(widget.borderRadius),
          splashColor: widget.rippleColor ?? widget.textColor.withOpacity(0.1),
          highlightColor: widget.rippleColor ?? widget.textColor.withOpacity(0.05),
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
