import 'package:flutter/material.dart';
import 'package:fx_components/fx_components/wallets_and_statements/fx_outlined_button.dart';

class FxAccountTypeCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<String> features;
  final VoidCallback? onAddTap;
  final bool isSelected;

  // Customizable styling properties
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderWidth;
  final BorderRadius? borderRadius;
  final EdgeInsets? padding;
  final BoxConstraints? constraints;

  // Title styling
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  // Button styling
  final String? buttonText;
  final TextStyle? buttonTextStyle;
  final Color? buttonColor;
  final Color? buttonBorderColor;
  final IconData? buttonIcon;

  // Features styling
  final TextStyle? featureTextStyle;
  final Color? featureIconColor;
  final IconData? featureIcon;
  final double? featureIconSize;

  // Spacing
  final double? spacingAfterTitle;
  final double? spacingBeforeFeatures;
  final double? featureItemSpacing;

  const FxAccountTypeCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.features,
    this.onAddTap,
    this.isSelected = false,
    // Styling parameters
    this.backgroundColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.padding,
    this.constraints,
    this.titleStyle,
    this.subtitleStyle,
    this.buttonText,
    this.buttonTextStyle,
    this.buttonColor,
    this.buttonBorderColor,
    this.buttonIcon,
    this.featureTextStyle,
    this.featureIconColor,
    this.featureIcon,
    this.featureIconSize,
    this.spacingAfterTitle,
    this.spacingBeforeFeatures,
    this.featureItemSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints:
          constraints ??
          const BoxConstraints(minWidth: 160, maxWidth: 400, minHeight: 200),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        borderRadius: borderRadius ?? BorderRadius.circular(16),
        border: Border.all(
          color: borderColor ?? const Color(0xFFE9ECEF),
          width: borderWidth ?? 1,
        ),
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title and Min Deposit - more compact
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:
                      titleStyle ??
                      const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF212529),
                        height: 1.2,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: spacingAfterTitle ?? 1),
                Text(
                  subtitle ?? '0.0 minimum deposit',
                  style:
                      subtitleStyle ??
                      TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
              ],
            ),

            SizedBox(height: spacingBeforeFeatures ?? 10),

            // Add Button - more compact
            if (onAddTap != null)
              FxOutlinedButton(
                text: buttonText ?? 'Add account type',
                onPressed: onAddTap,
                width: double.infinity,
                prefixIcon: Icon(
                  buttonIcon ?? Icons.add,
                  size: 14,
                  color: buttonColor ?? const Color(0xFF0D6EFD),
                ),
                theme: FxOutlinedButtonTheme(
                  textStyle:
                      buttonTextStyle ??
                      const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.2,
                      ),
                  borderColor: buttonBorderColor ?? const Color(0xFF0D6EFD),
                  textColor: buttonColor ?? const Color(0xFF0D6EFD),
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  borderRadius: 6.0,
                  textAlign: MainAxisAlignment.center,
                ),
              ),

            const SizedBox(height: 16),
            _buildFeaturesList(),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesList() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Show all features with compact spacing
        ...List.generate(
          features.length * 2 - 1, // Account for dividers
          (index) {
            // If index is odd, return a divider
            if (index.isOdd) {
              return const Divider(
                // height: 2, // Reduced divider height
                thickness: 1,
                color: Color(0xFFE9ECEF),
              );
            }

            // If index is even, return a feature item
            final featureIndex = index ~/ 2;
            return Container(
              padding: EdgeInsets.only(
                bottom: featureItemSpacing ?? 2,
              ), // Minimal bottom padding
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 1.5,
                    ), // Adjusted for better alignment
                    child: Icon(
                      featureIcon ?? Icons.check_circle_outline_outlined,
                      size: featureIconSize ?? 12, // Smaller icon
                      color: featureIconColor ?? const Color(0xFF198754),
                    ),
                  ),
                  const SizedBox(width: 4), // Reduced spacing
                  Expanded(
                    child: Text(
                      features[featureIndex],
                      style:
                          featureTextStyle ??
                          const TextStyle(
                            fontSize: 11, // Slightly smaller text
                            color: Color(0xFF212529),
                            height: 1.2, // Tighter line height
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
