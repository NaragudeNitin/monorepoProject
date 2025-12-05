import 'package:flutter/material.dart';

class FxOverview extends StatelessWidget {
  /// List of sections, each section contains rows of [label, value, color?]
  final List<List<Map<String, dynamic>>> sections;

  /// Optional title for the overview
  final String? title;

  /// Background color of each card
  final Color cardBackgroundColor;

  /// Border radius of each card
  late final BorderRadius cardBorderRadius;

  /// Padding inside each card
  late final EdgeInsetsGeometry cardPadding;

  /// Gap between cards
  final double cardGap;

  /// Shadow for each card
  late final List<BoxShadow>? cardShadow;

  /// Border for each card
  final Border? cardBorder;

  /// Label text style
  late final TextStyle labelStyle;

  /// Value text style (default)
  late final TextStyle valueStyle;

  /// Divider color between rows
  final Color dividerColor;

  /// Divider thickness
  final double dividerThickness;

  /// Vertical padding for each row
  final double rowVerticalPadding;

  FxOverview({
    Key? key,
    required this.sections,
    this.title,
    this.cardBackgroundColor = Colors.white,
    BorderRadius? cardBorderRadius,
    EdgeInsetsGeometry? cardPadding,
    this.cardGap = 12.0,
    List<BoxShadow>? cardShadow,
    this.cardBorder,
    TextStyle? labelStyle,
    TextStyle? valueStyle,
    this.dividerColor = const Color(0xFFF3F4F6),
    this.dividerThickness = 1.0,
    this.rowVerticalPadding = 8.0,
  }) : super(key: key) {
    // Rounded corners keep sections  without elevation
    this.cardBorderRadius =
        cardBorderRadius ?? const BorderRadius.all(Radius.circular(12));

    //  inner spacing around the rows
    this.cardPadding = cardPadding ?? const EdgeInsets.all(16);

    // Flat look by default (no shadows) to match the plain over background style
    this.cardShadow = cardShadow ?? const [];

    this.labelStyle =
        labelStyle ?? const TextStyle(fontSize: 14, color: Color(0xFF6B7280));

    // Slightly bolder value style for emphasis
    this.valueStyle =
        valueStyle ??
        const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xFF111827),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title!,
            // Use theme title style so it blends with surrounding screens
            style:
                Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ) ??
                const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
        ],
        ...sections.asMap().entries.map((entry) {
          int index = entry.key;
          List<Map<String, dynamic>> sectionRows = entry.value;
          bool isLast = index == sections.length - 1;

          // Each section is a separate flat card with a full gap in between
          return Container(
            margin: EdgeInsets.only(bottom: isLast ? 0 : cardGap),
            padding: cardPadding,
            decoration: BoxDecoration(
              color: cardBackgroundColor,
              borderRadius: cardBorderRadius,
              // Keep shadow customizable but default to none
              boxShadow: cardShadow,
              border: cardBorder,
            ),
            child: Column(children: _buildRowsWithDividers(sectionRows)),
          );
        }),
      ],
    );
  }

  List<Widget> _buildRowsWithDividers(List<Map<String, dynamic>> rows) {
    List<Widget> widgets = [];
    for (int i = 0; i < rows.length; i++) {
      widgets.add(_buildRow(rows[i]));
      if (i < rows.length - 1) {
        widgets.add(
          Divider(
            height: dividerThickness,
            thickness: dividerThickness,
            color: dividerColor,
          ),
        );
      }
    }
    return widgets;
  }

  Widget _buildRow(Map<String, dynamic> row) {
    String label = row['label'] ?? '';
    String value = row['value'] ?? '-';
    Color? color = row['color'];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: rowVerticalPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: labelStyle),
          Text(
            value,
            style: valueStyle.copyWith(color: color ?? valueStyle.color),
          ),
        ],
      ),
    );
  }
}
