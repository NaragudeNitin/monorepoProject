import 'package:flutter/material.dart';

class FxITWidget extends StatelessWidget {
  const FxITWidget({
    super.key,
    required this.mode,
    this.listItems,
    this.noteText,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.borderWidth,
    this.padding,
    this.margin,
    this.shadowColor,
    this.shadowBlurRadius,
    this.shadowOffset,
    this.elevation,
    this.listIconColor,
    this.listIconSize,
    this.listIconType,
    this.customListIcon,
    this.itemSpacing,
    this.textStyle,
    this.noteTextStyle,
    this.iconAlignment,
    this.textAlignment,
    this.crossAxisAlignment,
    this.mainAxisAlignment,
  });

  /// Display mode: list or note
  final FxITMode mode;

  /// List of items for list mode
  final List<FxITItem>? listItems;

  /// Text content for note mode
  final String? noteText;

  /// Background color of the container
  final Color? backgroundColor;

  /// Border color of the container
  final Color? borderColor;

  /// Border radius of the container
  final double? borderRadius;

  /// Border width of the container
  final double? borderWidth;

  /// Internal padding of the container
  final EdgeInsets? padding;

  /// External margin of the container
  final EdgeInsets? margin;

  /// Shadow color
  final Color? shadowColor;

  /// Shadow blur radius
  final double? shadowBlurRadius;

  /// Shadow offset
  final Offset? shadowOffset;

  /// Elevation for Material shadow
  final double? elevation;

  /// Color of the list icons
  final Color? listIconColor;

  /// Size of the list icons
  final double? listIconSize;

  /// Type of icon to use for list items
  final FxITIconType? listIconType;

  /// Custom icon widget for list items
  final Widget? customListIcon;

  /// Spacing between list items
  final double? itemSpacing;

  /// Text style for list items
  final TextStyle? textStyle;

  /// Text style for note text
  final TextStyle? noteTextStyle;

  /// Alignment of icons in list mode
  final FxITIconAlignment? iconAlignment;

  /// Text alignment
  final TextAlign? textAlignment;

  /// Cross axis alignment
  final CrossAxisAlignment? crossAxisAlignment;

  /// Main axis alignment
  final MainAxisAlignment? mainAxisAlignment;

