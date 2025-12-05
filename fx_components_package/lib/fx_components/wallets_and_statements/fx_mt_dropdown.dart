import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FxMTDropdown extends StatefulWidget {
  const FxMTDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    this.onChanged,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.padding,
    this.height,
    this.width,
    this.dropdownWidth,
    this.labelTextStyle,
    this.valueTextStyle,
    this.icon,
    this.iconData,
    this.iconSize,
    this.iconColor,
    this.svgAsset,
    this.imageAsset,
    this.iconType = FxMTDropdownIconType.chevronDown,
    this.showIcon = true,
    this.dropdownHeight = 200,
    this.dropdownBackgroundColor,
    this.dropdownBorderColor,
    this.dropdownBorderRadius,
    this.itemTextStyle,
    this.itemHeight = 48,
    this.showSearch = false,
    this.searchHint,
    this.hintText,
  });

  /// The label text (e.g., "Fynxt account:")
  final String label;

  /// The current selected value (e.g., "Yellowstone")
  final String value;

  /// List of options to display in the dropdown
  final List<String> options;

  /// Callback when an option is selected
  final Function(String)? onChanged;

  /// Background color of the container
  final Color? backgroundColor;

  /// Border color of the container
  final Color? borderColor;

  /// Border width of the container
  final double? borderWidth;

  /// Border radius of the container
  final double? borderRadius;

  /// Internal padding of the container
  final EdgeInsets? padding;

  /// Height of the container
  final double? height;

  /// Width of the container
  final double? width;

  /// Width of the dropdown (null means same as widget width)
  final double? dropdownWidth;

  /// Text style for the label text
  final TextStyle? labelTextStyle;

  /// Text style for the value text
  final TextStyle? valueTextStyle;

  /// Custom icon widget
  final Widget? icon;

  /// IconData for built-in icons
  final IconData? iconData;

  /// Size of the icon
  final double? iconSize;

  /// Color of the icon
  final Color? iconColor;

  /// SVG asset path for SVG icons
  final String? svgAsset;

  /// Image asset path for image icons
  final String? imageAsset;

  /// Type of icon to display
  final FxMTDropdownIconType iconType;

  /// Whether to show the icon
  final bool showIcon;

  /// Height of the dropdown list
  final double dropdownHeight;

  /// Background color of the dropdown
  final Color? dropdownBackgroundColor;

  /// Border color of the dropdown
  final Color? dropdownBorderColor;

  /// Border radius of the dropdown
  final double? dropdownBorderRadius;

  /// Text style for dropdown items
  final TextStyle? itemTextStyle;

  /// Height of each dropdown item
  final double itemHeight;

  /// Whether to show search functionality
  final bool showSearch;

  /// Hint text for search field
  final String? searchHint;

  /// Hint text to show when no value is selected
  final String? hintText;

  @override
  State<FxMTDropdown> createState() => _FxMTDropdownState();
}

