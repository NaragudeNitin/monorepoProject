import 'package:flutter/material.dart';

/// IMPORTANT: We need TWO separate thumb classes because Flutter's Slider and RangeSlider
/// use different interfaces (SliderComponentShape vs RangeSliderThumbShape).
/// These interfaces have different method signatures, so we CANNOT use a single class.
/// The painting logic is identical, but Flutter requires separate implementations.

/// Thumb shape for regular Slider (single value)
/// Draws a filled circle with a colored border
class BorderedThumbShape extends SliderComponentShape {
  final double radius;
  final Color borderColor;
  final double borderWidth;

  const BorderedThumbShape({
    this.radius = 12,
    this.borderColor = Colors.blue,
    this.borderWidth = 2,
  });

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size.fromRadius(radius);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter? labelPainter,
    required RenderBox? parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final canvas = context.canvas;
    final fillColor = sliderTheme.thumbColor ?? Colors.white;

    canvas.drawCircle(center, radius, Paint()..color = fillColor);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth,
    );
  }
}

/// Thumb shape for RangeSlider (two values - start and end)
/// Same visual appearance as BorderedThumbShape, but implements RangeSliderThumbShape
/// Flutter REQUIRES this separate class because the paint() method signature is different
class BorderedRangeThumbShape extends RangeSliderThumbShape {
  final double radius;
  final Color borderColor;
  final double borderWidth;

  const BorderedRangeThumbShape({
    this.radius = 12,
    this.borderColor = Colors.blue,
    this.borderWidth = 2,
  });

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size.fromRadius(radius);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    bool isDiscrete = false,
    bool isEnabled = true,
    bool isOnTop = false,
    TextDirection textDirection = TextDirection.ltr,
    required SliderThemeData sliderTheme,
    Thumb thumb = Thumb.start,
    bool isPressed = false,
  }) {
    final canvas = context.canvas;
    final fillColor = sliderTheme.thumbColor ?? Colors.white;

    canvas.drawCircle(center, radius, Paint()..color = fillColor);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth,
    );
  }
}

/// IMPORTANT: We need TWO separate track classes for the same reason as thumbs.
/// Flutter's Slider uses SliderTrackShape, RangeSlider uses RangeSliderTrackShape.
/// These are different interfaces with different method signatures.

/// Track shape for regular Slider (single value)
/// Paints the entire track in one color (filled appearance)
class FilledTrackShape extends SliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 4.0;
    final trackLeft = offset.dx;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    bool isEnabled = false,
    bool isDiscrete = false,
    Offset? secondaryOffset,
    required TextDirection textDirection,
  }) {
    final trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );
    final trackRRect = RRect.fromRectAndRadius(
      trackRect,
      Radius.circular(trackRect.height / 2),
    );
    context.canvas.drawRRect(
      trackRRect,
      Paint()..color = sliderTheme.activeTrackColor!,
    );
  }
}

/// Track shape for RangeSlider (two values - start and end)
/// Same visual appearance as FilledTrackShape, but implements RangeSliderTrackShape
/// Flutter REQUIRES this separate class because paint() receives different parameters
/// (startThumbCenter and endThumbCenter instead of just thumbCenter)
class FilledRangeTrackShape extends RangeSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 4.0;
    final trackLeft = offset.dx;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset startThumbCenter,
    required Offset endThumbCenter,
    bool isDiscrete = false,
    bool isEnabled = false,
  }) {
    final trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );
    final trackRRect = RRect.fromRectAndRadius(
      trackRect,
      Radius.circular(trackRect.height / 2),
    );
    context.canvas.drawRRect(
      trackRRect,
      Paint()..color = sliderTheme.activeTrackColor!,
    );
  }
}

class FxRangeSlider extends StatefulWidget {
  final double min;
  final double max;
  final double? value;
  final RangeValues? rangeValues;
  final bool isRange;
  final ValueChanged<double>? onChanged;
  final ValueChanged<RangeValues>? onRangeChanged;

  // Slider styling
  final Color trackColor;
  final Color thumbFillColor;
  final Color thumbBorderColor;
  final double thumbBorderWidth;

  // Labels
  final String? label;
  final String? minLabel;
  final String? maxLabel;
  final String? currencySymbol;

  // Input fields
  final bool showInputFields;

  // Tooltip configuration (simplified)
  final bool showTooltip;
  final bool showTooltipArrow;
  final Color? tooltipBackgroundColor;
  final Color? tooltipTextColor;
  final double? tooltipFontSize;
  final EdgeInsets? tooltipPadding;
  final double? tooltipBorderRadius;