  @override
  Widget build(BuildContext context) {
    // Get the current text direction
    final isRTL = Directionality.of(context) == TextDirection.rtl;
    
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor ?? _getDefaultBackgroundColor(),
        borderRadius: BorderRadius.circular(borderRadius ?? _getDefaultBorderRadius()),
        border: borderColor != null
            ? Border.all(
                color: borderColor!,
                width: borderWidth ?? 1.0,
              )
            : null,
        boxShadow: shadowColor != null
            ? [
                BoxShadow(
                  color: shadowColor!,
                  blurRadius: shadowBlurRadius ?? 4.0,
                  offset: shadowOffset ?? const Offset(0, 2),
                ),
              ]
            : elevation != null
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: elevation! * 2,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
      ),
      child: Padding(
        padding: padding ?? _getDefaultPadding(),
        child: mode == FxITMode.list
            ? _buildListMode(isRTL)
            : _buildNoteMode(isRTL),
      ),
    );
  }

  Widget _buildListMode(bool isRTL) {
    if (listItems == null || listItems!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Column(
        crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
        children: [
          ...listItems!.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isLast = index == listItems!.length - 1;

            return Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? 0 : (itemSpacing ?? 8.0),
              ),
              child: _buildListItem(item, isRTL),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildListItem(FxITItem item, bool isRTL) {
    final iconWidget = _buildListIcon(isRTL);

    return Row(
      crossAxisAlignment: iconAlignment == FxITIconAlignment.top
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        iconWidget,
        SizedBox(width: isRTL ? 0.0 : 12.0), // No spacing in RTL, normal spacing in LTR
        Expanded(
          child: Text(
            item.text,
            style: item.textStyle ?? textStyle ?? _getDefaultTextStyle(),
            textAlign: textAlignment ?? (isRTL ? TextAlign.right : TextAlign.left),
            textDirection: TextDirection.ltr, // Force text to always read LTR
          ),
        ),
        SizedBox(width: isRTL ? 12.0 : 0.0), // Spacing after text in RTL, none in LTR
      ],
    );
  }

  Widget _buildListIcon(bool isRTL) {
    if (customListIcon != null) {
      return SizedBox(
        width: listIconSize ?? 20.0,
        height: listIconSize ?? 20.0,
        child: customListIcon,
      );
    }

    final iconType = listIconType ?? FxITIconType.checkCircle;
    final iconColor = listIconColor ?? _getDefaultIconColor();
    final iconSize = listIconSize ?? 20.0;

    IconData iconData;
    switch (iconType) {
      case FxITIconType.checkCircle:
        iconData = Icons.check_circle;
        break;
      case FxITIconType.check:
        iconData = Icons.check;
        break;
      case FxITIconType.info:
        iconData = Icons.info;
        break;
      case FxITIconType.warning:
        iconData = Icons.warning;
        break;
      case FxITIconType.error:
        iconData = Icons.error;
        break;
      case FxITIconType.bullet:
        iconData = Icons.circle;
        break;
      case FxITIconType.arrow:
        // Use appropriate arrow based on direction
        iconData = isRTL ? Icons.arrow_back : Icons.arrow_forward;
        break;
      case FxITIconType.star:
        iconData = Icons.star;
        break;
    }

    return Icon(
      iconData,
      color: iconColor,
      size: iconSize,
    );
  }

  Widget _buildNoteMode(bool isRTL) {
    if (noteText == null || noteText!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Text(
      noteText!,
      style: noteTextStyle ?? _getDefaultNoteTextStyle(),
      textAlign: textAlignment ?? TextAlign.center,
    );
  }

  Color _getDefaultBackgroundColor() {
    return mode == FxITMode.list
        ? const Color(0xFFF0F8FF) // Light blue for list mode
        : const Color(0xFFF0F8FF); // Light blue for note mode
  }

  double _getDefaultBorderRadius() {
    return mode == FxITMode.list ? 8.0 : 20.0; // More rounded for note mode
  }

  EdgeInsets _getDefaultPadding() {
    return mode == FxITMode.list
        ? const EdgeInsets.all(16.0)
        : const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0);
  }

  Color _getDefaultIconColor() {
    return Colors.green; // Default green for checkmarks
  }

  TextStyle _getDefaultTextStyle() {
    return const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Color(0xFF404040),
      height: 1.4,
    );
  }

  TextStyle _getDefaultNoteTextStyle() {
    return const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF404040),
      height: 1.4,
    );
  }
}

// Display mode enum
enum FxITMode {
  list,
  note,
}

// Icon type enum
enum FxITIconType {
  checkCircle,
  check,
  info,
  warning,
  error,
  bullet,
  arrow,
  star,
}

// Icon alignment enum
enum FxITIconAlignment {
  top,
  center,
}

// List item model
class FxITItem {
  const FxITItem({
    required this.text,
    this.textStyle,
  });

  /// Text content of the item
  final String text;

  /// Custom text style for this specific item
  final TextStyle? textStyle;
}

