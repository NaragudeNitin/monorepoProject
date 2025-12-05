import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fx_components/core/themes/app_text_theme.dart';
import 'package:fx_components/fx_components/textfield_prefix_icon_widget.dart';

/// A highly configurable text input widget built on top of
/// [TextFormField].
///
/// FxTextField consolidates common text-entry requirements used across
/// forms: prefix/suffix icons, optional and mandatory label adornments,
/// validation, character counter toggling, custom borders, read-only
/// behavior, and prevention of leading spaces.
///
/// Example:
/// ```dart
/// FxTextField(
///   label: 'Email',
///   hint: 'name@example.com',
///   keyboardType: TextInputType.emailAddress,
///   prefixIcon: Icons.email,
///   isMandatory: true,
///   validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
/// )
/// ```
class FxTextField extends StatefulWidget {
  /// Label displayed above the input.
  final String? label, hint;

  /// Minimum and maximum visible lines for multi-line input.
  final int? minLine, maxLine, maxCharacter;

  /// Keyboard type, e.g. [TextInputType.text], [TextInputType.number].
  final TextInputType? keyboardType;

  /// Whether a leading whitespace character is allowed.
  /// If false (default), a formatter trims leading spaces while typing.
  final bool leadingSpaceForTextAllowed;

  /// Error text displayed below the field.
  final String? error;

  /// Optional static prefix string placed inside the field.
  final String? prefixText;

  /// Background fill color when [filled] is true.
  final Color? filledColor;

  /// Initial value when no [controller] is supplied.
  final String? initialValue;

  /// External controller to manage the input text.
  final TextEditingController? controller;

  /// Callback invoked on each text change.
  final void Function(String)? onChanged;

  /// Callback fired when the user completes editing (e.g., presses done).
  final VoidCallback? onEditingComplete;

  /// Custom widget to show as prefix icon; overrides [prefixIcon].
  final Widget? customPrefixIcon;

  /// Material suffix icon; ignored if [customSuffixIcon] is provided.
  final IconData? suffixIcon;

  /// Custom widget to show as suffix or [suffixIcon] depending on [isSuffixIcon].
  final Widget? customSuffixIcon;

  /// Validator used by [TextFormField]. Receives the trimmed value.
  final String? Function(String?)? validator;

  /// Called when the field is tapped.
  final void Function()? onTap;

  /// If true, the field is read-only.
  final bool readOnly;

  /// Text style for the label widget.
  final TextStyle? labelStyle;

  /// Action button on the soft keyboard.
  final TextInputAction? textInputAction;

  /// If true, the field requests focus when built.
  final bool autoFocus;

  /// Material prefix icon; ignored if [customPrefixIcon] is provided.
  final IconData? prefixIcon;

  /// If true shows the length counter; when false, hides it.
  final bool? showCounter;

  /// Optional focus node to control focus programmatically.
  final FocusNode? focusNode;

  /// Additional input formatters applied after the internal ones.
  final List<TextInputFormatter>? inputValidator;

  /// Text style for the hint.
  final TextStyle? hintTextStyle;

  /// Auto validation behavior for the form field.
  final AutovalidateMode autovalidateMode;

  /// Text style for the input value.
  final TextStyle? valueTextStyle;

  /// Draws a red asterisk after the label when true.
  final bool isMandatory;

  /// Color of the border when focused.
  final Color? focusedBorderColor;

  /// Width of the border when focused.
  final double? focusedBorderWidth;

  /// If true, the cursor is visible.
  final bool showCursor;

  /// Enables selection handles and long-press selection menu.
  final bool enableInteractiveSelection;

  /// Optional constraints for the custom prefix icon.
  final BoxConstraints? customPrefixIconConstraints;

  /// Optional constraints for the custom suffix icon.
  final BoxConstraints? customSuffixIconConstraints;

  /// Global enable/disable flag for the field.
  final bool isEnabled;

  /// Color applied to prefix/suffix icon widgets provided by this widget.
  final Color? iconColor;

  /// If true, [customSuffixIcon]/[suffixIcon] is attached as [suffixIcon];
  /// otherwise attached as [suffix].
  final bool isSuffixIcon;

