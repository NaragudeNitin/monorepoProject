import 'package:flutter/material.dart';

/// A customizable tabbar widget that displays tabs in a horizontal layout
/// with rounded corners and customizable styling.
class FxTabBar extends StatefulWidget {
  /// List of tab labels
  final List<String> tabs;
  
  /// Currently selected tab index
  final int selectedIndex;
  
  /// Callback when a tab is selected
  final ValueChanged<int>? onTabSelected;
  
  /// Background color of the tabbar container
  final Color? backgroundColor;
  
  /// Background color of the selected tab
  final Color? selectedTabColor;
  
  /// Text color of the selected tab
  final Color? selectedTextColor;
  
  /// Text color of unselected tabs
  final Color? unselectedTextColor;
  
  /// Font weight of the selected tab
  final FontWeight? selectedFontWeight;
  
  /// Font weight of unselected tabs
  final FontWeight? unselectedFontWeight;
  
  /// Font style of the selected tab
  final FontStyle? selectedFontStyle;
  
  /// Font style of unselected tabs
  final FontStyle? unselectedFontStyle;
  
  /// Font size of the selected tab
  final double? selectedFontSize;
  
  /// Font size of unselected tabs
  final double? unselectedFontSize;
  
  /// Letter spacing of the selected tab
  final double? selectedLetterSpacing;
  
  /// Letter spacing of unselected tabs
  final double? unselectedLetterSpacing;
  
  /// Text decoration of the selected tab
  final TextDecoration? selectedTextDecoration;
  
  /// Text decoration of unselected tabs
  final TextDecoration? unselectedTextDecoration;
  
  /// Border radius of the tabbar container
  final double borderRadius;
  
  /// Border radius of individual tabs
  final double tabBorderRadius;
  
  /// Padding around the tabbar
  final EdgeInsets padding;
  
  /// Spacing between tabs
  final double tabSpacing;
  
  /// Height of the tabbar
  final double height;
  
  /// Whether to make tabs equal width
  final bool isEqualWidth;
  
  /// Custom tab builder for advanced customization
  final Widget Function(BuildContext context, int index, bool isSelected)? tabBuilder;

  const FxTabBar({
    super.key,
    required this.tabs,
    this.selectedIndex = 0,
    this.onTabSelected,
    this.backgroundColor,
    this.selectedTabColor,
    this.selectedTextColor,
    this.unselectedTextColor,
    this.selectedFontWeight,
    this.unselectedFontWeight,
    this.selectedFontStyle,
    this.unselectedFontStyle,
    this.selectedFontSize,
    this.unselectedFontSize,
    this.selectedLetterSpacing,
    this.unselectedLetterSpacing,
    this.selectedTextDecoration,
    this.unselectedTextDecoration,
    this.borderRadius = 12.0,
    this.tabBorderRadius = 8.0,
    this.padding = const EdgeInsets.all(8.0),
    this.tabSpacing = 4.0,
    this.height = 48.0,
    this.isEqualWidth = true,
    this.tabBuilder,
  });

  @override
  State<FxTabBar> createState() => _FxTabBarState();
}

