import 'package:flutter/material.dart';
import 'package:fx_components/core/themes/app_text_theme.dart';
import 'package:fx_components/utils/extensions/string_extensions.dart';

/// A customizable Chip widget with support for a delete icon, custom text, and tap events.
///
/// The `FxChip` widget is a modified version of the standard Flutter `Chip` widget, providing
/// additional features like a delete icon, a custom tap handler, and customizable appearance.
///
/// **Properties:**
/// - [onDeleted]: A callback function that is called when the delete icon is clicked. It is optional.
/// - [labelText]: The text displayed inside the chip. This is a required parameter.
/// - [iconColor]: The color of the delete icon. If not provided, a default color will be used.
/// - [deleteIconUrl]: A URL to an image to use as the delete icon. If provided, [iconColor] is ignored.
/// - [deleteButtonTooltipMessage]: A tooltip message that will appear when the delete icon is hovered. Optional.
/// - [onChipTap]: A callback function that is triggered when the chip is tapped. Optional.
/// - [borderRadius]: The border radius of the chip. If not provided, a default radius of 16 is used.

class FxChip extends StatelessWidget {
  const FxChip({
    super.key,
    this.onDeleted,
    required this.labelText,
    this.iconColor,
    this.deleteIconUrl,
    this.deleteButtonTooltipMessage,
    this.onChipTap,
    this.borderRadius,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth = 1.0,
    this.borderStyle = BorderStyle.solid,
    this.labelTextStyle,
    this.padding,
    this.labelPadding,
    this.visualDensity,
    this.materialTapTargetSize,
    this.elevation,
    this.shadowColor,
    this.surfaceTintColor,
  });

  final void Function()? onDeleted;
  final String labelText;
  final Color? iconColor;

  /// Optional URL for a custom delete icon. If provided, this will be used instead of the default close icon.
  final String? deleteIconUrl;
  final String? deleteButtonTooltipMessage;

  /// The border radius of the chip. If not provided, defaults to 16.0
  final BorderRadius? borderRadius;
  final void Function()? onChipTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderWidth;
  final TextStyle? labelTextStyle;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? labelPadding;
  final VisualDensity? visualDensity;
  final MaterialTapTargetSize? materialTapTargetSize;
  final double? elevation;
  final Color? shadowColor;
  final Color? surfaceTintColor;
  final BorderStyle borderStyle;

  @override
  Widget build(BuildContext context) {
    // Default colors - matching the design
    final bgColor = backgroundColor ?? const Color(0xFFF0F9FF);
    final border = borderColor ?? const Color(0xFFC8C8C8);
    final textColor = const Color(0xFF212121); // Dark gray text

    // Clean text style with defaults matching the design
    final textStyle = (labelTextStyle ?? AppTextTheme.fallback().buttonXs)
        .copyWith(
          fontSize: 12,
          color: textColor,
          height: 1.0, // Keeps text vertically centered
          fontWeight: FontWeight.w400, // Normal weight as per design
        );
    return InkWell(
      onTap: onChipTap,
      borderRadius: BorderRadius.circular(
        16,
      ), // Use fixed BorderRadius.circular
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: borderRadius ?? BorderRadius.circular(16),
          border: Border.all(
            color: border,
            width: borderWidth ?? 1.0,
            style: borderStyle,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              labelText.capitalize(),
              style: textStyle.copyWith(height: 1.2, color: textColor),
              textAlign: TextAlign.center,
            ),
            if (onDeleted != null) ...[
              // Only show delete icon if onDeleted is provided
              const SizedBox(width: 4),
              GestureDetector(
                onTap: onDeleted,
                child: deleteIconUrl != null
                    ? Image.network(
                        deleteIconUrl!,
                        width: 16,
                        height: 16,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.close,
                          size: 16,
                          color:
                              iconColor ??
                              Colors.grey.shade500,
                        ),
                      )
                    : Icon(
                        Icons.close,
                        size: 16,
                        color:
                            iconColor ??
                            Colors.grey.shade500,
                      ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