  /// A widget displayed before the input (different from prefixIcon area).
  final Widget? prefix;

  /// Padding inside the input decoration.
  final EdgeInsetsGeometry? contentPadding;

  /// Allows supplying a border from theme to keep consistent styling.
  final InputBorder? themeBorder;

  /// Allows change cursor color
  final Color? cursorColor;

  /// Allows to change theme border color, but if theme border is
  final Color? themeBorderColor;

  final double? themeBorderWidth;

  /// Appends "(Optional)" to the label when true.
  final bool isOptional;
  const FxTextField({
    super.key,
    this.customSuffixIconConstraints,
    this.isEnabled = true,
    this.iconColor,
    this.controller,
    this.labelStyle,
    this.filledColor,
    this.maxCharacter,
    this.hint,
    this.label,
    this.minLine,
    this.textInputAction,
    this.prefixIcon,
    this.maxLine,
    this.valueTextStyle,
    this.keyboardType = TextInputType.text,
    this.error,
    this.onChanged,
    this.onEditingComplete,
    this.suffixIcon,
    this.customSuffixIcon,
    this.hintTextStyle,
    this.showCounter = false,
    this.validator,
    this.autoFocus = false,
    this.onTap,
    this.customPrefixIcon,
    this.leadingSpaceForTextAllowed = false,
    this.readOnly = false,
    this.initialValue,
    this.focusNode,
    this.showCursor = true,
    this.inputValidator,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.prefixText,
    this.focusedBorderColor,
    this.focusedBorderWidth,
    this.isMandatory = false,
    this.isSuffixIcon = false,
    this.enableInteractiveSelection = true,
    this.customPrefixIconConstraints,
    this.prefix,
    this.contentPadding,
    this.themeBorder,
    this.cursorColor,
    this.isOptional = false,
    this.themeBorderColor,
    this.themeBorderWidth,
  });

  @override
  State<FxTextField> createState() => _FxTextFieldState();
}

