import 'dart:async';

import 'package:flutter/material.dart';

enum TooltipDirection { up, down, left, right }

enum TooltipShape { rectangle, rounded, stadium }

class FxTooltip extends StatefulWidget {
  // Core content
  final String message;
  final Widget child;

  // Behavior
  final Duration showDuration;
  final Duration waitDuration;
  final Duration animationDuration;
  final bool dismissOnTap;

  // Positioning
  final TooltipDirection direction;
  final double offset; // Gap between target and tooltip
  final EdgeInsetsGeometry margin; // Screen edge margins

  // Tooltip styling
  final Color backgroundColor;
  final TooltipShape shape;
  final double borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final EdgeInsetsGeometry padding;
  final double maxWidth;
  final Gradient? gradient;

  // Text styling
  final TextStyle? textStyle;
  final TextAlign textAlign;
  final int? maxLines;

  // Arrow configuration
  final bool showArrow;
  final double arrowWidth;
  final double arrowHeight;
  final double arrowTipRadius; // Rounded arrow tip

  const FxTooltip({
    super.key,
    required this.message,
    required this.child,
    this.showDuration = const Duration(seconds: 4),
    this.waitDuration = const Duration(milliseconds: 100),
    this.animationDuration = const Duration(milliseconds: 200),
    this.dismissOnTap = true,
    this.direction = TooltipDirection.down,
    this.offset = 8.0,
    this.margin = const EdgeInsets.all(8.0),
    this.backgroundColor = const Color(0xFF333333),
    this.shape = TooltipShape.rounded,
    this.borderRadius = 8.0,
    this.border,
    this.boxShadow,
    this.padding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
    this.maxWidth = 300.0,
    this.gradient,
    this.textStyle,
    this.textAlign = TextAlign.center,
    this.maxLines,
    this.showArrow = true,
    this.arrowWidth = 14.0,
    this.arrowHeight = 7.0,
    this.arrowTipRadius = 2.0,
  });

  @override
  State<FxTooltip> createState() => _FxTooltipState();
}