class _FxMTDropdownState extends State<FxMTDropdown>
    with SingleTickerProviderStateMixin {
  bool _isOpen = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();
  List<String> _filteredOptions = [];

  @override
  void initState() {
    super.initState();
    _filteredOptions = widget.options;

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _focusNode.dispose();
    _searchController.dispose();
    _removeOverlay();
    super.dispose();
  }

  void _removeOverlay() {
    if (_animationController.isForwardOrCompleted) {
      _animationController.reverse().then((value) {
        _animationController.reset();
        _overlayEntry?.remove();
        _overlayEntry = null;
        _isOpen = false;
      });
    } else {
      _overlayEntry?.remove();
      _overlayEntry = null;
      _isOpen = false;
    }
  }

  void _createOverlay() {
    _removeOverlay();

    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);
    final navigatorBox =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final screenSize = navigatorBox.size;

    final spaceBelow = screenSize.height - offset.dy - size.height;
    final spaceAbove = offset.dy;

    final maxDropdownHeight = widget.dropdownHeight;
    final itemHeight = widget.itemHeight;
    final totalItems = _filteredOptions.length;
    final dropdownContentHeight =
        totalItems * itemHeight + (widget.showSearch ? 60 : 0);
    final computedDropdownHeight = dropdownContentHeight < maxDropdownHeight
        ? dropdownContentHeight
        : maxDropdownHeight;

    final showBelow =
        spaceBelow >= computedDropdownHeight || spaceBelow >= spaceAbove;

    _animationController.forward();

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _removeOverlay,
            ),
          ),
          Positioned(
            width: widget.dropdownWidth ?? widget.width ?? size.width,
            left: widget.dropdownWidth != null
                ? offset.dx + (size.width - widget.dropdownWidth!) / 2
                : offset.dx,
            top: showBelow
                ? offset.dy + size.height
                : offset.dy - computedDropdownHeight,
            child: CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: Offset(
                0,
                showBelow ? size.height : -computedDropdownHeight,
              ),
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Material(
                    color: widget.dropdownBackgroundColor ?? Colors.white,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color:
                            widget.dropdownBorderColor ?? Colors.grey.shade300,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(
                        widget.dropdownBorderRadius ?? 12.0,
                      ),
                    ),
                    child: Container(
                      constraints: BoxConstraints(
                        maxHeight: computedDropdownHeight,
                      ),
                      child: Column(
                        children: [
                          if (widget.showSearch) ...[
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: TextField(
                                controller: _searchController,
                                decoration: InputDecoration(
                                  hintText: widget.searchHint ?? 'Search...',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                    vertical: 8.0,
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.search,
                                    size: 20,
                                  ),
                                  isDense: true,
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    _filteredOptions = widget.options
                                        .where(
                                          (option) => option
                                              .toLowerCase()
                                              .contains(value.toLowerCase()),
                                        )
                                        .toList();
                                  });
                                  _overlayEntry?.markNeedsBuild();
                                },
                              ),
                            ),
                          ],
                          Expanded(
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: _filteredOptions.length,
                              itemBuilder: (context, index) {
                                final option = _filteredOptions[index];
                                final isSelected = option == widget.value;

                                return InkWell(
                                  onTap: () {
                                    widget.onChanged?.call(option);
                                    _removeOverlay();
                                  },
                                  child: Container(
                                    height: widget.itemHeight,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                      vertical: 8.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? Colors.blue.withOpacity(0.1)
                                          : Colors.transparent,
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Colors.grey.shade200,
                                          width: 0.5,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            option,
                                            style:
                                                widget.itemTextStyle ??
                                                TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: isSelected
                                                      ? FontWeight.w600
                                                      : FontWeight.w400,
                                                  color: isSelected
                                                      ? Colors.blue.shade700
                                                      : Colors.black87,
                                                ),
                                          ),
                                        ),
                                        if (isSelected)
                                          Icon(
                                            Icons.check,
                                            color: Colors.blue.shade700,
                                            size: 18,
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    _isOpen = true;
  }

  void _toggleOverlay() {
    if (_isOpen) {
      _removeOverlay();
    } else {
      _createOverlay();
    }
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: _toggleOverlay,
        child: Container(
          width: widget.width,
          height: widget.height,
          padding:
              widget.padding ??
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? Colors.white,
            border: Border.all(
              color: widget.borderColor ?? Colors.grey.shade300,
              width: widget.borderWidth ?? 1.0,
            ),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.label.isNotEmpty)
                      Text(
                        widget.label,
                        style:
                            widget.labelTextStyle ??
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    const SizedBox(height: 2),
                    Text(
                      widget.value.isNotEmpty
                          ? widget.value
                          : (widget.hintText ?? ''),
                      style: widget.value.isNotEmpty
                          ? (widget.valueTextStyle ??
                                const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ))
                          : (widget.valueTextStyle?.copyWith(
                                  color: const Color(0xFFB0B0B0),
                                  fontWeight: FontWeight.w400,
                                ) ??
                                const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFFB0B0B0),
                                  fontWeight: FontWeight.w400,
                                )),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (widget.showIcon) _buildIcon(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    final double iconSizeValue = widget.iconSize ?? 16.0;
    final Color iconColorValue = widget.iconColor ?? const Color(0xFF666666);

    // If custom icon is provided, use it
    if (widget.icon != null) {
      return widget.icon!;
    }

    // If SVG asset is provided, use it
    if (widget.svgAsset != null) {
      return SvgPicture.asset(
        widget.svgAsset!,
        width: iconSizeValue,
        height: iconSizeValue,
        colorFilter: ColorFilter.mode(iconColorValue, BlendMode.srcIn),
      );
    }

    // If image asset is provided, use it
    if (widget.imageAsset != null) {
      return Image.asset(
        widget.imageAsset!,
        width: iconSizeValue,
        height: iconSizeValue,
        color: iconColorValue,
        colorBlendMode: BlendMode.srcIn,
      );
    }

    // Use IconData if provided
    if (widget.iconData != null) {
      return Icon(widget.iconData, size: iconSizeValue, color: iconColorValue);
    }

    // Default icon based on iconType
    switch (widget.iconType) {
      case FxMTDropdownIconType.chevronDown:
        return Icon(
          Icons.keyboard_arrow_down,
          size: iconSizeValue,
          color: iconColorValue,
        );
      case FxMTDropdownIconType.chevronUp:
        return Icon(
          Icons.keyboard_arrow_up,
          size: iconSizeValue,
          color: iconColorValue,
        );
      case FxMTDropdownIconType.expandMore:
        return Icon(
          Icons.expand_more,
          size: iconSizeValue,
          color: iconColorValue,
        );
      case FxMTDropdownIconType.expandLess:
        return Icon(
          Icons.expand_less,
          size: iconSizeValue,
          color: iconColorValue,
        );
      case FxMTDropdownIconType.arrowDown:
        return Icon(
          Icons.arrow_drop_down,
          size: iconSizeValue,
          color: iconColorValue,
        );
      case FxMTDropdownIconType.arrowUp:
        return Icon(
          Icons.arrow_drop_up,
          size: iconSizeValue,
          color: iconColorValue,
        );
    }
  }
}

enum FxMTDropdownIconType {
  chevronDown,
  chevronUp,
  expandMore,
  expandLess,
  arrowDown,
  arrowUp,
}

