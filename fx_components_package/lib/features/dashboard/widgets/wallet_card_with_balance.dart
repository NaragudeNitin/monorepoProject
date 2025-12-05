import 'package:flutter/material.dart';

/// A customizable wallet card widget that displays wallet information with balance.
///
/// This widget provides complete control over styling, spacing, and content display
/// through its parameters. Every visual aspect can be customized including colors,
/// text styles, spacing, shadows, and layout properties.
///
/// Example:
/// ```dart
/// WalletCardWithBalance(
///   wallet: myWallet,
///   isSelected: true,
///   onTap: () => print('Wallet tapped'),
///   backgroundColor: Colors.grey[100],
///   selectedBackgroundColor: Colors.blue[50],
///   borderColor: Colors.grey[300],
///   selectedBorderColor: Colors.blue,
///   flagTextStyle: TextStyle(fontSize: 18),
///   balanceTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
/// )
/// ```
class WalletCardWithBalance extends StatelessWidget {
  /// The wallet object containing id, flag, currency, and balance data
  final Wallet wallet;

  /// Whether this wallet card is currently selected
  final bool isSelected;

  /// Callback function triggered when the card is tapped
  final VoidCallback onTap;

  // ========== Container & Layout Properties ==========

  /// Background color of the card when not selected
  /// Default: Colors.white
  final Color? backgroundColor;

  /// Background color of the card when selected
  /// Default: Colors.white
  final Color? selectedBackgroundColor;

  /// Border color when not selected
  /// Default: Colors.grey[300]
  final Color? borderColor;

  /// Border color when selected
  /// Default: Colors.blue
  final Color? selectedBorderColor;

  /// Border width when not selected
  /// Default: 1
  final double? borderWidth;

  /// Border width when selected
  /// Default: 2
  final double? selectedBorderWidth;

  /// Border radius for rounded corners
  /// Default: 16
  final double? borderRadius;

  /// Inner padding of the card content
  /// Default: EdgeInsets.all(20)
  final EdgeInsets? contentPadding;

  /// Outer padding around the entire card
  /// Default: EdgeInsets.all(12)
  final EdgeInsets? cardPadding;

  /// Shadow color for the card elevation effect
  /// Default: Colors.black with 0.05 opacity
  final Color? shadowColor;

  /// Blur radius for the shadow effect
  /// Default: 10
  final double? shadowBlurRadius;

  /// Offset for the shadow (x, y)
  /// Default: Offset(0, 2)
  final Offset? shadowOffset;

  // ========== Text Style Properties ==========

  /// Text style for the flag emoji
  /// Default: TextStyle(fontSize: 14)
  final TextStyle? flagTextStyle;

  /// Text style for the currency code (e.g., "USD", "EUR")
  /// Default: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87)
  final TextStyle? currencyTextStyle;

  /// Text style for the balance amount
  /// Default: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87)
  final TextStyle? balanceTextStyle;

  /// Text style for the "Balance:" label text
  /// Default: Same as balanceTextStyle
  final TextStyle? balanceLabelTextStyle;

  /// Text style for the wallet ID
  /// Default: TextStyle(fontSize: 14, color: Colors.grey[600], fontWeight: FontWeight.w400)
  final TextStyle? idTextStyle;

  /// Text style for the "ID:" label text
  /// Default: Same as idTextStyle
  final TextStyle? idLabelTextStyle;

  // ========== Spacing Properties ==========

  /// Horizontal space between flag and currency text
  /// Default: 12
  final double? flagCurrencySpacing;

  /// Vertical space between flag/currency row and balance text
  /// Default: 8
  final double? verticalSpacing;

  /// Horizontal space between left column and ID text
  /// Default: 20
  final double? horizontalSpacing;

  // ========== Layout Alignment Properties ==========

  /// Cross axis alignment for the left column (flag, currency, balance)
  /// Default: CrossAxisAlignment.start
  final CrossAxisAlignment? leftColumnAlignment;