// Preset styles for common use cases
class FxITWidgetPresets {
  static FxITWidget listStyle({
    required List<FxITItem> items,
    Color? backgroundColor,
    Color? borderColor,
    double? borderRadius,
    double? borderWidth,
    EdgeInsets? padding,
    EdgeInsets? margin,
    Color? shadowColor,
    double? shadowBlurRadius,
    Offset? shadowOffset,
    double? elevation,
    Color? listIconColor,
    double? listIconSize,
    FxITIconType? listIconType,
    Widget? customListIcon,
    double? itemSpacing,
    TextStyle? textStyle,
    FxITIconAlignment? iconAlignment,
    TextAlign? textAlignment,
    CrossAxisAlignment? crossAxisAlignment,
    MainAxisAlignment? mainAxisAlignment,
  }) {
    return FxITWidget(
      mode: FxITMode.list,
      listItems: items,
      backgroundColor: backgroundColor ?? const Color(0xFFF0F8FF),
      borderColor: borderColor,
      borderRadius: borderRadius ?? 8.0,
      borderWidth: borderWidth,
      padding: padding ?? const EdgeInsets.all(16.0),
      margin: margin,
      shadowColor: shadowColor,
      shadowBlurRadius: shadowBlurRadius,
      shadowOffset: shadowOffset,
      elevation: elevation,
      listIconColor: listIconColor ?? Colors.green,
      listIconSize: listIconSize ?? 20.0,
      listIconType: listIconType ?? FxITIconType.checkCircle,
      customListIcon: customListIcon,
      itemSpacing: itemSpacing ?? 8.0,
      textStyle: textStyle ?? const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Color(0xFF404040),
        height: 1.4,
      ),
      iconAlignment: iconAlignment ?? FxITIconAlignment.center,
      textAlignment: textAlignment ?? TextAlign.left,
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
    );
  }

  static FxITWidget noteStyle({
    required String noteText,
    Color? backgroundColor,
    Color? borderColor,
    double? borderRadius,
    double? borderWidth,
    EdgeInsets? padding,
    EdgeInsets? margin,
    Color? shadowColor,
    double? shadowBlurRadius,
    Offset? shadowOffset,
    double? elevation,
    TextStyle? noteTextStyle,
    TextAlign? textAlignment,
    CrossAxisAlignment? crossAxisAlignment,
    MainAxisAlignment? mainAxisAlignment,
  }) {
    return FxITWidget(
      mode: FxITMode.note,
      noteText: noteText,
      backgroundColor: backgroundColor ?? const Color(0xFFF0F8FF),
      borderColor: borderColor ?? const Color(0xFF404040),
      borderRadius: borderRadius ?? 20.0,
      borderWidth: borderWidth ?? 1.0,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      margin: margin,
      shadowColor: shadowColor,
      shadowBlurRadius: shadowBlurRadius,
      shadowOffset: shadowOffset,
      elevation: elevation,
      noteTextStyle: noteTextStyle ?? const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFF404040),
        height: 1.4,
      ),
      textAlignment: textAlignment ?? TextAlign.center,
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.center,
    );
  }

  static FxITWidget compact({
    required List<FxITItem> items,
  }) {
    return FxITWidget(
      mode: FxITMode.list,
      listItems: items,
      backgroundColor: const Color(0xFFF8F9FA),
      borderColor: Colors.grey.shade300,
      borderRadius: 6.0,
      borderWidth: 1.0,
      padding: const EdgeInsets.all(12.0),
      listIconColor: Colors.green.shade600,
      listIconSize: 16.0,
      listIconType: FxITIconType.checkCircle,
      itemSpacing: 6.0,
      textStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Color(0xFF404040),
        height: 1.3,
      ),
      iconAlignment: FxITIconAlignment.center,
      textAlignment: TextAlign.left,
      crossAxisAlignment: CrossAxisAlignment.start,
    );
  }

  static FxITWidget large({
    required List<FxITItem> items,
  }) {
    return FxITWidget(
      mode: FxITMode.list,
      listItems: items,
      backgroundColor: const Color(0xFFF0F8FF),
      borderColor: Colors.blue.shade200,
      borderRadius: 12.0,
      borderWidth: 1.5,
      padding: const EdgeInsets.all(20.0),
      shadowColor: Colors.black.withOpacity(0.1),
      shadowBlurRadius: 8.0,
      shadowOffset: const Offset(0, 4),
      listIconColor: Colors.green.shade700,
      listIconSize: 24.0,
      listIconType: FxITIconType.checkCircle,
      itemSpacing: 12.0,
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: Color(0xFF404040),
        height: 1.5,
      ),
      iconAlignment: FxITIconAlignment.center,
      textAlignment: TextAlign.left,
      crossAxisAlignment: CrossAxisAlignment.start,
    );
  }
}