class _FxTooltipState extends State<FxTooltip>
    with SingleTickerProviderStateMixin {
  // Used to get target widget's position and size
  final GlobalKey _childKey = GlobalKey();
  // Shows tooltip above all other widgets
  OverlayEntry? _overlayEntry;
  // Tracks tooltip visibility state
  bool _isVisible = false;
  // Controls fade and scale animations
  late AnimationController _animationController;
  // For hover effect delay
  Timer? _showTimer;
  // For auto-hide after duration
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _showTimer?.cancel();
    if (_isVisible) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    }
    _animationController.dispose();
    super.dispose();
  }

  void _showTooltip() {
    if (_isVisible || !mounted) return;

    final renderBox =
        _childKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final targetOffset = renderBox.localToGlobal(Offset.zero);
    final targetSize = renderBox.size;

    _isVisible = true;
    _animationController.forward();

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return _TooltipOverlay(
          targetOffset: targetOffset,
          targetSize: targetSize,
          message: widget.message,
          direction: widget.direction,
          offset: widget.offset,
          margin: widget.margin,
          backgroundColor: widget.backgroundColor,
          shape: widget.shape,
          borderRadius: widget.borderRadius,
          border: widget.border,
          boxShadow: widget.boxShadow,
          padding: widget.padding,
          maxWidth: widget.maxWidth,
          gradient: widget.gradient,
          textStyle: widget.textStyle,
          textAlign: widget.textAlign,
          maxLines: widget.maxLines,
          showArrow: widget.showArrow,
          arrowWidth: widget.arrowWidth,
          arrowHeight: widget.arrowHeight,
          arrowTipRadius: widget.arrowTipRadius,
          animation: _animationController,
          onDismiss: widget.dismissOnTap ? _hideTooltip : null,
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
    _hideTimer = Timer(widget.showDuration, _hideTooltip);
  }

  void _hideTooltip() {
    if (!_isVisible || !mounted) return;

    _hideTimer?.cancel();
    _animationController.reverse().then((_) {
      if (!mounted) return;
      _isVisible = false;
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      // Toggle tooltip on tap
      onTap: () {
        _showTimer?.cancel();
        if (_isVisible) {
          _hideTooltip();
        } else {
          _showTooltip();
        }
      },
      // Show on long press
      onLongPress: _showTooltip,
      // Start hover timer on tap down
      onTapDown: (_) {
        if (!_isVisible) {
          _showTimer = Timer(widget.waitDuration, _showTooltip);
        }
      },
      // Cancel hover timer if tap is released or canceled
      onTapUp: (_) => _showTimer?.cancel(),
      onTapCancel: () => _showTimer?.cancel(),
      // Wrap child with key for position tracking
      child: KeyedSubtree(key: _childKey, child: widget.child),
    );
  }
}

class _TooltipOverlay extends StatelessWidget {
  final Offset targetOffset;
  final Size targetSize;
  final String message;
  final TooltipDirection direction;
  final double offset;
  final EdgeInsetsGeometry margin;
  final Color backgroundColor;
  final TooltipShape shape;
  final double borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final EdgeInsetsGeometry padding;
  final double maxWidth;
  final Gradient? gradient;
  final TextStyle? textStyle;
  final TextAlign textAlign;
  final int? maxLines;
  final bool showArrow;
  final double arrowWidth;
  final double arrowHeight;
  final double arrowTipRadius;
  final Animation<double> animation;
  final VoidCallback? onDismiss;

  const _TooltipOverlay({
    required this.targetOffset,
    required this.targetSize,
    required this.message,
    required this.direction,
    required this.offset,
    required this.margin,
    required this.backgroundColor,
    required this.shape,
    required this.borderRadius,
    this.border,
    this.boxShadow,
    required this.padding,
    required this.maxWidth,
    this.gradient,
    this.textStyle,
    required this.textAlign,
    this.maxLines,
    required this.showArrow,
    required this.arrowWidth,
    required this.arrowHeight,
    required this.arrowTipRadius,
    required this.animation,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for edge detection
    final screenSize = MediaQuery.of(context).size;
    // Calculate tooltip size based on content and padding
    final tooltipSize = _calculateTooltipSize(context);
    // Calculate position relative to target and screen edges
    final position = _calculatePosition(tooltipSize, screenSize);

    return Positioned.fill(
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onDismiss,
        child: Stack(
          children: [
            Positioned(
              left: position.dx,
              top: position.dy,
              child: FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.85, end: 1.0).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: _buildTooltipContent(tooltipSize),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTooltipContent(Size tooltipSize) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Main tooltip container
          Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            padding: padding,
            decoration: BoxDecoration(
              color: gradient == null ? backgroundColor : null,
              gradient: gradient,
              borderRadius: _getBorderRadius(),
              border: border,
              boxShadow:
                  boxShadow ??
                  [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8.0,
                      offset: const Offset(0, 2),
                    ),
                  ],
            ),
            child: Text(
              message,
              style:
                  textStyle ??
                  const TextStyle(
                    color: Colors.white,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
              textAlign: textAlign,
              maxLines: maxLines,
              overflow: maxLines != null ? TextOverflow.ellipsis : null,
            ),
          ),
          // Arrow
          if (showArrow) _buildArrow(tooltipSize),
        ],
      ),
    );
  }

  BorderRadius? _getBorderRadius() {
    switch (shape) {
      case TooltipShape.rectangle:
        return BorderRadius.zero;
      case TooltipShape.rounded:
        return BorderRadius.circular(borderRadius);
      case TooltipShape.stadium:
        return BorderRadius.circular(9999);
    }
  }

  Widget _buildArrow(Size tooltipSize) {
    final isVertical =
        direction == TooltipDirection.up || direction == TooltipDirection.down;
    final arrowSize = isVertical
        ? Size(arrowWidth, arrowHeight)
        : Size(arrowHeight, arrowWidth);

    double left = 0;
    double top = 0;

    switch (direction) {
      case TooltipDirection.down:
        left = (tooltipSize.width - arrowWidth) / 2;
        top = -arrowHeight + 1; // Overlap by 1px to avoid gap
        break;
      case TooltipDirection.up:
        left = (tooltipSize.width - arrowWidth) / 2;
        top = tooltipSize.height - 1; // Overlap by 1px
        break;
      case TooltipDirection.right:
        left = -arrowHeight + 1;
        top = (tooltipSize.height - arrowWidth) / 2;
        break;
      case TooltipDirection.left:
        left = tooltipSize.width - 1;
        top = (tooltipSize.height - arrowWidth) / 2;
        break;
    }

    return Positioned(
      left: left,
      top: top,
      child: CustomPaint(
        size: arrowSize,
        painter: _ArrowPainter(
          color: gradient == null ? backgroundColor : null,
          gradient: gradient,
          direction: direction,
          tipRadius: arrowTipRadius,
          border: border,
        ),
      ),
    );
  }

  Size _calculateTooltipSize(BuildContext context) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: message,
        style:
            textStyle ??
            const TextStyle(
              color: Colors.white,
              fontSize: 14.0,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: textAlign,
      maxLines: maxLines,
    );
    textPainter.layout(maxWidth: maxWidth);

    final resolvedPadding = padding.resolve(TextDirection.ltr);
    return Size(
      textPainter.width + resolvedPadding.horizontal,
      textPainter.height + resolvedPadding.vertical,
    );
  }

  Offset _calculatePosition(Size tooltipSize, Size screenSize) {
    final targetCenter =
        targetOffset + Offset(targetSize.width / 2, targetSize.height / 2);

    double dx = 0;
    double dy = 0;

    // Calculate total offset including arrow
    final totalOffset = offset + (showArrow ? arrowHeight : 0);

    switch (direction) {
      case TooltipDirection.down:
        dx = targetCenter.dx - tooltipSize.width / 2;
        dy = targetOffset.dy + targetSize.height + totalOffset;
        break;
      case TooltipDirection.up:
        dx = targetCenter.dx - tooltipSize.width / 2;
        dy = targetOffset.dy - tooltipSize.height - totalOffset;
        break;
      case TooltipDirection.right:
        dx = targetOffset.dx + targetSize.width + totalOffset;
        dy = targetCenter.dy - tooltipSize.height / 2;
        break;
      case TooltipDirection.left:
        dx = targetOffset.dx - tooltipSize.width - totalOffset;
        dy = targetCenter.dy - tooltipSize.height / 2;
        break;
    }

    // Apply screen margin constraints
    final resolvedMargin = margin.resolve(TextDirection.ltr);
    dx = dx.clamp(
      resolvedMargin.left,
      screenSize.width - tooltipSize.width - resolvedMargin.right,
    );
    dy = dy.clamp(
      resolvedMargin.top,
      screenSize.height - tooltipSize.height - resolvedMargin.bottom,
    );

    return Offset(dx, dy);
  }
}