  /// Main axis alignment for the row containing left column and ID
  /// Default: MainAxisAlignment.spaceBetween
  final MainAxisAlignment? mainRowAlignment;

  /// Cross axis alignment for the main row
  /// Default: CrossAxisAlignment.start
  final CrossAxisAlignment? mainRowCrossAlignment;

  // ========== Content Properties ==========

  /// Prefix text before the balance amount (e.g., "Balance: ")
  /// Set to empty string or null to hide
  /// Default: "Balance: "
  final String? balancePrefix;

  /// Prefix text before the ID (e.g., "ID: ")
  /// Set to empty string or null to hide
  /// Default: "ID: "
  final String? idPrefix;

  /// Number of decimal places to show for the balance
  /// Default: 1
  final int? balanceDecimalPlaces;

  /// Whether to show the flag emoji
  /// Default: true
  final bool? showFlag;

  /// Whether to show the currency code
  /// Default: true
  final bool? showCurrency;

  /// Whether to show the balance
  /// Default: true
  final bool? showBalance;

  /// Whether to show the ID
  /// Default: true
  final bool? showId;

  /// Custom widget to display instead of the flag
  /// If provided, overrides the default flag text
  final Widget? customFlagWidget;

  /// Custom widget to display instead of the currency
  /// If provided, overrides the default currency text
  final Widget? customCurrencyWidget;

  /// Custom widget to display instead of the balance
  /// If provided, overrides the default balance text
  final Widget? customBalanceWidget;

  /// Custom widget to display instead of the ID
  /// If provided, overrides the default ID text
  final Widget? customIdWidget;

  /// Responsive breakpoint width for mobile detection
  /// Default: 500
  final double? mobileBreakpoint;

  const WalletCardWithBalance({
    super.key,
    required this.wallet,
    required this.isSelected,
    required this.onTap,
    this.backgroundColor,
    this.selectedBackgroundColor,
    this.borderColor,
    this.selectedBorderColor,
    this.borderWidth,
    this.selectedBorderWidth,
    this.borderRadius,
    this.contentPadding,
    this.cardPadding,
    this.shadowColor,
    this.shadowBlurRadius,
    this.shadowOffset,
    this.flagTextStyle,
    this.currencyTextStyle,
    this.balanceTextStyle,
    this.balanceLabelTextStyle,
    this.idTextStyle,
    this.idLabelTextStyle,
    this.flagCurrencySpacing,
    this.verticalSpacing,
    this.horizontalSpacing,
    this.leftColumnAlignment,
    this.mainRowAlignment,
    this.mainRowCrossAlignment,
    this.balancePrefix = 'Balance: ',
    this.idPrefix = 'ID: ',
    this.balanceDecimalPlaces,
    this.showFlag,
    this.showCurrency,
    this.showBalance,
    this.showId,
    this.customFlagWidget,
    this.customCurrencyWidget,
    this.customBalanceWidget,
    this.customIdWidget,
    this.mobileBreakpoint,
  });

