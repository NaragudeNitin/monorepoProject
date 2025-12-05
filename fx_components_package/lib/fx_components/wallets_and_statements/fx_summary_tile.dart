import 'package:flutter/material.dart';

/// A customizable summary tile widget that displays a heading and subheading
/// with full control over styling, colors, spacing, and layout.
class FxSummaryTile extends StatelessWidget {
  /// The main heading text (e.g., "14")
  final String heading;

  /// The subheading text (e.g., "Total number of reports")
  final String subheading;

  /// Custom theme for the tile
  final FxSummaryTileTheme? theme;

  /// Optional callback when the tile is tapped
  final VoidCallback? onTap;

  /// Optional width of the tile
  final double? width;

  /// Optional height of the tile
  final double? height;

  /// Whether the tile should be clickable
  final bool isClickable;

  /// Custom child widget to replace the default content
  final Widget? child;

  /// Whether to show right spacing
  final bool showRightSpacing;

  /// Custom border radius for the tile
  final double? borderRadius;

  const FxSummaryTile({
    super.key,
    required this.heading,
    required this.subheading,
    this.theme,
    this.onTap,
    this.width,
    this.height,
    this.isClickable = false,
    this.child,
    this.showRightSpacing = true,
    this.borderRadius,
  });

  /// Factory constructor for a basic summary tile
  factory FxSummaryTile.basic({
    Key? key,
    required String heading,
    required String subheading,
    VoidCallback? onTap,
    double? width,
    double? height,
    bool isClickable = false,
    bool showRightSpacing = true,
    double? borderRadius,
  }) {
    return FxSummaryTile(
      key: key,
      heading: heading,
      subheading: subheading,
      onTap: onTap,
      width: width,
      height: height,
      isClickable: isClickable,
      showRightSpacing: showRightSpacing,
      borderRadius: borderRadius,
      theme: FxSummaryTileTheme.basic(),
    );
  }

  /// Factory constructor for a card-style summary tile
  factory FxSummaryTile.card({
    Key? key,
    required String heading,
    required String subheading,
    VoidCallback? onTap,
    double? width,
    double? height,
    bool isClickable = false,
    bool showRightSpacing = true,
    double? borderRadius,
    Color? backgroundColor,
    List<BoxShadow>? boxShadow,
  }) {
    return FxSummaryTile(
      key: key,
      heading: heading,
      subheading: subheading,
      onTap: onTap,
      width: width,
      height: height,
      isClickable: isClickable,
      showRightSpacing: showRightSpacing,
      borderRadius: borderRadius,
      theme: FxSummaryTileTheme.card(
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
        boxShadow: boxShadow,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FxSummaryTileTheme effectiveTheme = theme ?? FxSummaryTileTheme.defaultTheme();

    Widget content = Container(
      width: width,
      height: height,
      padding: effectiveTheme.padding,
      decoration: BoxDecoration(
        color: effectiveTheme.backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius ?? effectiveTheme.borderRadius),
        boxShadow: effectiveTheme.boxShadow,
        border: effectiveTheme.border,
        gradient: effectiveTheme.gradient,
      ),
      child: child ??
          Column(
            mainAxisSize: MainAxisSize.min, // Minimize vertical space
            crossAxisAlignment: effectiveTheme.crossAxisAlignment,
            mainAxisAlignment: effectiveTheme.mainAxisAlignment,
            children: [
              Text(
                heading,
                style: effectiveTheme.headingTextStyle,
                textAlign: effectiveTheme.headingTextAlign,
              ),
              SizedBox(height: effectiveTheme.spacingBetweenTexts),
              // Row for subheading with optional right spacing
              Row(
                children: [
                  // Left side content
                  Expanded(
                    child: Text(
                      subheading,
                      style: effectiveTheme.subheadingTextStyle,
                      textAlign: effectiveTheme.subheadingTextAlign,
                    ),
                  ),
                  // Flexible spacing on the right
                  if (showRightSpacing) ...[
                    const Spacer(),
                  ],
                ],
              ),
            ],
          ),
    );

    if (isClickable || onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius ?? effectiveTheme.borderRadius),
          child: content,
        ),
      );
    }

    return content;
  }
}

/// Theme class for FxSummaryTile with comprehensive customization options
class FxSummaryTileTheme {
  /// Background color of the tile
  final Color backgroundColor;

  /// Border radius of the tile
  final double borderRadius;