  const FxRangeSlider({
    super.key,
    required this.min,
    required this.max,
    this.value,
    this.rangeValues,
    this.isRange = false,
    this.onChanged,
    this.onRangeChanged,
    this.trackColor = Colors.blue,
    this.thumbFillColor = Colors.white,
    this.thumbBorderColor = Colors.blue,
    this.thumbBorderWidth = 2,
    this.label,
    this.minLabel,
    this.maxLabel,
    this.currencySymbol = '\$',
    this.showInputFields = true,
    this.showTooltip = false,
    this.showTooltipArrow = true,
    this.tooltipBackgroundColor,
    this.tooltipTextColor,
    this.tooltipFontSize,
    this.tooltipPadding,
    this.tooltipBorderRadius,
  }) : // Guardrails so parent either controls or listens to changes depending
       // on the mode. Without these, the widget could look interactive but do
       // nothing, which is confusing to users.
       assert(
         !isRange || (rangeValues != null || onRangeChanged != null),
         'rangeValues or onRangeChanged must be provided when isRange is true',
       ),
       assert(
         isRange || (value != null || onChanged != null),
         'value or onChanged must be provided when isRange is false',
       );

  @override
  State<FxRangeSlider> createState() => _FxRangeSliderState();
}

class _FxRangeSliderState extends State<FxRangeSlider> {
  late double _value;
  late RangeValues _rangeValues;
  late TextEditingController _startController;
  late TextEditingController _endController;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    // Initialize internal mirrors of value(s) so the slider is immediately
    // usable even when the parent opts into controlled mode later.
    _value = widget.value ?? widget.min;
    _rangeValues = widget.rangeValues ?? RangeValues(widget.min, widget.max);
    _startController = TextEditingController();
    _endController = TextEditingController();
    _updateControllers();
  }

  @override
  void didUpdateWidget(FxRangeSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Keep internal state in sync when the parent provides new values. This
    // allows both controlled and semi-controlled usage patterns.
    if (widget.isRange) {
      if (widget.rangeValues != null &&
          widget.rangeValues != oldWidget.rangeValues) {
        _rangeValues = widget.rangeValues!;
        _updateControllers();
      }
    } else if (widget.value != null && widget.value != oldWidget.value) {
      _value = widget.value!;
      _updateControllers();
    }
  }

  @override
  void dispose() {
    _startController.dispose();
    _endController.dispose();
    super.dispose();
  }

  void _updateControllers() {
    if (widget.isRange) {
      _startController.text = _rangeValues.start.toInt().toString();
      _endController.text = _rangeValues.end.toInt().toString();
    } else {
      _startController.text = _value.toInt().toString();
    }
  }

  /// Builds a SINGLE tooltip widget with the current styling
  /// This method creates one tooltip - the positioning is handled by _buildTooltips()
  ///
  /// Returns: A Column containing the tooltip container and optional arrow
  Widget _buildTooltip(String text) {
    final bgColor = widget.tooltipBackgroundColor ?? widget.trackColor;
    final textColor = widget.tooltipTextColor ?? Colors.white;
    final fontSize = widget.tooltipFontSize ?? 12;
    final padding =
        widget.tooltipPadding ??
        const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
    final borderRadius = widget.tooltipBorderRadius ?? 4;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: padding,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        if (widget.showTooltipArrow)
          CustomPaint(size: const Size(8, 4), painter: _ArrowPainter(bgColor)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              // Fixed height to prevent layout shift - enough to show tooltips
              height: 90, // Chosen to  fit tooltips above the track
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Slider at the bottom
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: _buildSlider(),
                  ),
                  // Tooltips positioned above - only show when dragging or showTooltip is true
                  if (widget.showTooltip || _isDragging)
                    ..._buildTooltips(constraints.maxWidth),
                ],
              ),
            );
          },
        ),
        if (widget.showInputFields) ...[
          const SizedBox(height: 16),
          _buildInputFields(),
        ],
      ],
    );
  }

  Widget _buildSlider() {
    if (widget.isRange) {
      return RangeSlider(
        values: _rangeValues,
        min: widget.min,
        max: widget.max,
        // Integer step demo by default
        // can chenge   logic if needed.
        divisions: (widget.max - widget.min).toInt(),
        onChanged: (values) {
          setState(() {
            _rangeValues = values;
            _isDragging = true;
          });
          _updateControllers();
          // Notify parent so it can persist/filter based on the new range
          widget.onRangeChanged?.call(values);
        },
        onChangeStart: (_) => setState(() => _isDragging = true),
        onChangeEnd: (_) => setState(() => _isDragging = false),
      );
    } else {
      return Slider(
        value: _value,
        min: widget.min,
        max: widget.max,
        // this is default   if needed  can adjust by wrapping this
        // widget with their own Slider and divisions.
        divisions: (widget.max - widget.min).toInt(),
        onChanged: (val) {
          setState(() {
            _value = val;
            _isDragging = true;
          });
          _startController.text = val.toInt().toString();
          // Notify parent so it can react (e.g., update charts)
          widget.onChanged?.call(val);
        },
        onChangeStart: (_) => setState(() => _isDragging = true),
        onChangeEnd: (_) => setState(() => _isDragging = false),
      );
    }
  }

  /// Builds a LIST of positioned tooltip widgets
  ///
  /// Why plural "Tooltips" vs singular "_buildTooltip"?
  /// - _buildTooltip() creates ONE tooltip widget
  /// - _buildTooltips() creates a LIST and POSITIONS them:
  ///    1 tooltip for single slider (at current value position)
  ///    2 tooltips for range slider (at start and end positions)
  ///
  /// width is the slider's total width, used to calculate tooltip positions
  /// Returns: List<Widget> of Positioned tooltips
  List<Widget> _buildTooltips(double width) {
    // Flutter's Slider has internal padding (24px on each side by default)
    const sliderPadding = 24.0;
    final effectiveWidth = width - (sliderPadding * 2);

    if (widget.isRange) {
      // RANGE SLIDER: Calculate positions for TWO tooltips (start and end)
      final startPercent =
          (_rangeValues.start - widget.min) / (widget.max - widget.min);
      final endPercent =
          (_rangeValues.end - widget.min) / (widget.max - widget.min);

      final startText = '${widget.currencySymbol}${_rangeValues.start.toInt()}';
      final endText = '${widget.currencySymbol}${_rangeValues.end.toInt()}';

      return [
        Positioned(
          left: sliderPadding + (effectiveWidth * startPercent),
          top: 0,
          child: FractionalTranslation(
            translation: const Offset(-0.5, 0), // Center align over thumb
            child: _buildTooltip(startText),
          ),
        ),
        Positioned(
          left: sliderPadding + (effectiveWidth * endPercent),
          top: 0,
          child: FractionalTranslation(
            translation: const Offset(-0.5, 0),
            child: _buildTooltip(endText),
          ),
        ),
      ];
    } else {
      // SINGLE SLIDER: Calculate position for ONE tooltip
      final percent = (_value - widget.min) / (widget.max - widget.min);
      final text = '${widget.currencySymbol}${_value.toInt()}';

      return [
        Positioned(
          left: sliderPadding + (effectiveWidth * percent),
          top: 0,
          child: FractionalTranslation(
            translation: const Offset(-0.5, 0),
            child: _buildTooltip(text),
          ),
        ),
      ];
    }
  }

  Widget _buildInputFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(widget.label!, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
        ],
        if (widget.isRange) ...[
          Row(
            children: [
              Text(
                '${widget.minLabel ?? 'Min'}: ${widget.currencySymbol}${_rangeValues.start.toInt()}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const Spacer(),
              Text(
                '${widget.maxLabel ?? 'Max'}: ${widget.currencySymbol}${_rangeValues.end.toInt()}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _startController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    hintText:
                        '${widget.currencySymbol}${_rangeValues.start.toInt()}',
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                  ),
                  onSubmitted: (val) {
                    final numVal = double.tryParse(val) ?? widget.min;
                    final newStart = numVal.clamp(widget.min, _rangeValues.end);
                    if (newStart != _rangeValues.start) {
                      setState(() {
                        _rangeValues = RangeValues(newStart, _rangeValues.end);
                        _updateControllers();
                      });
                      widget.onRangeChanged?.call(_rangeValues);
                    }
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: _endController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    hintText:
                        '${widget.currencySymbol}${_rangeValues.end.toInt()}',
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                  ),
                  onSubmitted: (val) {
                    final numVal = double.tryParse(val) ?? widget.max;
                    final newEnd = numVal.clamp(_rangeValues.start, widget.max);
                    if (newEnd != _rangeValues.end) {
                      setState(() {
                        _rangeValues = RangeValues(_rangeValues.start, newEnd);
                        _updateControllers();
                      });
                      widget.onRangeChanged?.call(_rangeValues);
                    }
                  },
                ),
              ),
            ],
          ),
        ] else
          TextField(
            controller: _startController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              hintText: "Enter amount",
              prefixIcon: widget.currencySymbol != null
                  ? Padding(
                      padding: const EdgeInsets.only(
                        left: 12.0,
                        right: 8.0,
                        top: 14.0,
                      ),
                      child: Text(
                        '${widget.currencySymbol} ',
                        style: TextStyle(
                          color: Theme.of(context).textTheme.bodyLarge?.color,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 16,
              ),
            ),
            onSubmitted: (val) {
              final numVal = double.tryParse(val) ?? widget.min;
              final newValue = numVal.clamp(widget.min, widget.max);
              if (newValue != _value) {
                setState(() => _value = newValue);
                widget.onChanged?.call(newValue);
              }
            },
          ),
      ],
    );
  }
}

/// Simple arrow painter for tooltip tails
/// Draws a downward-pointing triangle below the tooltip
class _ArrowPainter extends CustomPainter {
  final Color color;

  _ArrowPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width / 2, size.height)
      ..lineTo(0, 0)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
