part of fy_side_bar;

class FySideBarWidgets {
  static FySideBarAnimatedChild animatedTile({
    required Widget main,
    required Widget animatedWidget,
    double renderAfterPercentage = 0.8,
    EdgeInsets? padding,
    double spacing = 8,
    double? height,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.start,
  }) {
    return FySideBarAnimatedChild(
      padding: padding,
      builder: (isOpen, value, openStateWidth, closedStateWidth, _) {
        // double paddingValue = Animator.interpolate(value, 0, spacing);
        double opacityValue = Animator.interpolate(value, 0, 1);
        return Row(
          mainAxisAlignment: mainAxisAlignment,
          crossAxisAlignment: crossAxisAlignment,
          children: [
            main,
            if (isOpen && value > renderAfterPercentage)
              Opacity(
                opacity: opacityValue,
                child: Padding(
                  padding: EdgeInsets.only(left: spacing),
                  child: animatedWidget,
                ),
              ),
          ],
        );
      },
    );
  }

  static Widget animatedWidget({
    double spacing = 8,
    required Widget child,
    required double value,
  }) {
    // double paddingValue = Animator.interpolate(value, 0, spacing);
    double opacityValue = Animator.interpolate(value, 0, 1);
    return Opacity(
      opacity: opacityValue,
      child: Padding(
        padding: EdgeInsets.only(left: spacing),
        child: child,
      ),
    );
  }

  static FySideBarChild spacer({double height = 8, bool expand = false}) {
    return FySideBarChild(
      child: expand ? const Spacer() : SizedBox(height: height),
    );
  }

  static FySideBarChild divider({
    double height = 1,
    double thickness = 1,
    Color? color,
  }) {
    return FySideBarChild(
      child: Divider(
        height: height,
        thickness: thickness,
        color: color ?? Colors.transparent,
      ),
    );
  }

  //

  static Widget text(
    String text, {
    double? textScaleFactor,
    Color? color,
    double? fontSize,
    String? fontFamily,
    FontWeight? fontWeight,
    TextOverflow? textOverflow,
    TextAlign? textAlign,
    double? letterSpacing,
    int? maxLines,
  }) {
    return FxText(
      text,
      align: textAlign,
      maxLines: maxLines,
      color: color,
      size: fontSize,
      weight: fontWeight,
      style: TextStyle(
        letterSpacing: letterSpacing,
        fontFamily: fontFamily, // Use FontCore fonts from theme if fontFamily is null
        overflow: textOverflow ?? TextOverflow.ellipsis,
      ),
    );
  }

  static Widget container({
    Widget? child,
    double borderRadius = 0.0,
    Color? color,
    double? height,
    double? width,
    double padding = 0.0,
    double margin = 0.0,
    bool enableShadow = false,
    EdgeInsets? edgeInsets,
    List<BoxShadow>? boxShadow,
    Color? customShadowColor,
    EdgeInsets? customMargin,
    EdgeInsets? customPadding,
    Border? border,
    BoxConstraints? constraints,
  }) {
    return Container(
      height: height,
      width: width,
      constraints: constraints,
      padding: customPadding ?? EdgeInsets.all(padding),
      margin: customMargin ?? EdgeInsets.all(margin),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border,
        boxShadow: !enableShadow
            ? null
            : boxShadow ??
                  [
                    BoxShadow(
                      offset: const Offset(0.1, 0.1),
                      blurRadius: 12,
                      color:
                          customShadowColor ??
                          const Color.fromRGBO(0, 0, 0, 0.16),
                    ),
                  ],
      ),
      child: child,
    );
  }

  static Widget roundedButton({
    required Function() onPressed,
    required String buttonText,
    double? height,
    double? width,
    BuildContext? context,
    double? borderRadius,
    double? fontSize,
    FontWeight? fontWeight,
    double? elevation,
    Widget? child,
    bool enabled = true,
    // Color? color = CommonColors.primaryColor,
    Color? textColor,
    // Color? diabledColor = CommonColors.disabledButtonPrimaryColor,
    Color? diabledTextColor,
    BorderSide borderSide = BorderSide.none,
    String eventName = '',
    Map<String, dynamic>? parameters,
  }) {
    return SizedBox(
      height: height ?? 50,
      width:
          width ??
          (context != null ? MediaQuery.of(context).size.width * 0.8 : null),
      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          elevation: elevation ?? 0,
          // backgroundColor: color,
          foregroundColor: textColor,
          // disabledBackgroundColor: diabledColor,
          disabledForegroundColor: diabledTextColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 20.0),
            side: borderSide,
          ),
        ),
        child:
            child ??
            text(
              buttonText,
              color: textColor,
              fontSize: fontSize ?? 13,
              fontWeight: fontWeight ?? FontWeight.w500,
            ),
      ),
    );
  }

  static Widget roundedIconButton({
    required Function() onPressed,
    required String buttonText,
    required Widget icon,
    double? height,
    double? width,
    BuildContext? context,
    double? borderRadius,
    double? fontSize,
    FontWeight? fontWeight,
    double? elevation,
    Widget? child,
    bool enabled = true,
    // Color? color = CommonColors.primaryColor,
    Color? textColor,
    // Color? diabledColor = CommonColors.disabledButtonPrimaryColor,
    Color? diabledTextColor,
    BorderSide borderSide = BorderSide.none,
    String eventName = '',
    Map<String, dynamic>? parameters,
  }) {
    return SizedBox(
      height: height ?? 50,
      width:
          width ??
          (context != null ? MediaQuery.of(context).size.width * 0.8 : null),
      child: ElevatedButton.icon(
        icon: icon,
        onPressed: enabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          elevation: elevation ?? 0,
          // backgroundColor: color,
          foregroundColor: textColor,
          // disabledBackgroundColor: diabledColor,
          disabledForegroundColor: diabledTextColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 20.0),
            side: borderSide,
          ),
        ),
        label:
            child ??
            text(
              buttonText,
              color: textColor,
              fontSize: fontSize,
              fontWeight: fontWeight,
            ),
      ),
    );
  }
}

class Animator {
  /// provide a range of values from start to end
  ///
  /// when t = 0, returned value = start
  ///
  /// when t = 1, returned value = end
  static double interpolate(double t, double start, double end) =>
      ((1 - t) * start + t * end);
}