// Predefined styles for common use cases
extension FxMTDropdownPresets on FxMTDropdown {
  /// Default style matching the design in the image
  static FxMTDropdown defaultStyle({
    required String label,
    required String value,
    required List<String> options,
    Function(String)? onChanged,
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    double? borderRadius,
    EdgeInsets? padding,
    double? height,
    double? width,
    double? dropdownWidth,
    TextStyle? labelTextStyle,
    TextStyle? valueTextStyle,
    Widget? icon,
    IconData? iconData,
    double? iconSize,
    Color? iconColor,
    String? svgAsset,
    String? imageAsset,
    FxMTDropdownIconType iconType = FxMTDropdownIconType.chevronDown,
    bool showIcon = true,
  }) {
    return FxMTDropdown(
      label: label,
      value: value,
      options: options,
      onChanged: onChanged,
      backgroundColor: backgroundColor ?? const Color(0xFFF5F5F5),
      borderColor: borderColor ?? const Color(0xFFE0E0E0),
      borderWidth: borderWidth ?? 1.0,
      borderRadius: borderRadius ?? 24.0,
      padding:
          padding ??
          const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      height: height ?? 48.0,
      width: width,
      dropdownWidth: dropdownWidth,
      labelTextStyle:
          labelTextStyle ??
          const TextStyle(
            color: Color(0xFF666666),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
      valueTextStyle:
          valueTextStyle ??
          const TextStyle(
            color: Color(0xFF999999),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
      icon: icon,
      iconData: iconData,
      iconSize: iconSize ?? 16.0,
      iconColor: iconColor ?? const Color(0xFF666666),
      svgAsset: svgAsset,
      imageAsset: imageAsset,
      iconType: iconType,
      showIcon: showIcon,
    );
  }

  /// Compact style for smaller spaces
  static FxMTDropdown compact({
    required String label,
    required String value,
    required List<String> options,
    Function(String)? onChanged,
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    double? borderRadius,
    EdgeInsets? padding,
    double? height,
    double? width,
    double? dropdownWidth,
    TextStyle? labelTextStyle,
    TextStyle? valueTextStyle,
    Widget? icon,
    IconData? iconData,
    double? iconSize,
    Color? iconColor,
    String? svgAsset,
    String? imageAsset,
    FxMTDropdownIconType iconType = FxMTDropdownIconType.chevronDown,
    bool showIcon = true,
  }) {
    return FxMTDropdown(
      label: label,
      value: value,
      options: options,
      onChanged: onChanged,
      backgroundColor: backgroundColor ?? const Color(0xFFF5F5F5),
      borderColor: borderColor ?? const Color(0xFFE0E0E0),
      borderWidth: borderWidth ?? 1.0,
      borderRadius: borderRadius ?? 16.0,
      padding:
          padding ??
          const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      height: height ?? 36.0,
      width: width,
      dropdownWidth: dropdownWidth,
      labelTextStyle:
          labelTextStyle ??
          const TextStyle(
            color: Color(0xFF666666),
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
      valueTextStyle:
          valueTextStyle ??
          const TextStyle(
            color: Color(0xFF999999),
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
      icon: icon,
      iconData: iconData,
      iconSize: iconSize ?? 14.0,
      iconColor: iconColor ?? const Color(0xFF666666),
      svgAsset: svgAsset,
      imageAsset: imageAsset,
      iconType: iconType,
      showIcon: showIcon,
    );
  }

  /// Large style for prominent display
  static FxMTDropdown large({
    required String label,
    required String value,
    required List<String> options,
    Function(String)? onChanged,
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    double? borderRadius,
    EdgeInsets? padding,
    double? height,
    double? width,
    double? dropdownWidth,
    TextStyle? labelTextStyle,
    TextStyle? valueTextStyle,
    Widget? icon,
    IconData? iconData,
    double? iconSize,
    Color? iconColor,
    String? svgAsset,
    String? imageAsset,
    FxMTDropdownIconType iconType = FxMTDropdownIconType.chevronDown,
    bool showIcon = true,
  }) {
    return FxMTDropdown(
      label: label,
      value: value,
      options: options,
      onChanged: onChanged,
      backgroundColor: backgroundColor ?? const Color(0xFFF5F5F5),
      borderColor: borderColor ?? const Color(0xFFE0E0E0),
      borderWidth: borderWidth ?? 1.0,
      borderRadius: borderRadius ?? 32.0,
      padding:
          padding ??
          const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      height: height ?? 64.0,
      width: width,
      dropdownWidth: dropdownWidth,
      labelTextStyle:
          labelTextStyle ??
          const TextStyle(
            color: Color(0xFF666666),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
      valueTextStyle:
          valueTextStyle ??
          const TextStyle(
            color: Color(0xFF999999),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
      icon: icon,
      iconData: iconData,
      iconSize: iconSize ?? 20.0,
      iconColor: iconColor ?? const Color(0xFF666666),
      svgAsset: svgAsset,
      imageAsset: imageAsset,
      iconType: iconType,
      showIcon: showIcon,
    );
  }
}
