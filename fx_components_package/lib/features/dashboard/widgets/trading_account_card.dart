/* import 'package:flutter/material.dart';
import 'package:fynxt_components/core/themes/theme_handler.dart';
import 'package:fynxt_components/fx_components/fx_chip.dart';

class TradingAccountCard extends StatelessWidget {
  const TradingAccountCard({
    super.key,
    this.backgroundColor,
    this.elevation,
    this.borderRadiusGeometry,
    required this.accountTypes,
    this.dividerSpacing,
    this.dividerThickness,
    this.dividerColor,
    this.labelStyle,
    this.valueStyle,
    this.accountTypeTextStyle,
    this.isDividerVisible = true,
    this.margin,
  });

  final Color? backgroundColor;
  final double? elevation;
  final BorderRadiusGeometry? borderRadiusGeometry;
  final List<String> accountTypes;
  final double? dividerSpacing;
  final double? dividerThickness;
  final Color? dividerColor;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final TextStyle? accountTypeTextStyle;
  final bool isDividerVisible;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor ?? Colors.white,
      margin: margin ?? const EdgeInsets.all(4),

      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 400;
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Account selector chips
                Row(
                  children: List.generate(
                    accountTypes.length,
                    (index) => FxChip(
                      labelText: accountTypes[index],
                      labelTextStyle: accountTypeTextStyle,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(height: 1, color: Colors.grey),
                const SizedBox(height: 24),

                ///Change this code according to dynamic nature of the data
                // Account details
                _buildDetailRow('Balance', '€500', color: Colors.black),
                SizedBox(height: isWide ? 14 : 4),
                _buildDetailRow('Equity', '€190', color: Colors.black),
                SizedBox(height: isWide ? 14 : 4),
                _buildDetailRow('Used margin', '-', color: Colors.black),
                SizedBox(height: isWide ? 14 : 4),
                _buildDetailRow('Free margin', '-', color: Colors.black),
                SizedBox(height: isWide ? 14 : 4),
                _buildDetailRow('Realised PL', '€56', color: Colors.green),
                SizedBox(height: isWide ? 14 : 4),
                _buildDetailRow('Unrealised PL', '- €73', color: Colors.red),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {required Color color}) {
    return Column(
      children: [
        if (isDividerVisible) ...[
          Divider(
            color: dividerColor ?? Colors.grey.shade100,
          ),
          SizedBox(height: 10),
        ],
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style:
                  labelStyle ??
                  TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.normal,
                  ),
            ),
            Text(
              value,
              style:
                  valueStyle ??
                  TextStyle(
                    fontSize: 16,
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
 */

import 'package:flutter/material.dart';
import 'package:fx_components/fx_components/fx_chip.dart';

// NOTE: Replace 'FxChip' with a standard widget (e.g., Chip) if FxChip is not available.
// Assume TradingDetail is defined as above.

/// A customizable card widget designed to display key financial metrics and
/// account types for a trading account.
class TradingAccountCard extends StatelessWidget {
  /// Creates a TradingAccountCard widget.
  const TradingAccountCard({
    super.key,
    this.backgroundColor,
    this.elevation,
    this.borderRadiusGeometry,
    required this.accountTypes,
    required this.details,
    this.dividerSpacing,
    this.dividerThickness,
    this.dividerColor,
    this.labelStyle,
    this.valueStyle,
    this.accountTypeTextStyle,
    this.isDividerVisible = true,
  });

  /// The background color of the card. Defaults to white if null.
  final Color? backgroundColor;

  /// The z-coordinate at which to place the card, controlling the shadow size. Defaults to 2.
  final double? elevation;

  /// The border radius for the card's corners. Defaults to 12.
  final BorderRadiusGeometry? borderRadiusGeometry;

  /// A list of strings used as labels for the account type selector chips.
  final List<String> accountTypes;

  /// A list of [TradingDetail] objects containing the dynamic financial data for the rows.
  final List<TradingDetail> details;

  /// The height of the dividers between detail rows. (Used as height/padding).
  final double? dividerSpacing;

  /// The thickness of the dividers between detail rows.
  final double? dividerThickness;

  /// The color of the dividers between detail rows.
  final Color? dividerColor;

  /// [TextStyle] for the detail row labels (e.g., 'Balance').
  final TextStyle? labelStyle;

  /// [TextStyle] for the detail row values (e.g., '€500').
  final TextStyle? valueStyle;

  /// [TextStyle] for the account type chip labels.
  final TextStyle? accountTypeTextStyle;

  /// Controls the visibility of the internal dividers between detail rows.
  final bool isDividerVisible;

  @override
  Widget build(BuildContext context) {
    return Card(
      // Use constructor properties, falling back to sensible defaults.
      color: backgroundColor ?? Colors.white,
      margin: const EdgeInsets.all(16),
      elevation: elevation ?? 2,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadiusGeometry ?? BorderRadius.circular(12),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Determine if the screen is wide for responsive spacing.
          final isWide = constraints.maxWidth > 400;
          const double innerPadding = 20;

          return Padding(
            padding: const EdgeInsets.all(innerPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Account selector chips
                Wrap(
                  // Use Wrap for better overflow on narrow screens (mobile/web)
                  spacing: 8,
                  runSpacing: 4,
                  children: List.generate(
                    accountTypes.length,
                    // FxChip widget is used here
                    (index) => FxChip(
                      labelText: accountTypes[index],
                      labelTextStyle: accountTypeTextStyle,
                    ),
                  ),
                ),

                const SizedBox(height: 24),
                // Main visual divider below the chips
                Divider(
                  height: 1,
                  color: Theme.of(context).dividerColor.withOpacity(0.5),
                ),
                const SizedBox(height: 24),

                // Account details - Dynamically generated from the 'details' list.
                ...List.generate(details.length, (index) {
                  final detail = details[index];

                  // Conditionally add vertical padding after each row, except the last one.
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index == details.length - 1
                          ? 0
                          : isWide
                          ? 16
                          : 8,
                    ),
                    child: _buildDetailRow(
                      context,
                      detail.label,
                      detail.value,
                      // Use provided color, or default to black
                      color: detail.valueColor ?? Colors.black,
                      // Only add an internal divider if visible AND not the first row
                      useDivider: isDividerVisible && index > 0,
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Helper widget to build a single row displaying a label and a value.
  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value, {
    required Color color,
    required bool useDivider,
  }) {
    // Default style for the label text. Using Theme.of(context) for compatibility.
    final defaultLabelColor =
        Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6) ??
        Colors.grey.shade600;

    return Column(
      // Ensure the column is tightly wrapped around the content.
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Internal horizontal divider (only visible if requested and not the first row).
        if (useDivider) ...[
          Divider(
            height: dividerSpacing ?? 10,
            thickness: dividerThickness ?? 0.5,
            // Fallback color for the detail row divider.
            color: dividerColor ?? Colors.grey.shade300,
          ),
          SizedBox(height: 10),
        ],
        // The main content row.
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left side: Label (e.g., Balance)
            Text(
              label,
              style:
                  labelStyle ??
                  TextStyle(
                    fontSize: 16,
                    color: defaultLabelColor,
                    fontWeight: FontWeight.normal,
                  ),
            ),
            // Right side: Value (e.g., €500)
            Text(
              value,
              style:
                  valueStyle ??
                  TextStyle(
                    fontSize: 16,
                    color: color, // Dynamic color from data
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

class TradingDetail {
  const TradingDetail({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color?
  valueColor; // Optional color for the value text (e.g., green for profit, red for loss)
}
