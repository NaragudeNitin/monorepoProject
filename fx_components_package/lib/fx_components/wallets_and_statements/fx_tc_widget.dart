import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class FxTCWidget extends StatefulWidget {
  const FxTCWidget({
    super.key,
    required this.textSegments,
    this.showCheckbox = true,
    this.value,
    this.onChanged,
    this.onTextSegmentTap,
    this.checkboxSize = 20.0,
    this.checkboxEnabledColor,
    this.checkboxDisabledColor,
    this.checkboxBorderColor,
    this.checkboxBorderWidth,
    this.checkboxBorderRadius,
    this.tickColor,
    this.spacing = 8.0,
    this.textStyle,
    this.underlineTextStyle,
    this.underlineColor,
    this.underlineThickness = 1.0,
    this.underlineStyle = TextDecorationStyle.solid,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.checkboxAlignment = CheckboxAlignment.start,
  });

  /// Text segments that can be plain text or clickable underlined text
  final List<FxTextSegment> textSegments;

  /// Whether to show the checkbox
  final bool showCheckbox;

  /// Checkbox value (true/false)
  final bool? value;

  /// Callback when checkbox state changes
  final Function(bool?)? onChanged;

  /// Callback when a clickable text segment is tapped
  final Function(FxTextSegment)? onTextSegmentTap;

  /// Size of the checkbox
  final double checkboxSize;

  /// Color of the checkbox when enabled/checked
  final Color? checkboxEnabledColor;

  /// Color of the checkbox when disabled/unchecked
  final Color? checkboxDisabledColor;

  /// Border color of the checkbox
  final Color? checkboxBorderColor;

  /// Border width of the checkbox
  final double? checkboxBorderWidth;

  /// Border radius of the checkbox
  final double? checkboxBorderRadius;

  /// Color of the checkmark/tick
  final Color? tickColor;

  /// Spacing between checkbox and text
  final double spacing;

  /// Text style for plain text segments
  final TextStyle? textStyle;

  /// Text style for underlined/clickable text segments
  final TextStyle? underlineTextStyle;

  /// Color of the underline
  final Color? underlineColor;

  /// Thickness of the underline
  final double underlineThickness;

  /// Style of the underline (solid, dashed, dotted, wavy, double)
  final TextDecorationStyle underlineStyle;

  /// Main axis alignment of the entire widget
  final MainAxisAlignment mainAxisAlignment;

  /// Cross axis alignment of the entire widget
  final CrossAxisAlignment crossAxisAlignment;

  /// Alignment of the checkbox relative to text
  final CheckboxAlignment checkboxAlignment;

  @override
  State<FxTCWidget> createState() => _FxTCWidgetState();
}

class _FxTCWidgetState extends State<FxTCWidget> {
  @override
  Widget build(BuildContext context) {
    final checkboxWidget = widget.showCheckbox
        ? _buildCheckbox()
        : null;

    final textWidget = _buildTextWidget();

    if (!widget.showCheckbox) {
      // Text only mode
      return Align(
        alignment: _getMainAlignment(),
        child: textWidget,
      );
    }

    // Checkbox + text mode
    return Row(
      mainAxisAlignment: widget.mainAxisAlignment,
      crossAxisAlignment: widget.crossAxisAlignment,
      children: [
        if (checkboxWidget != null) ...[
          checkboxWidget,
          SizedBox(width: widget.spacing),
        ],
        Expanded(child: textWidget),
      ],
    );
  }

  Widget _buildCheckbox() {
    return SizedBox(
      width: widget.checkboxSize,
      height: widget.checkboxSize,
      child: Checkbox(
        value: widget.value ?? false,
        onChanged: widget.onChanged,
        activeColor: widget.checkboxEnabledColor ?? Theme.of(context).primaryColor,
        checkColor: widget.tickColor ?? Colors.white,
        side: BorderSide(
          color: widget.checkboxBorderColor ?? Colors.grey.shade400,
          width: widget.checkboxBorderWidth ?? 1.0,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            widget.checkboxBorderRadius ?? 4.0,
          ),
        ),
      ),
    );
  }

  Widget _buildTextWidget() {
    final textSpans = <TextSpan>[];

    for (int i = 0; i < widget.textSegments.length; i++) {
      final segment = widget.textSegments[i];
      
      if (segment.isClickable) {
        // Clickable underlined text
        textSpans.add(
          TextSpan(
            text: segment.text,
            style: _getUnderlinedTextStyle(segment),
            recognizer: TapGestureRecognizer()
              ..onTap = () => widget.onTextSegmentTap?.call(segment),
          ),
        );
      } else {
        // Plain text
        textSpans.add(
          TextSpan(
            text: segment.text,
            style: _getPlainTextStyle(),
          ),
        );
      }
    }

    return RichText(
      text: TextSpan(
        children: textSpans,
        style: _getDefaultTextStyle(),
      ),
    );
  }

  TextStyle _getDefaultTextStyle() {
    return widget.textStyle ?? 
      const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.black87,
      );
  }

  TextStyle _getPlainTextStyle() {
    return _getDefaultTextStyle();
  }

  TextStyle _getUnderlinedTextStyle(FxTextSegment segment) {
    final baseStyle = widget.underlineTextStyle ?? _getDefaultTextStyle();
    
    return baseStyle.copyWith(
      color: segment.textColor ?? Theme.of(context).primaryColor,
      fontWeight: segment.fontWeight ?? baseStyle.fontWeight,
      fontStyle: segment.fontStyle ?? baseStyle.fontStyle,
      decoration: TextDecoration.underline,
      decorationColor: segment.underlineColor ?? widget.underlineColor ?? baseStyle.color,
      decorationThickness: segment.underlineThickness ?? widget.underlineThickness,
      decorationStyle: segment.underlineStyle ?? widget.underlineStyle,
    );
  }

  Alignment _getMainAlignment() {
    switch (widget.mainAxisAlignment) {
      case MainAxisAlignment.start:
        return Alignment.centerLeft;
      case MainAxisAlignment.end:
        return Alignment.centerRight;
      case MainAxisAlignment.center:
        return Alignment.center;
      case MainAxisAlignment.spaceBetween:
      case MainAxisAlignment.spaceAround:
      case MainAxisAlignment.spaceEvenly:
        return Alignment.centerLeft;
    }
  }
}