class _FxTextFieldState extends State<FxTextField> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTextTheme>();
    final themeBorder =
        widget.themeBorder ??
        OutlineInputBorder(
          borderSide: BorderSide(
            color: widget.themeBorderColor ?? Colors.grey.shade400,
            width: widget.themeBorderWidth ?? 1,
          ),
          borderRadius: BorderRadius.circular(8),
        );
    return TextFormField(
      // key: widget.key,
      enableInteractiveSelection: widget.enableInteractiveSelection,
      expands: false,
      focusNode: widget.focusNode,
      controller: widget.controller,
      initialValue: widget.initialValue,
      textInputAction: widget.textInputAction,
      readOnly: widget.readOnly,
      maxLength: widget.maxCharacter,
      showCursor: widget.showCursor,
      onEditingComplete: widget.onEditingComplete,
      enabled: widget.isEnabled,
      inputFormatters: getFormatters(),
      cursorColor: widget.cursorColor ?? Colors.grey.shade400,

      decoration: InputDecoration(
        isDense: true,
        counter: widget.showCounter == true ? null : const SizedBox.shrink(),
        fillColor: widget.isEnabled
            ? widget.filledColor ?? Colors.white
            : Colors.black12.withValues(alpha: 0.2),
        enabled: widget.isEnabled,
        hintText: widget.hint,
        errorText: widget.error,
        errorMaxLines: 2,
        filled: true,
        prefixText: widget.prefixText,
        // prefixStyle: TextStyles.bodytextStyleRegularxs,
        contentPadding:
            widget.contentPadding ??
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        prefixIconConstraints:
            widget.customPrefixIconConstraints ??
            const BoxConstraints(minWidth: 40, minHeight: 0, maxWidth: 120),
        suffixIconConstraints: widget.customSuffixIconConstraints,
        prefix: widget.prefix,
        prefixIcon:
            widget.customPrefixIcon ??
            (widget.prefixIcon == null
                ? null
                : TextFieldPrefixIconWidget(
                    iconData: widget.prefixIcon!,
                    iconColor: widget.iconColor,
                  )),
        hintStyle:
            widget.hintTextStyle ??
            theme?.textXs.copyWith(color: Colors.grey.shade400),
        label: RichText(
          text: TextSpan(
            style:
                widget.labelStyle ??
                theme?.textXs.copyWith(color: Colors.grey.shade900),

            children: [
              TextSpan(
                text: widget.label ?? '',
                // style: TextStyles.specialtextStyleRegular3xs.copyWith(
                //   color: theme.gray8,
                // ),
              ),
              if (widget.isMandatory)
                TextSpan(
                  text: '*',
                  style: TextStyle(
                    color: Colors.red.shade700, // You can customize this
                    fontWeight: FontWeight.bold, // Optional
                  ),
                ),
              if (widget.isOptional)
                TextSpan(
                  text: ' (Optional)',
                  // style: TextStyles.specialtextStyleMedium4xs.copyWith(
                  //   color: theme.gray7,
                  // ),
                ),
            ],
          ),
        ),
        suffix: !widget.isSuffixIcon
            ? widget.customSuffixIcon ??
                  (widget.suffixIcon == null
                      ? null
                      : TextFieldPrefixIconWidget(
                          iconData: widget.suffixIcon!,
                          iconColor: widget.iconColor,
                        ))
            : null,
        suffixIcon: widget.isSuffixIcon
            ? widget.customSuffixIcon ??
                  (widget.suffixIcon == null
                      ? null
                      : TextFieldPrefixIconWidget(
                          iconData: widget.suffixIcon!,
                          iconColor: widget.iconColor,
                        ))
            : null,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        alignLabelWithHint: false,
        enabledBorder: themeBorder,
        focusedBorder: themeBorder.copyWith(
          borderSide: themeBorder.borderSide.copyWith(
            color: widget.focusedBorderColor ?? themeBorder.borderSide.color,
            width: widget.focusedBorderWidth ?? themeBorder.borderSide.width,
          ),
        ),
        errorBorder: themeBorder.copyWith(
          borderSide: themeBorder.borderSide.copyWith(color: Colors.red),
        ),
        disabledBorder: themeBorder.copyWith(
          borderSide: themeBorder.borderSide.copyWith(
            color: Colors.grey.shade400,
          ),
        ),
        // counterStyle: TextStyles.bodytextStyleMedium2xs,
        border: themeBorder,
        // errorStyle: TextStyles.bodytextStyleRegular3xs.copyWith(
        //   fontWeight: FontWeight.w300,
        //   fontSize: 11,
        //   color: Colors.red,
        // ),
        focusedErrorBorder: themeBorder.copyWith(
          borderSide: themeBorder.borderSide.copyWith(
            color: Colors.red,
            width: themeBorder.borderSide.width + 0.5,
          ),
        ),
      ),
      // style: widget.valueTextStyle ?? TextStyles.bodytextStyleRegularxs,
      autofocus: widget.autoFocus,
      maxLines: widget.maxLine,

      keyboardType: widget.keyboardType,
      minLines: widget.minLine,
      autovalidateMode: widget.autovalidateMode,
      onChanged: widget.onChanged,
      validator: ((value) => widget.validator?.call(value?.trim())),
      onTap: widget.onTap,
    );
  }

  /// Returns the list of [TextInputFormatter]s used by this field.
  ///
  /// If [FxTextField.leadingSpaceForTextAllowed] is false, a formatter is
  /// added to prevent users from entering a leading space. Any custom
  /// [FxTextField.inputValidator] formatters are appended afterwards.
  List<TextInputFormatter> getFormatters() {
    return <TextInputFormatter>[
      if (!widget.leadingSpaceForTextAllowed) NoLeadingSpaceFormatter(),
      if (widget.inputValidator != null) ...widget.inputValidator!,
    ];
  }
}

/// Formatter that trims a newly introduced leading space so that input never
/// begins with a whitespace character. Does not modify subsequent spaces.
class NoLeadingSpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.startsWith(' ')) {
      final trimmedText = newValue.text.trimLeft();
      return TextEditingValue(
        text: trimmedText,
        selection: TextSelection.collapsed(offset: trimmedText.length),
      );
    }
    return newValue;
  }
}
