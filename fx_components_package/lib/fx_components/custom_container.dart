import 'package:flutter/material.dart';

/// A convenience wrapper around [Container] that exposes commonly customized
/// properties (gradient, border, shadows, clipping) via simple parameters.
///
/// When [customGradient] is provided, [customColor] is ignored. If [shape] is
/// [BoxShape.rectangle], [borderRadius] or [customBorderRadius] will be applied.
class CustomContainer extends Container {
  /// Uniform corner radius when [shape] is [BoxShape.rectangle].
  final double borderRadius;

  /// Background color used when [customGradient] is null.
  final Color? customColor;

  /// Optional shadow; if [defaultShadow] is true, a sensible default is used.
  final BoxShadow? customBoxShadow;

  /// Size constraints for the container.
  final BoxConstraints? boxConstraints;

  /// Clipping behavior for children.
  final Clip clip;

  /// Optional border.
  final Border? customBorder;

  /// If true, applies a default drop shadow.
  final bool defaultShadow;

  /// The container shape (rectangle or circle).
  final BoxShape shape;

  /// Background gradient, if any. Overrides [customColor].
  final Gradient? customGradient;

  /// Per-corner radii; used when finer control than [borderRadius] is needed.
  final CustomBorderRadius? customBorderRadius;

  /// Blend mode applied when [image] and [customColor]/[customGradient] mix.
  final BlendMode? backgroundBlendMode;

  /// Content alignment.
  final AlignmentGeometry? customAlignment;

  /// Background image decoration.
  final DecorationImage? image;

  @override
  // ignore: overridden_fields
  final Widget? child;

  CustomContainer({
    super.key,
    super.width,
    super.height,
    super.margin,
    this.boxConstraints,
    super.padding,
    this.customBorder,
    this.borderRadius = 0.0,
    this.shape = BoxShape.rectangle,
    this.customGradient,
    this.clip = Clip.none,
    this.customColor,
    this.customAlignment,
    this.customBoxShadow,
    this.image,
    this.backgroundBlendMode,
    this.customBorderRadius,
    this.defaultShadow = false,
    this.child,
  }) : super(
         alignment: customAlignment,
         clipBehavior: clip, // Ensures the child is clipped
         constraints: boxConstraints,
         decoration: BoxDecoration(
           backgroundBlendMode: backgroundBlendMode,
           gradient: customGradient,
           image: image,
           color: customGradient != null
               ? null
               : customColor ?? Colors.transparent,
           border: customBorder,
           shape: shape,
           borderRadius: shape == BoxShape.rectangle
               ? customBorderRadius ?? BorderRadius.circular(borderRadius)
               : null,
           boxShadow: defaultShadow
               ? [
                   BoxShadow(
                     color: Colors.black.withValues(alpha: 0.16),
                     blurRadius: 16,
                     offset: const Offset(0, 4),
                     spreadRadius: 0,
                   ),
                 ]
               : customBoxShadow != null
               ? [customBoxShadow]
               : null,
         ),
         child: child,
       );
}

/// A border radius with explicit per-corner values.
class CustomBorderRadius extends BorderRadius {
  /// Top-left corner radius.
  final double topLeftRadius;

  /// Top-right corner radius.
  final double topRightRadius;

  /// Bottom-left corner radius.
  final double bottomLeftRadius;

  /// Bottom-right corner radius.
  final double bottomRightRadius;

  CustomBorderRadius({
    this.topLeftRadius = 0,
    this.topRightRadius = 0,
    this.bottomLeftRadius = 0,
    this.bottomRightRadius = 0,
  }) : super.only(
         topLeft: Radius.circular(topLeftRadius),
         topRight: Radius.circular(topRightRadius),
         bottomLeft: Radius.circular(bottomLeftRadius),
         bottomRight: Radius.circular(bottomRightRadius),
       );
}