// Text segment model
class FxTextSegment {
  const FxTextSegment({
    required this.text,
    this.isClickable = false,
    this.textColor,
    this.fontWeight,
    this.fontStyle,
    this.underlineColor,
    this.underlineThickness,
    this.underlineStyle,
    this.identifier,
  });

  /// The text content
  final String text;

  /// Whether this segment is clickable (underlined)
  final bool isClickable;

  /// Color of the text
  final Color? textColor;

  /// Font weight of the text
  final FontWeight? fontWeight;

  /// Font style of the text
  final FontStyle? fontStyle;

  /// Color of the underline
  final Color? underlineColor;

  /// Thickness of the underline
  final double? underlineThickness;

  /// Style of the underline
  final TextDecorationStyle? underlineStyle;

  /// Optional identifier for the segment (useful for handling taps)
  final String? identifier;
}

// Checkbox alignment enum
enum CheckboxAlignment {
  start,
  center,
  end,
}

// Preset styles for common use cases
class FxTCWidgetPresets {
  static FxTCWidget defaultStyle({
    required List<FxTextSegment> textSegments,
    bool showCheckbox = true,
    bool? value,
    Function(bool?)? onChanged,
    Function(FxTextSegment)? onTextSegmentTap,
  }) {
    return FxTCWidget(
      textSegments: textSegments,
      showCheckbox: showCheckbox,
      value: value,
      onChanged: onChanged,
      onTextSegmentTap: onTextSegmentTap,
      checkboxSize: 20.0,
      checkboxEnabledColor: const Color(0xFF1976D2),
      checkboxDisabledColor: Colors.grey.shade300,
      checkboxBorderColor: Colors.grey.shade400,
      checkboxBorderWidth: 1.0,
      checkboxBorderRadius: 4.0,
      tickColor: Colors.white,
      spacing: 8.0,
      textStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF616161),
      ),
      underlineTextStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.blue,
      ),
      underlineColor: Colors.blue,
      underlineThickness: 1.0,
      underlineStyle: TextDecorationStyle.solid,
    );
  }

  static FxTCWidget compact({
    required List<FxTextSegment> textSegments,
    bool showCheckbox = true,
    bool? value,
    Function(bool?)? onChanged,
    Function(FxTextSegment)? onTextSegmentTap,
  }) {
    return FxTCWidget(
      textSegments: textSegments,
      showCheckbox: showCheckbox,
      value: value,
      onChanged: onChanged,
      onTextSegmentTap: onTextSegmentTap,
      checkboxSize: 16.0,
      checkboxEnabledColor: const Color(0xFF1976D2),
      checkboxDisabledColor: Colors.grey.shade300,
      checkboxBorderColor: Colors.grey.shade400,
      checkboxBorderWidth: 1.0,
      checkboxBorderRadius: 3.0,
      tickColor: Colors.white,
      spacing: 6.0,
      textStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF616161),
      ),
      underlineTextStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Colors.blue,
      ),
      underlineColor: Colors.blue,
      underlineThickness: 1.0,
      underlineStyle: TextDecorationStyle.solid,
    );
  }

  static FxTCWidget large({
    required List<FxTextSegment> textSegments,
    bool showCheckbox = true,
    bool? value,
    Function(bool?)? onChanged,
    Function(FxTextSegment)? onTextSegmentTap,
  }) {
    return FxTCWidget(
      textSegments: textSegments,
      showCheckbox: showCheckbox,
      value: value,
      onChanged: onChanged,
      onTextSegmentTap: onTextSegmentTap,
      checkboxSize: 24.0,
      checkboxEnabledColor: const Color(0xFF1976D2),
      checkboxDisabledColor: Colors.grey.shade300,
      checkboxBorderColor: Colors.grey.shade400,
      checkboxBorderWidth: 1.5,
      checkboxBorderRadius: 6.0,
      tickColor: Colors.white,
      spacing: 12.0,
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF616161),
      ),
      underlineTextStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: Colors.blue,
      ),
      underlineColor: Colors.blue,
      underlineThickness: 1.5,
      underlineStyle: TextDecorationStyle.solid,
    );
  }

  static FxTCWidget textOnly({
    required List<FxTextSegment> textSegments,
    Function(FxTextSegment)? onTextSegmentTap,
    TextStyle? textStyle,
    TextStyle? underlineTextStyle,
    Color? underlineColor,
    double underlineThickness = 1.0,
    TextDecorationStyle underlineStyle = TextDecorationStyle.solid,
  }) {
    return FxTCWidget(
      textSegments: textSegments,
      showCheckbox: false,
      onTextSegmentTap: onTextSegmentTap,
      textStyle: textStyle ?? const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF616161),
      ),
      underlineTextStyle: underlineTextStyle ?? const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.blue,
      ),
      underlineColor: underlineColor ?? Colors.blue,
      underlineThickness: underlineThickness,
      underlineStyle: underlineStyle,
    );
  }
}
