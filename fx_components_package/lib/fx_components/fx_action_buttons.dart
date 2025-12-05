import 'package:flutter/material.dart';
import 'package:fx_components/core/themes/app_text_theme.dart';

/// A customizable action button widget that displays two buttons (Cancel and Approve)
/// with hover effects, loading states, and flexible styling options.
///
/// This widget is commonly used in dialogs, forms, and confirmation screens
/// where user actions need to be clearly distinguished.
class FxActionButtons extends StatefulWidget {
  /// The text label displayed on the cancel button
  final String cancelLabel;

  /// The text label displayed on the approve button
  final String approveLabel;

  /// Custom text style for the cancel button text
  final TextStyle? cancelTextStyle;

  /// Custom text style for the approve button text
  final TextStyle? approveTextStyle;

  /// Callback function executed when the cancel button is tapped
  final void Function()? onCancel;

  /// Callback function executed when the approve button is tapped
  final void Function()? onApprove;

  /// Padding applied to the button content
  final EdgeInsetsGeometry? contentPadding;

  /// Border radius for both buttons
  final BorderRadius? borderRadius;

  /// Custom border for the cancel button
  final BoxBorder? cancelButtonBorder;

  /// Custom border for the approve button
  final BoxBorder? approveButtonBorder;

  /// Background color for the approve button when enabled
  final Color? approveButtonColor;

  /// Background color for the approve button when disabled
  final Color? disabledApproveButtonColor;

  /// Whether the buttons should expand to fill available space
  final bool isExpandible;

  /// Whether the approve button is in loading state
  final bool isLoading;

  /// Custom loading indicator widget (defaults to CircularProgressIndicator)
  final Widget? loadingIndicator;

  /// Maximum height constraint for the buttons
  final double maxHeight;

  /// Creates an FxActionButtons widget.
  ///
  /// The [cancelLabel] and [approveLabel] parameters define the button text.
  /// The [onCancel] and [onApprove] callbacks are executed when respective buttons are tapped.
  ///
  /// Example:
  /// ```dart
  /// FxActionButtons(
  ///   cancelLabel: 'Cancel',
  ///   approveLabel: 'Save',
  ///   onCancel: () => Navigator.pop(),
  ///   onApprove: () => _saveData(),
  ///   isLoading: _isSaving,
  /// )
  /// ```
  const FxActionButtons({
    super.key,
    this.onCancel,
    this.onApprove,
    this.cancelTextStyle,
    this.approveTextStyle,
    this.cancelLabel = 'Cancel',
    this.approveLabel = 'Approve',
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 6,
    ),
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.cancelButtonBorder,
    this.approveButtonBorder,
    this.approveButtonColor,
    this.disabledApproveButtonColor,
    this.isExpandible = false,
    this.isLoading = false,
    this.loadingIndicator,
    this.maxHeight = 40,
  });

  @override
  State<FxActionButtons> createState() => _FxActionButtonsState();
}

/// Private state class for FxActionButtons widget
class _FxActionButtonsState extends State<FxActionButtons> {
  /// Builds the action buttons widget with hover effects and interactive states
  @override
  Widget build(BuildContext context) {
    final borderR = widget.borderRadius ?? BorderRadius.all(Radius.circular(8));

    return Row(
      children: [
        Expanded(
          flex: widget.isExpandible ? 1 : 0,
          child: MouseRegion(
            onEnter: (_) {
              setState(() {
                _isCancelHovered = true;
              });
            },
            onExit: (_) {
              setState(() {
                _isCancelHovered = false;
              });
            },
            child: InkWell(
              borderRadius: borderR,
              onTap: widget.onCancel,
              child: Container(
                padding: widget.contentPadding,

                constraints: BoxConstraints(
                  minHeight: 20,
                  maxHeight: widget.maxHeight,
                  maxWidth: widget.isExpandible ? double.infinity : 140,
                ),
                decoration: BoxDecoration(
                  borderRadius: borderR,
                  border:
                      widget.cancelButtonBorder ??
                      Border.all(
                        color: Colors.grey.shade700,
                        width: 1,
                      ),
                  color: _isCancelHovered
                      ? Colors.grey.withOpacity(0.2)
                      : Colors.transparent,
                ),
                child: Text(
                  widget.cancelLabel,
                  textAlign: TextAlign.center,
                  style:
                      widget.cancelTextStyle ??
                      AppTextTheme.fallback().displayXs,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: widget.isExpandible ? 1 : 0,
          child: MouseRegion(
            onEnter: (_) {
              setState(() {
                _isApproveHovered = true;
              });
            },
            onExit: (_) {
              setState(() {
                _isApproveHovered = false;
              });
            },
            child: InkWell(
              borderRadius: borderR,
              onTap: widget.isLoading ? null : widget.onApprove,
              child: Container(
                padding: widget.contentPadding,
                constraints: BoxConstraints(
                  minHeight: 20,
                  maxHeight: widget.maxHeight,
                  maxWidth: widget.isExpandible
                      ? double.infinity
                      : (widget.isLoading ? 100 : 140),
                ),
                decoration: BoxDecoration(
                  borderRadius: borderR,
                  border: widget.approveButtonBorder,
                  color: widget.isLoading
                      ? (widget.disabledApproveButtonColor ??
                            (widget.approveButtonColor ??
                                    Colors.grey.shade700)
                                .withOpacity(0.5))
                      : _isApproveHovered
                      ? (widget.approveButtonColor ??
                                Colors.grey.shade700)
                            .withOpacity(0.8)
                      : widget.approveButtonColor ??
                            Colors.grey.shade700,
                ),
                child: widget.isLoading
                    ? Center(
                        child: SizedBox(
                          height: 28,
                          width: 28,
                          child:
                              widget.loadingIndicator ??
                              CircularProgressIndicator(
                                color: Theme.of(context).primaryColor,
                              ),
                        ),
                      )
                    : Text(
                        widget.approveLabel,
                        textAlign: TextAlign.center,
                        style:
                            widget.approveTextStyle ??
                            AppTextTheme.fallback().displayXs.copyWith(
                              color: Colors.white,
                            ),
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Tracks hover state for cancel button
  bool _isCancelHovered = false;

  /// Tracks hover state for approve button
  bool _isApproveHovered = false;
}
