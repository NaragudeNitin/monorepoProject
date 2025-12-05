import 'package:flutter/material.dart';
import 'package:fx_components/core/themes/app_text_theme.dart';
import 'package:fx_components/fx_components/textfield_prefix_icon_widget.dart';

/// PortfolioSummeryCard Widget
///
/// Displays a portfolio summary card with amount, currency symbol, summary type, and optional percentage change.
///
/// Parameters:
/// - [amount] (String, required): The main amount to display (e.g., '12,345').
/// - [currencySymbol] (String, required): Currency symbol to prefix the amount (e.g., '$', '₹').
/// - [summeryType] (String, required): The summary type label (e.g., 'Total Portfolio').
/// - [iconUrl] (String?): Optional. URL or asset path for a custom icon. If null, uses up/down arrow based on percentageChange.
/// - [percentageChange] (String?): Optional. Percentage change string (e.g., '+5%', '-2%'). Determines icon and color.
/// - [backgroundColor] (Color?): Optional. Card background color. Defaults to theme's neutralGray300.
/// - [amountColor] (Color?): Optional. Color for the amount text. Defaults to theme's neutralGray700.
/// - [iconColor] (Color?): Optional. Color for the icon. Defaults to green/red based on percentageChange.
/// - [amountTextStyle] (TextStyle?): Optional. Custom text style for the amount.
/// - [percentageTextStyle] (TextStyle?): Optional. Custom text style for the percentage change.
/// - [summeryTypeTextStyle] (TextStyle?): Optional. Custom text style for the summary type.
/// - [borderRadius] (BorderRadiusGeometry?): Optional. Custom border radius for the card. Defaults to 12 circular.
/// - [padding] (EdgeInsetsGeometry?): Optional. Custom padding for the card. Defaults to 16 all sides.
///
/// Example usage:
/// ```dart
/// PortfolioSummeryCard(
///   amount: '12,345',
///   currencySymbol: '\$',
///   summeryType: 'Total Portfolio',
///   percentageChange: '+5%',
///   iconUrl: null,
///   backgroundColor: Colors.white,
///   amountColor: Colors.black,
///   iconColor: Colors.green,
///   amountTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
///   percentageTextStyle: TextStyle(fontSize: 12, color: Colors.green),
///   summeryTypeTextStyle: TextStyle(fontSize: 14, color: Colors.grey),
///   borderRadius: BorderRadius.circular(16),
///   padding: EdgeInsets.all(20),
/// )
/// ```

/// A card widget to display portfolio summary data with dynamic styling.
///
/// The `PortfolioSummeryCard` displays an amount with a currency symbol, a summary type,
/// and optionally a percentage change with an icon (upward or downward). Colors for the
/// amount and percentage can be customized, or dynamically derived from the change value.
///
/// Example usage:
/// ```dart
/// PortfolioSummeryCard(
///   amount: '12,345',
///   currencySymbol: '\$',
///   summeryType: 'Total Portfolio',
///   percentageChange: '+5%',
///   iconUrl: null,
/// );
/// ```
class PortfolioSummeryCard extends StatelessWidget {
  const PortfolioSummeryCard({
    super.key,
    required this.amount,
    required this.currencySymbol,
    required this.summeryType,
    this.iconUrl,
    this.percentageChange,
    this.backgroundColor,
    this.amountColor,
    this.iconColor,
    this.amountTextStyle,
    this.percentageTextStyle,
    this.summeryTypeTextStyle,
    this.borderRadius,
    this.padding,
  });

  final String amount;
  final String currencySymbol;
  final String summeryType;
  final String? iconUrl;
  final String? percentageChange;
  final Color? backgroundColor;
  final Color? amountColor;
  final Color? iconColor;
  final TextStyle? amountTextStyle;
  final TextStyle? percentageTextStyle;
  final TextStyle? summeryTypeTextStyle;
  final BorderRadiusGeometry? borderRadius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final bool isPositive =
        percentageChange != null && percentageChange!.startsWith('+');
    final Color changeColor = isPositive
        ? Colors.green.shade400
        : Colors.red.shade400;
    final IconData changeIcon = isPositive
        ? Icons.arrow_upward
        : Icons.arrow_downward;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.grey.shade300,
        borderRadius: borderRadius ?? BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '$currencySymbol$amount',
                style:
                    amountTextStyle ??
                    AppTextTheme.fallback().textL.copyWith(
                      color:
                          amountColor ??
                          Colors.grey.shade700,
                    ),
              ),
              if (percentageChange != null)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 24),
                    if (iconUrl != null || percentageChange != null)
                      TextFieldPrefixIconWidget(
                        url: iconUrl,
                        iconData: iconUrl != null ? null : changeIcon,
                        iconColor: iconColor ?? changeColor,
                        iconSize: 16,
                      ),
                    const SizedBox(width: 2),
                    Text(
                      percentageChange!,
                      style:
                          percentageTextStyle ??
                          AppTextTheme.fallback().textXs.copyWith(
                            color: changeColor,
                          ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            summeryType,
            style:
                summeryTypeTextStyle ??
                AppTextTheme.fallback().textXs.copyWith(
                  color: Colors.grey.shade500,
                ),
          ),
        ],
      ),
    );
  }
}
