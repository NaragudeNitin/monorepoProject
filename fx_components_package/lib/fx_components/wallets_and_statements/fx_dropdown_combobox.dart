import 'package:flutter/material.dart';

class FxDropdownComboBox extends StatefulWidget {
  const FxDropdownComboBox({
    super.key,
    required this.label,
    required this.options,
    this.value,
    this.onChanged,
    this.labelTextStyle,
    this.dropdownTextStyle,
    this.balanceTextStyle,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.borderWidth,
    this.padding,
    this.iconSize,
    this.iconColor,
    this.dropdownIcon,
    this.dropdownHeight,
    this.dropdownWidth,
    this.dropdownBackgroundColor,
    this.dropdownBorderColor,
    this.dropdownBorderRadius,
    this.itemTextStyle,
    this.itemHeight,
    this.showSearch = true,
    this.searchHint,
    this.showBalance = true,
    this.balanceLabel,
    this.balanceValue,
    this.balanceAlignment,
    this.width,
  });

  /// Label text displayed above the dropdown
  final String label;

  /// List of dropdown options
  final List<FxDropdownOption> options;

  /// Currently selected value
  final FxDropdownOption? value;

  /// Callback when selection changes
  final Function(FxDropdownOption)? onChanged;

  /// Text style for the label
  final TextStyle? labelTextStyle;

  /// Text style for the dropdown text
  final TextStyle? dropdownTextStyle;

  /// Text style for the balance text
  final TextStyle? balanceTextStyle;

  /// Background color of the dropdown
  final Color? backgroundColor;

  /// Border color of the dropdown
  final Color? borderColor;

  /// Border radius of the dropdown
  final double? borderRadius;

  /// Border width of the dropdown
  final double? borderWidth;

  /// Padding inside the dropdown
  final EdgeInsets? padding;

  /// Size of the dropdown icon
  final double? iconSize;

  /// Color of the dropdown icon
  final Color? iconColor;

  /// Custom dropdown icon
  final IconData? dropdownIcon;

  /// Height of the dropdown menu
  final double? dropdownHeight;

  /// Width of the dropdown menu
  final double? dropdownWidth;

  /// Background color of the dropdown menu
  final Color? dropdownBackgroundColor;

  /// Border color of the dropdown menu
  final Color? dropdownBorderColor;

  /// Border radius of the dropdown menu
  final double? dropdownBorderRadius;

  /// Text style for dropdown items
  final TextStyle? itemTextStyle;

  /// Height of each dropdown item
  final double? itemHeight;

  /// Whether to show search in dropdown
  final bool showSearch;

  /// Hint text for search field
  final String? searchHint;

  /// Whether to show balance information
  final bool showBalance;

  /// Label for balance (e.g., "Balance :")
  final String? balanceLabel;

  /// Balance value to display
  final String? balanceValue;

  /// Alignment of balance text
  final TextAlign? balanceAlignment;

  /// Width of the dropdown widget
  final double? width;

  @override
  State<FxDropdownComboBox> createState() => _FxDropdownComboBoxState();
}

class _FxDropdownComboBoxState extends State<FxDropdownComboBox>
    with TickerProviderStateMixin {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();
  List<FxDropdownOption> _filteredOptions = [];

  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _filteredOptions = widget.options;
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeOutBack,
    ));
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _focusNode.dispose();
    _searchController.dispose();
    _removeOverlay();
    super.dispose();
  }

  void _createOverlay() {
    if (_overlayEntry != null) return;

    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: widget.dropdownWidth ?? size.width,
        left: widget.dropdownWidth != null
            ? offset.dx + (size.width - widget.dropdownWidth!) / 2
            : offset.dx,
        top: offset.dy + size.height + 4,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 4),
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Material(
                color: widget.dropdownBackgroundColor ?? Colors.white,
                elevation: 8,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    color: widget.dropdownBorderColor ?? Colors.grey.shade300,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(
                    widget.dropdownBorderRadius ?? 8.0,
                  ),
                ),
                child: Container(
                  constraints: BoxConstraints(
                    maxHeight: widget.dropdownHeight ?? 200.0,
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
                              prefixIcon: const Icon(Icons.search, size: 20),
                              isDense: true,
                            ),
                            onChanged: (value) {
                              setState(() {
                                _filteredOptions = widget.options
                                    .where((option) =>
                                        option.displayText
                                            .toLowerCase()
                                            .contains(value.toLowerCase()) ||
                                        option.accountNumber
                                            .toLowerCase()
                                            .contains(value.toLowerCase()))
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
                                height: widget.itemHeight ?? 56.0,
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
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            option.displayText,
                                            style: widget.itemTextStyle ??
                                                TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color: isSelected
                                                      ? Colors.blue.shade700
                                                      : Colors.black87,
                                                ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            option.accountNumber,
                                            style: widget.itemTextStyle ??
                                                TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.grey.shade600,
                                                ),
                                          ),
                                        ],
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
    );

    Overlay.of(context).insert(_overlayEntry!);
    _fadeController.forward();
    _scaleController.forward();
  }

  void _removeOverlay() {
    _fadeController.reverse().then((_) {
      _scaleController.reverse().then((_) {
        _overlayEntry?.remove();
        _overlayEntry = null;
        _searchController.clear();
        _filteredOptions = widget.options;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: SizedBox(
        width: widget.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          // Label
          Text(
            widget.label,
            style: widget.labelTextStyle ??
                TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade800,
                ),
          ),
          const SizedBox(height: 8),
          
          // Dropdown
          GestureDetector(
            onTap: () {
              if (_overlayEntry == null) {
                _createOverlay();
              } else {
                _removeOverlay();
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: widget.backgroundColor ?? Colors.white,
                borderRadius: BorderRadius.circular(
                  widget.borderRadius ?? 8.0,
                ),
                border: Border.all(
                  color: widget.borderColor ?? Colors.grey.shade300,
                  width: widget.borderWidth ?? 1.0,
                ),
              ),
              padding: widget.padding ?? const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.value?.displayText ?? 'Select an option',
                          style: widget.dropdownTextStyle ??
                              TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: widget.value != null
                                    ? Colors.black87
                                    : Colors.grey.shade600,
                              ),
                        ),
                        if (widget.value != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            widget.value!.accountNumber,
                            style: widget.dropdownTextStyle ??
                                TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey.shade600,
                                ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(
                    widget.dropdownIcon ?? Icons.keyboard_arrow_down,
                    size: widget.iconSize ?? 20.0,
                    color: widget.iconColor ?? Colors.grey.shade600,
                  ),
                ],
              ),
            ),
          ),
          
          // Balance display
          if (widget.showBalance) ...[
            const SizedBox(height: 8),
            Align(
              alignment: widget.balanceAlignment == TextAlign.right
                  ? Alignment.centerRight
                  : widget.balanceAlignment == TextAlign.center
                      ? Alignment.center
                      : Alignment.centerLeft,
              child: Text(
                '${widget.balanceLabel ?? "Balance"} : ${widget.balanceValue ?? "0.00 USD"}',
                style: widget.balanceTextStyle ??
                    TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey.shade800,
                    ),
              ),
            ),
          ],
        ],
        ),
      ),
    );
  }
}

