import 'package:flutter/material.dart';

/// Stateless, parent-controlled toggle.
///
/// Why stateless?
/// - Parent owns the source of truth (value) and any side-effects (API, save).
/// - This widget only reflects state and emits onChanged, so it is reusable
///   anywhere with consistent behavior.
class FxToggle extends StatelessWidget {
  const FxToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.width = 52,
    this.height = 28,
    this.padding = const EdgeInsets.all(3),
    this.duration = const Duration(milliseconds: 180),
    this.curve = Curves.easeInOut,
    this.trackColorOff = const Color(0xFFD1D1D1),
    this.trackColorOn = const Color(0xFF34C759),
    this.thumbColorOff = Colors.white,
    this.thumbColorOn = const Color.fromARGB(255, 192, 116, 116),
    this.shadow = const [
      BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2)),
    ],
    this.borderRadius,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  // Sizing
  final double width;
  final double height;
  final EdgeInsets padding;

  // Animation
  final Duration duration;
  final Curve curve;

  // Colors
  final Color trackColorOff;
  final Color trackColorOn;
  final Color thumbColorOff;
  final Color thumbColorOn;

  final List<BoxShadow>? shadow;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final BorderRadius effectiveRadius =
        borderRadius ?? BorderRadius.circular(height / 2);

    final Color trackColor = value ? trackColorOn : trackColorOff;
    final Color thumbColor = value ? thumbColorOn : thumbColorOff;

    final double thumbDiameter = height - padding.vertical;

    // Semantics make this discoverable to accessibility tools as a toggle
    return Semantics(
      button: true,
      toggled: value,
      // Prevents stretching in parents that expand children (e.g., Columns
      // with stretch); keeps the switch at its natural size.
      child: UnconstrainedBox(
        alignment: Alignment.centerLeft,
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => onChanged(!value),
          onHorizontalDragEnd: (_) => onChanged(!value),
          child: AnimatedContainer(
            // Smooth transition of track color and thumb position
            duration: duration,
            curve: curve,
            width: width,
            height: height,
            padding: padding,
            decoration: BoxDecoration(
              color: trackColor,
              borderRadius: effectiveRadius,
            ),
            child: Stack(
              children: [
                AnimatedAlign(
                  // Animates thumb between left/right based on value
                  duration: duration,
                  curve: curve,
                  alignment: value
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: thumbDiameter,
                    height: thumbDiameter,
                    decoration: BoxDecoration(
                      color: thumbColor,
                      shape: BoxShape.circle,
                      // Optional shadow gives the thumb subtle depth
                      boxShadow: shadow,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
