import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Customizable calendar info widget with two variants
class FxCalinfo extends StatelessWidget {
  /// Main value text (e.g., "1,296.7821")
  final String value;
  
  /// Label text (e.g., "PF charged on")
  final String label;
  
  /// Whether to show the info icon
  final bool showInfoIcon;
  
  /// Callback when info icon is pressed
  final VoidCallback? onInfoPressed;
  
  /// Background color of the container
  final Color backgroundColor;
  
  /// Color of the value text
  final Color valueTextColor;
  
  /// Color of the label text
  final Color labelTextColor;
  
  /// Color of the info icon (same as label text by default)
  final Color? infoIconColor;
  
  /// Border color
  final Color? borderColor;
  
  /// Border width
  final double borderWidth;
  
  /// Container width
  final double? width;
  
  /// Container height
  final double? height;
  
  /// Border radius of the container
  final double borderRadius;
  
  /// Font size of the value text
  final double valueFontSize;
  
  /// Font size of the label text
  final double labelFontSize;
  
  /// Font weight of the value text
  final FontWeight valueFontWeight;
  
  /// Font weight of the label text
  final FontWeight labelFontWeight;
  
  /// Horizontal padding
  final double horizontalPadding;
  
  /// Vertical padding
  final double verticalPadding;
  
  /// Spacing between value and label
  final double verticalSpacing;
  
  /// Size of the info icon
  final double infoIconSize;
  
  /// Spacing between label text and info icon
  final double labelIconSpacing;
  
  /// Whether to show right spacing
  final bool showRightSpacing;

  const FxCalinfo({
    super.key,
    required this.value,
    required this.label,
    this.showInfoIcon = false,
    this.onInfoPressed,
    this.backgroundColor = const Color(0xFFF5F5F5),
    this.valueTextColor = const Color(0xFF404040),
    this.labelTextColor = const Color(0xFF666666),
    this.infoIconColor,
    this.borderColor = const Color(0xFFD9D9D9),
    this.borderWidth = 1.0,
    this.width,
    this.height,
    this.borderRadius = 8.0,
    this.valueFontSize = 18.0,
    this.labelFontSize = 12.0,
    this.valueFontWeight = FontWeight.w500,
    this.labelFontWeight = FontWeight.w400,
    this.horizontalPadding = 12.0,
    this.verticalPadding = 10.0,
    this.verticalSpacing = 6.0,
    this.infoIconSize = 14.0,
    this.labelIconSpacing = 3.0,
    this.showRightSpacing = false,
  });

  /// Factory constructor for variant with info icon
  factory FxCalinfo.withInfo({
    Key? key,
    required String value,
    required String label,
    VoidCallback? onInfoPressed,
    Color? backgroundColor,
    Color? valueTextColor,
    Color? labelTextColor,
    Color? infoIconColor,
    Color? borderColor,
    double borderWidth = 1.0,
    double? width,
    double? height,
    double borderRadius = 8.0,
    double valueFontSize = 18.0,
    double labelFontSize = 12.0,
    FontWeight valueFontWeight = FontWeight.w500,
    FontWeight labelFontWeight = FontWeight.w400,
    double horizontalPadding = 12.0,
    double verticalPadding = 10.0,
    double verticalSpacing = 6.0,
    double infoIconSize = 14.0,
    double labelIconSpacing = 3.0,
    bool showRightSpacing = false,
  }) {
    return FxCalinfo(
      key: key,
      value: value,
      label: label,
      showInfoIcon: true,
      onInfoPressed: onInfoPressed,
      backgroundColor: backgroundColor ?? const Color(0xFFF5F5F5),
      valueTextColor: valueTextColor ?? const Color(0xFF404040),
      labelTextColor: labelTextColor ?? const Color(0xFF666666),
      infoIconColor: infoIconColor,
      borderColor: borderColor,
      borderWidth: borderWidth,
      width: width,
      height: height,
      borderRadius: borderRadius,
      valueFontSize: valueFontSize,
      labelFontSize: labelFontSize,
      valueFontWeight: valueFontWeight,
      labelFontWeight: labelFontWeight,
      horizontalPadding: horizontalPadding,
      verticalPadding: verticalPadding,
      verticalSpacing: verticalSpacing,
      infoIconSize: infoIconSize,
      labelIconSpacing: labelIconSpacing,
      showRightSpacing: showRightSpacing,
    );
  }

  /// Factory constructor for variant without info icon
  factory FxCalinfo.withoutInfo({
    Key? key,
    required String value,
    required String label,
    Color? backgroundColor,
    Color? valueTextColor,
    Color? labelTextColor,
    Color? borderColor,
    double borderWidth = 1.0,
    double? width,
    double? height,
    double borderRadius = 8.0,
    double valueFontSize = 18.0,
    double labelFontSize = 12.0,
    FontWeight valueFontWeight = FontWeight.w500,
    FontWeight labelFontWeight = FontWeight.w400,
    double horizontalPadding = 12.0,
    double verticalPadding = 10.0,
    double verticalSpacing = 6.0,
    bool showRightSpacing = false,
  }) {
    return FxCalinfo(
      key: key,
      value: value,
      label: label,
      showInfoIcon: false,
      backgroundColor: backgroundColor ?? const Color(0xFFF5F5F5),
      valueTextColor: valueTextColor ?? const Color(0xFF404040),
      labelTextColor: labelTextColor ?? const Color(0xFF666666),
      borderColor: borderColor,
      borderWidth: borderWidth,
      width: width,
      height: height,
      borderRadius: borderRadius,
      valueFontSize: valueFontSize,
      labelFontSize: labelFontSize,
      valueFontWeight: valueFontWeight,
      labelFontWeight: labelFontWeight,
      horizontalPadding: horizontalPadding,
      verticalPadding: verticalPadding,
      verticalSpacing: verticalSpacing,
      showRightSpacing: showRightSpacing,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: borderWidth > 0 && borderColor != null
            ? Border.all(
                color: borderColor!,
                width: borderWidth,
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Value text
          Text(
            value,
            style: TextStyle(
              color: valueTextColor,
              fontSize: valueFontSize,
              fontWeight: valueFontWeight,
            ),
          ),
          
          SizedBox(height: verticalSpacing),
          
          // Label with optional info icon and flexible spacing
          Row(
            children: [
              // Left side content
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: labelTextColor,
                      fontSize: labelFontSize,
                      fontWeight: labelFontWeight,
                    ),
                  ),
                  
                  if (showInfoIcon) ...[
                    SizedBox(width: labelIconSpacing),
                    GestureDetector(
                      onTap: onInfoPressed,
                      child: SvgPicture.asset(
                        'assets/icons/info.svg',
                        width: infoIconSize,
                        height: infoIconSize,
                        colorFilter: ColorFilter.mode(
                          infoIconColor ?? labelTextColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ],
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
  }
}