// Dropdown option model
class FxDropdownOption {
  const FxDropdownOption({
    required this.accountNumber,
    required this.displayText,
    this.balance,
    this.bankName,
    this.additionalInfo,
  });

  /// Account number (e.g., "879991")
  final String accountNumber;

  /// Display text (e.g., "Arohan Financial")
  final String displayText;

  /// Account balance
  final String? balance;

  /// Bank or financial institution name
  final String? bankName;

  /// Additional information
  final String? additionalInfo;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FxDropdownOption &&
        other.accountNumber == accountNumber &&
        other.displayText == displayText;
  }

  @override
  int get hashCode => accountNumber.hashCode ^ displayText.hashCode;
}

// Preset styles for common use cases
class FxDropdownComboBoxPresets {
  static FxDropdownComboBox defaultStyle({
    required String label,
    required List<FxDropdownOption> options,
    FxDropdownOption? value,
    Function(FxDropdownOption)? onChanged,
    bool showBalance = true,
    String? balanceValue,
  }) {
    return FxDropdownComboBox(
      label: label,
      options: options,
      value: value,
      onChanged: onChanged,
      showBalance: showBalance,
      balanceValue: balanceValue,
      backgroundColor: Colors.white,
      borderColor: Colors.grey.shade300,
      borderRadius: 8.0,
      borderWidth: 1.0,
      padding: const EdgeInsets.all(16.0),
      iconSize: 20.0,
      iconColor: Colors.grey.shade600,
      dropdownHeight: 200.0,
      dropdownBackgroundColor: Colors.white,
      dropdownBorderColor: Colors.grey.shade300,
      dropdownBorderRadius: 8.0,
      itemHeight: 56.0,
      showSearch: true,
      searchHint: 'Search accounts...',
      balanceLabel: 'Balance',
      balanceAlignment: TextAlign.right,
    );
  }

  static FxDropdownComboBox compact({
    required String label,
    required List<FxDropdownOption> options,
    FxDropdownOption? value,
    Function(FxDropdownOption)? onChanged,
    bool showBalance = true,
    String? balanceValue,
  }) {
    return FxDropdownComboBox(
      label: label,
      options: options,
      value: value,
      onChanged: onChanged,
      showBalance: showBalance,
      balanceValue: balanceValue,
      backgroundColor: Colors.white,
      borderColor: Colors.grey.shade300,
      borderRadius: 6.0,
      borderWidth: 1.0,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
      iconSize: 18.0,
      iconColor: Colors.grey.shade600,
      dropdownHeight: 150.0,
      dropdownBackgroundColor: Colors.white,
      dropdownBorderColor: Colors.grey.shade300,
      dropdownBorderRadius: 6.0,
      itemHeight: 48.0,
      showSearch: false,
      balanceLabel: 'Balance',
      balanceAlignment: TextAlign.right,
      labelTextStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      dropdownTextStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      balanceTextStyle: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: Colors.grey,
      ),
    );
  }

  static FxDropdownComboBox large({
    required String label,
    required List<FxDropdownOption> options,
    FxDropdownOption? value,
    Function(FxDropdownOption)? onChanged,
    bool showBalance = true,
    String? balanceValue,
  }) {
    return FxDropdownComboBox(
      label: label,
      options: options,
      value: value,
      onChanged: onChanged,
      showBalance: showBalance,
      balanceValue: balanceValue,
      backgroundColor: Colors.white,
      borderColor: Colors.grey.shade300,
      borderRadius: 12.0,
      borderWidth: 1.5,
      padding: const EdgeInsets.all(20.0),
      iconSize: 24.0,
      iconColor: Colors.grey.shade600,
      dropdownHeight: 250.0,
      dropdownBackgroundColor: Colors.white,
      dropdownBorderColor: Colors.grey.shade300,
      dropdownBorderRadius: 12.0,
      itemHeight: 64.0,
      showSearch: true,
      searchHint: 'Search accounts...',
      balanceLabel: 'Balance',
      balanceAlignment: TextAlign.right,
      labelTextStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
      dropdownTextStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      balanceTextStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.grey,
      ),
    );
  }
}