  @override
  Widget build(BuildContext context) {
    // Apply defaults
    final bgColor = backgroundColor ?? Colors.white;
    final selectedBgColor = selectedBackgroundColor ?? Colors.white;
    final bColor = borderColor ?? Colors.grey[300]!;
    final selectedBColor = selectedBorderColor ?? Colors.blue;
    final bWidth = borderWidth ?? 1.0;
    final selectedBWidth = selectedBorderWidth ?? 2.0;
    final bRadius = borderRadius ?? 16.0;
    final cPadding = contentPadding ?? const EdgeInsets.all(20);
    final outerPadding = cardPadding ?? const EdgeInsets.all(12.0);
    final sColor = shadowColor ?? Colors.black.withOpacity(0.05);
    final sBlur = shadowBlurRadius ?? 10.0;
    final sOffset = shadowOffset ?? const Offset(0, 2);
    final flagCurrSpace = flagCurrencySpacing ?? 12.0;
    final vSpace = verticalSpacing ?? 8.0;
    final hSpace = horizontalSpacing ?? 20.0;
    final leftAlign = leftColumnAlignment ?? CrossAxisAlignment.start;
    final mainAlign = mainRowAlignment ?? MainAxisAlignment.spaceBetween;
    final crossAlign = mainRowCrossAlignment ?? CrossAxisAlignment.start;
    final decimals = balanceDecimalPlaces ?? 1;
    // final breakpoint = mobileBreakpoint ?? 500.0;
    final displayFlag = showFlag ?? true;
    final displayCurrency = showCurrency ?? true;
    final displayBalance = showBalance ?? true;
    final displayId = showId ?? true;

    // Default text styles
    final defaultFlagStyle = flagTextStyle ?? const TextStyle(fontSize: 14);
    final defaultCurrencyStyle =
        currencyTextStyle ??
        const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        );
    final defaultBalanceStyle =
        balanceTextStyle ??
        const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        );
    final defaultBalanceLabelStyle =
        balanceLabelTextStyle ?? defaultBalanceStyle;
    final defaultIdStyle =
        idTextStyle ??
        TextStyle(
          fontSize: 14,
          color: Colors.grey[600],
          fontWeight: FontWeight.w400,
        );
    final defaultIdLabelStyle = idLabelTextStyle ?? defaultIdStyle;

    return LayoutBuilder(
      builder: (context, cons) {
        // final isMobile = cons.maxWidth < breakpoint;

        return Padding(
          padding: outerPadding,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(bRadius),
              child: Container(
                padding: cPadding,
                decoration: BoxDecoration(
                  color: isSelected ? selectedBgColor : bgColor,
                  borderRadius: BorderRadius.circular(bRadius),
                  border: Border.all(
                    color: isSelected ? selectedBColor : bColor,
                    width: isSelected ? selectedBWidth : bWidth,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: sColor,
                      blurRadius: sBlur,
                      offset: sOffset,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: mainAlign,
                  crossAxisAlignment: crossAlign,
                  children: [
                    // Left column: Flag, Currency, Balance
                    Column(
                      crossAxisAlignment: leftAlign,
                      children: [
                        // Flag and Currency Row
                        if (displayFlag || displayCurrency)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Flag
                              if (displayFlag)
                                customFlagWidget ??
                                    Text(wallet.flag, style: defaultFlagStyle),
                              if (displayFlag && displayCurrency)
                                SizedBox(width: flagCurrSpace),
                              // Currency
                              if (displayCurrency)
                                customCurrencyWidget ??
                                    Text(
                                      wallet.currency,
                                      style: defaultCurrencyStyle,
                                    ),
                            ],
                          ),
                        if ((displayFlag || displayCurrency) && displayBalance)
                          SizedBox(height: vSpace),
                        // Balance
                        if (displayBalance)
                          customBalanceWidget ??
                              RichText(
                                text: TextSpan(
                                  children: [
                                    if (balancePrefix != null &&
                                        balancePrefix!.isNotEmpty)
                                      TextSpan(
                                        text: balancePrefix,
                                        style: defaultBalanceLabelStyle,
                                      ),
                                    TextSpan(
                                      text: wallet.balance.toStringAsFixed(
                                        decimals,
                                      ),
                                      style: defaultBalanceStyle,
                                    ),
                                  ],
                                ),
                              ),
                      ],
                    ),
                    SizedBox(width: hSpace),
                    // ID
                    if (displayId)
                      customIdWidget ??
                          RichText(
                            text: TextSpan(
                              children: [
                                if (idPrefix != null && idPrefix!.isNotEmpty)
                                  TextSpan(
                                    text: idPrefix,
                                    style: defaultIdLabelStyle,
                                  ),
                                TextSpan(
                                  text: wallet.id,
                                  style: defaultIdStyle,
                                ),
                              ],
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class Wallet {
  final String currency;
  final String flag;
  final double balance;
  final String id;

  Wallet({
    required this.currency,
    required this.flag,
    required this.balance,
    required this.id,
  });
}