class _ArrowPainter extends CustomPainter {
  final Color? color;
  final Gradient? gradient;
  final TooltipDirection direction;
  final double tipRadius;
  final Border? border;

  _ArrowPainter({
    this.color,
    this.gradient,
    required this.direction,
    required this.tipRadius,
    this.border,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Setup main paint with fill or gradient
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = color ?? Colors.transparent;

    // Apply gradient if provided
    if (gradient != null) {
      paint.shader = gradient!.createShader(Offset.zero & size);
    }

    // Create arrow path with optional rounded tip
    final path = _createArrowPath(size);

    // Draw shadow under the arrow
    canvas.drawShadow(path, Colors.black.withOpacity(0.15), 3.0, false);

    // Draw the main arrow shape
    canvas.drawPath(path, paint);

    // Add border stroke if specified
    if (border != null) {
      final borderPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = border!.top.width
        ..color = border!.top.color;
      canvas.drawPath(path, borderPaint);
    }
  }

  Path _createArrowPath(Size size) {
    final path = Path();
    final width = size.width;
    final height = size.height;

    switch (direction) {
      case TooltipDirection.down:
        // Arrow pointing up (tooltip below target)
        path.moveTo(0, height);
        if (tipRadius > 0) {
          path.lineTo(width / 2 - tipRadius, tipRadius);
          path.quadraticBezierTo(
            width / 2,
            0,
            width / 2 + tipRadius,
            tipRadius,
          );
        } else {
          path.lineTo(width / 2, 0);
        }
        path.lineTo(width, height);
        break;

      case TooltipDirection.up:
        // Arrow pointing down (tooltip above target)
        path.moveTo(0, 0);
        if (tipRadius > 0) {
          path.lineTo(width / 2 - tipRadius, height - tipRadius);
          path.quadraticBezierTo(
            width / 2,
            height,
            width / 2 + tipRadius,
            height - tipRadius,
          );
        } else {
          path.lineTo(width / 2, height);
        }
        path.lineTo(width, 0);
        break;

      case TooltipDirection.right:
        // Arrow pointing left (tooltip to right of target)
        path.moveTo(width, 0);
        if (tipRadius > 0) {
          path.lineTo(tipRadius, height / 2 - tipRadius);
          path.quadraticBezierTo(
            0,
            height / 2,
            tipRadius,
            height / 2 + tipRadius,
          );
        } else {
          path.lineTo(0, height / 2);
        }
        path.lineTo(width, height);
        break;

      case TooltipDirection.left:
        // Arrow pointing right (tooltip to left of target)
        path.moveTo(0, 0);
        if (tipRadius > 0) {
          path.lineTo(width - tipRadius, height / 2 - tipRadius);
          path.quadraticBezierTo(
            width,
            height / 2,
            width - tipRadius,
            height / 2 + tipRadius,
          );
        } else {
          path.lineTo(width, height / 2);
        }
        path.lineTo(0, height);
        break;
    }

    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Extension for easy usage
// extension FxTooltipExtension on Widget {
//   Widget tooltip(
//     String message, {
//     Key? key,
//     Duration? showDuration,
//     Duration? waitDuration,
//     Duration? animationDuration,
//     bool? dismissOnTap,
//     TooltipDirection? direction,
//     double? offset,
//     EdgeInsetsGeometry? margin,
//     Color? backgroundColor,
//     TooltipShape? shape,
//     double? borderRadius,
//     Border? border,
//     List<BoxShadow>? boxShadow,
//     EdgeInsetsGeometry? padding,
//     double? maxWidth,
//     Gradient? gradient,
//     TextStyle? textStyle,
//     TextAlign? textAlign,
//     int? maxLines,
//     bool? showArrow,
//     double? arrowWidth,
//     double? arrowHeight,
//     double? arrowTipRadius,
//   }) {
//     return FxTooltip(
//       key: key,
//       message: message,
//       showDuration: showDuration ?? const Duration(seconds: 4),
//       waitDuration: waitDuration ?? const Duration(milliseconds: 100),
//       animationDuration: animationDuration ?? const Duration(milliseconds: 200),
//       dismissOnTap: dismissOnTap ?? true,
//       direction: direction ?? TooltipDirection.down,
//       offset: offset ?? 8.0,
//       margin: margin ?? const EdgeInsets.all(8.0),
//       backgroundColor: backgroundColor ?? const Color(0xFF333333),
//       shape: shape ?? TooltipShape.rounded,
//       borderRadius: borderRadius ?? 8.0,
//       border: border,
//       boxShadow: boxShadow,
//       padding:
//           padding ??
//           const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
//       maxWidth: maxWidth ?? 300.0,
//       gradient: gradient,
//       textStyle: textStyle,
//       textAlign: textAlign ?? TextAlign.center,
//       maxLines: maxLines,
//       showArrow: showArrow ?? true,
//       arrowWidth: arrowWidth ?? 14.0,
//       arrowHeight: arrowHeight ?? 7.0,
//       arrowTipRadius: arrowTipRadius ?? 2.0,
//       child: this,
//     );
//   }
// }