class _FxTabBarState extends State<FxTabBar> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  @override
  void didUpdateWidget(FxTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != oldWidget.selectedIndex) {
      _selectedIndex = widget.selectedIndex;
    }
  }

  void _onTabTapped(int index) {
    if (index != _selectedIndex) {
      setState(() {
        _selectedIndex = index;
      });
      widget.onTabSelected?.call(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final defaultBackgroundColor = theme.colorScheme.surface;
    final defaultSelectedTabColor = theme.colorScheme.onSurface;
    final defaultSelectedTextColor = theme.colorScheme.surface;
    final defaultUnselectedTextColor = theme.colorScheme.onSurface.withValues(alpha: 0.6);

    return Container(
      height: widget.height,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? defaultBackgroundColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: widget.isEqualWidth
          ? Row(
              children: widget.tabs.asMap().entries.map((entry) {
                final index = entry.key;
                final tab = entry.value;
                final isSelected = index == _selectedIndex;

                if (widget.tabBuilder != null) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => _onTabTapped(index),
                      child: widget.tabBuilder!(context, index, isSelected),
                    ),
                  );
                }

                return Expanded(
                  child: _buildTab(
                    context,
                    tab,
                    index,
                    isSelected,
                    defaultSelectedTabColor,
                    defaultSelectedTextColor,
                    defaultUnselectedTextColor,
                  ),
                );
              }).toList(),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: widget.tabs.asMap().entries.map((entry) {
                final index = entry.key;
                final tab = entry.value;
                final isSelected = index == _selectedIndex;

                if (widget.tabBuilder != null) {
                  return GestureDetector(
                    onTap: () => _onTabTapped(index),
                    child: widget.tabBuilder!(context, index, isSelected),
                  );
                }

                return _buildTab(
                  context,
                  tab,
                  index,
                  isSelected,
                  defaultSelectedTabColor,
                  defaultSelectedTextColor,
                  defaultUnselectedTextColor,
                );
              }).toList(),
            ),
    );
  }

  Widget _buildTab(
    BuildContext context,
    String tab,
    int index,
    bool isSelected,
    Color defaultSelectedTabColor,
    Color defaultSelectedTextColor,
    Color defaultUnselectedTextColor,
  ) {
    return Container(
      margin: EdgeInsets.only(
        right: index < widget.tabs.length - 1 ? widget.tabSpacing : 0,
      ),
      child: GestureDetector(
        onTap: () => _onTabTapped(index),
        child: IntrinsicWidth(
          child: Container(
            height: widget.height - (widget.padding.vertical),
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            decoration: BoxDecoration(
              color: isSelected
                  ? (widget.selectedTabColor ?? defaultSelectedTabColor)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(widget.tabBorderRadius),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4.0,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Text(
                tab,
                style: TextStyle(
                  color: isSelected
                      ? (widget.selectedTextColor ?? defaultSelectedTextColor)
                      : (widget.unselectedTextColor ?? defaultUnselectedTextColor),
                  fontWeight: isSelected 
                      ? (widget.selectedFontWeight ?? FontWeight.w400)
                      : (widget.unselectedFontWeight ?? FontWeight.w400),
                  fontStyle: isSelected
                      ? (widget.selectedFontStyle ?? FontStyle.normal)
                      : (widget.unselectedFontStyle ?? FontStyle.normal),
                  fontSize: isSelected
                      ? (widget.selectedFontSize ?? 14.0)
                      : (widget.unselectedFontSize ?? 14.0),
                  letterSpacing: isSelected
                      ? (widget.selectedLetterSpacing ?? 0.0)
                      : (widget.unselectedLetterSpacing ?? 0.0),
                  decoration: isSelected
                      ? (widget.selectedTextDecoration ?? TextDecoration.none)
                      : (widget.unselectedTextDecoration ?? TextDecoration.none),
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A simplified version of FxTabBar with predefined styling
/// that matches the design shown in the image
class FxSimpleTabBar extends StatelessWidget {
  /// List of tab labels
  final List<String> tabs;
  
  /// Currently selected tab index
  final int selectedIndex;
  
  /// Callback when a tab is selected
  final ValueChanged<int>? onTabSelected;
  
  /// Custom font weight for selected tab
  final FontWeight? selectedFontWeight;
  
  /// Custom font weight for unselected tabs
  final FontWeight? unselectedFontWeight;
  
  /// Custom font style for selected tab
  final FontStyle? selectedFontStyle;
  
  /// Custom font style for unselected tabs
  final FontStyle? unselectedFontStyle;
  
  /// Custom font size for selected tab
  final double? selectedFontSize;
  
  /// Custom font size for unselected tabs
  final double? unselectedFontSize;
  
  /// Custom letter spacing for selected tab
  final double? selectedLetterSpacing;
  
  /// Custom letter spacing for unselected tabs
  final double? unselectedLetterSpacing;
  
  /// Custom text decoration for selected tab
  final TextDecoration? selectedTextDecoration;
  
  /// Custom text decoration for unselected tabs
  final TextDecoration? unselectedTextDecoration;

  const FxSimpleTabBar({
    super.key,
    required this.tabs,
    this.selectedIndex = 0,
    this.onTabSelected,
    this.selectedFontWeight,
    this.unselectedFontWeight,
    this.selectedFontStyle,
    this.unselectedFontStyle,
    this.selectedFontSize,
    this.unselectedFontSize,
    this.selectedLetterSpacing,
    this.unselectedLetterSpacing,
    this.selectedTextDecoration,
    this.unselectedTextDecoration,
  });

  @override
  Widget build(BuildContext context) {
    return FxTabBar(
      tabs: tabs,
      selectedIndex: selectedIndex,
      onTabSelected: onTabSelected,
      backgroundColor: const Color(0xFFF5F5F5), // Light grey background
      selectedTabColor: Colors.white,
      selectedTextColor: const Color(0xFF4C4C4C), // Dark grey text
      unselectedTextColor: const Color(0xFF9CA3AF), // Light grey text
      selectedFontWeight: selectedFontWeight,
      unselectedFontWeight: unselectedFontWeight,
      selectedFontStyle: selectedFontStyle,
      unselectedFontStyle: unselectedFontStyle,
      selectedFontSize: selectedFontSize,
      unselectedFontSize: unselectedFontSize,
      selectedLetterSpacing: selectedLetterSpacing,
      unselectedLetterSpacing: unselectedLetterSpacing,
      selectedTextDecoration: selectedTextDecoration,
      unselectedTextDecoration: unselectedTextDecoration,
      borderRadius: 12.0,
      tabBorderRadius: 8.0,
      padding: const EdgeInsets.all(8.0),
      tabSpacing: 4.0,
      height: 48.0,
      isEqualWidth: true,
    );
  }
}