  /// Padding inside the tile
  final EdgeInsetsGeometry padding;

  /// Box shadow for the tile
  final List<BoxShadow>? boxShadow;

  /// Border for the tile
  final Border? border;

  /// Gradient background (overrides backgroundColor if provided)
  final Gradient? gradient;

  /// Text style for the heading
  final TextStyle headingTextStyle;

  /// Text style for the subheading
  final TextStyle subheadingTextStyle;

  /// Text alignment for the heading
  final TextAlign headingTextAlign;

  /// Text alignment for the subheading
  final TextAlign subheadingTextAlign;

  /// Spacing between heading and subheading
  final double spacingBetweenTexts;

  /// Main axis alignment for the column
  final MainAxisAlignment mainAxisAlignment;

  /// Cross axis alignment for the column
  final CrossAxisAlignment crossAxisAlignment;

  const FxSummaryTileTheme({
    required this.backgroundColor,
    required this.borderRadius,
    required this.padding,
    this.boxShadow,
    this.border,
    this.gradient,
    required this.headingTextStyle,
    required this.subheadingTextStyle,
    required this.headingTextAlign,
    required this.subheadingTextAlign,
    required this.spacingBetweenTexts,
    required this.mainAxisAlignment,
    required this.crossAxisAlignment,
  });

  /// Default theme with standard styling
  factory FxSummaryTileTheme.defaultTheme() {
    return FxSummaryTileTheme(
      backgroundColor: Colors.white,
      borderRadius: 12.0,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0), // Reduced vertical padding
      boxShadow: null, // Removed drop shadow
      headingTextStyle: const TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Color(0xFF333333),
      ),
      subheadingTextStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: Color(0xFF666666),
      ),
      headingTextAlign: TextAlign.left,
      subheadingTextAlign: TextAlign.left,
      spacingBetweenTexts: 8.0,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
    );
  }

  /// Basic theme with minimal styling
  factory FxSummaryTileTheme.basic() {
    return FxSummaryTileTheme(
      backgroundColor: Colors.white,
      borderRadius: 8.0,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0), // Reduced vertical padding
      headingTextStyle: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Color(0xFF333333),
      ),
      subheadingTextStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: Color(0xFF666666),
      ),
      headingTextAlign: TextAlign.left,
      subheadingTextAlign: TextAlign.left,
      spacingBetweenTexts: 4.0,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
    );
  }

  /// Card theme with elevated appearance
  factory FxSummaryTileTheme.card({
    Color? backgroundColor,
    double? borderRadius,
    List<BoxShadow>? boxShadow,
  }) {
    return FxSummaryTileTheme(
      backgroundColor: backgroundColor ?? Colors.white,
      borderRadius: borderRadius ?? 16.0,
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0), // Reduced vertical padding
      boxShadow: boxShadow ??
          [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
      headingTextStyle: const TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: Color(0xFF333333),
      ),
      subheadingTextStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color(0xFF666666),
      ),
      headingTextAlign: TextAlign.left,
      subheadingTextAlign: TextAlign.left,
      spacingBetweenTexts: 12.0,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
    );
  }

  /// Copy with method for creating modified themes
  FxSummaryTileTheme copyWith({
    Color? backgroundColor,
    double? borderRadius,
    EdgeInsetsGeometry? padding,
    List<BoxShadow>? boxShadow,
    Border? border,
    Gradient? gradient,
    TextStyle? headingTextStyle,
    TextStyle? subheadingTextStyle,
    TextAlign? headingTextAlign,
    TextAlign? subheadingTextAlign,
    double? spacingBetweenTexts,
    MainAxisAlignment? mainAxisAlignment,
    CrossAxisAlignment? crossAxisAlignment,
  }) {
    return FxSummaryTileTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      boxShadow: boxShadow ?? this.boxShadow,
      border: border ?? this.border,
      gradient: gradient ?? this.gradient,
      headingTextStyle: headingTextStyle ?? this.headingTextStyle,
      subheadingTextStyle: subheadingTextStyle ?? this.subheadingTextStyle,
      headingTextAlign: headingTextAlign ?? this.headingTextAlign,
      subheadingTextAlign: subheadingTextAlign ?? this.subheadingTextAlign,
      spacingBetweenTexts: spacingBetweenTexts ?? this.spacingBetweenTexts,
      mainAxisAlignment: mainAxisAlignment ?? this.mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment ?? this.crossAxisAlignment,
    );
  }
}
