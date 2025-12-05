import 'package:flutter/material.dart';

/// A customizable widget that displays a title with payment method images below it.
/// 
/// This widget supports:
/// - 1 to 5 payment method images
/// - Customizable text styling (color, weight, style)
/// - Customizable border radius
/// - Consistent image area size regardless of image count
/// - Right spacing for consistent layout
/// - Border color change on tap
class FxPaymentMethodWidget extends StatefulWidget {
  /// The title text to display at the top
  final String title;
  
  /// List of payment method images (1-5 images)
  final List<Widget> paymentImages;
  
  /// Custom text style for the title
  final TextStyle? titleStyle;
  
  /// Border radius for the main container
  final double borderRadius;
  
  /// Background color of the main container
  final Color? backgroundColor;
  
  /// Border color of the main container
  final Color? borderColor;
  
  /// Border width of the main container
  final double borderWidth;
  
  /// Border color when tapped/pressed
  final Color? pressedBorderColor;
  
  /// Padding around the content
  final EdgeInsetsGeometry padding;
  
  /// Margin around the widget
  final EdgeInsetsGeometry? margin;
  
  /// Width of the widget (optional)
  final double? width;
  
  /// Height of the widget (optional)
  final double? height;
  
  /// Callback when the widget is tapped
  final VoidCallback? onTap;
  
  /// Shadow for the container
  final List<BoxShadow>? boxShadow;
  
  /// Whether to show right spacing
  final bool showRightSpacing;
  
  /// Width of the main image region (defaults to responsive)
  final double? imageRegionWidth;
  
  /// Whether to make the widget fully responsive
  final bool isResponsive;
  
  /// Whether the widget is currently selected
  final bool isSelected;
  
  /// Callback when selection state changes
  final ValueChanged<bool>? onSelectionChanged;
  
  /// Fixed height for image cards (applies to all cards)
  final double? imageCardHeight;
  
  /// Top padding of the container
  final double? topPadding;
  
  /// Bottom padding of the container
  final double? bottomPadding;
  
  /// Left padding of the container
  final double? leftPadding;
  
  /// Right padding of the container
  final double? rightPadding;
  
  /// Spacing between title and image cards
  final double? titleImageSpacing;

  const FxPaymentMethodWidget({
    super.key,
    required this.title,
    required this.paymentImages,
    this.titleStyle,
    this.borderRadius = 12.0,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth = 1.0,
    this.pressedBorderColor,
    this.padding = const EdgeInsets.all(8.0),
    this.margin,
    this.width,
    this.height,
    this.onTap,
    this.boxShadow,
    this.showRightSpacing = true,
    this.imageRegionWidth,
    this.isResponsive = true,
    this.isSelected = false,
    this.onSelectionChanged,
    this.imageCardHeight,
    this.topPadding,
    this.bottomPadding,
    this.leftPadding,
    this.rightPadding,
    this.titleImageSpacing,
  }) : assert(paymentImages.length >= 1 && paymentImages.length <= 5,
         'Payment images must be between 1 and 5');

  @override
  State<FxPaymentMethodWidget> createState() => _FxPaymentMethodWidgetState();
}

class _FxPaymentMethodWidgetState extends State<FxPaymentMethodWidget> {
  late bool _isSelected;

  @override
  void initState() {
    super.initState();
    _isSelected = widget.isSelected;
  }

  @override
  void didUpdateWidget(FxPaymentMethodWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isSelected != widget.isSelected) {
      _isSelected = widget.isSelected;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Default title style
    final defaultTitleStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
      color: theme.colorScheme.onSurface,
    );
    
    final effectiveTitleStyle = widget.titleStyle ?? defaultTitleStyle;

    // Determine border color based on selected state
    final currentBorderColor = _isSelected 
        ? (widget.pressedBorderColor ?? widget.borderColor ?? Colors.blue)
        : (widget.borderColor ?? Colors.grey.withOpacity(0.3));

    // Calculate responsive dimensions
    final double responsiveWidth = widget.isResponsive 
        ? (screenWidth * 0.9).clamp(200.0, 400.0) // 90% of screen width, clamped between 200-400px
        : (widget.width ?? 300.0);
    
    final double responsiveImageRegionWidth = widget.imageRegionWidth ?? 
        (responsiveWidth * 0.7).clamp(150.0, 300.0); // 70% of widget width for image region

    // Calculate custom padding if individual values are provided
    final EdgeInsetsGeometry effectivePadding = widget.topPadding != null || 
        widget.bottomPadding != null || 
        widget.leftPadding != null || 
        widget.rightPadding != null
        ? EdgeInsets.only(
            top: widget.topPadding ?? 8.0,
            bottom: widget.bottomPadding ?? 8.0,
            left: widget.leftPadding ?? 8.0,
            right: widget.rightPadding ?? 8.0,
          )
        : widget.padding;

    // Calculate dynamic height based on spacing
    final double calculatedHeight = _calculateDynamicHeight(effectivePadding);

    Widget content = Container(
      width: responsiveWidth,
      height: widget.height ?? calculatedHeight, // Use calculated height or custom height
      margin: widget.margin,
      padding: effectivePadding,
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: currentBorderColor,
          width: widget.borderWidth,
        ),
        // Remove boxShadow - no shadow
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // Allow column to size itself
        children: [
          // Title
          Text(
            widget.title,
            style: effectiveTitleStyle,
          ),
          // Spacing between title and image cards
          if (widget.titleImageSpacing != null && widget.titleImageSpacing! > 0)
            SizedBox(height: widget.titleImageSpacing!),
          // Payment images row with responsive spacing
          Row(
            children: [
              // Left side content - payment images with responsive width
              SizedBox(
                width: responsiveImageRegionWidth,
                child: _buildPaymentImagesRow(responsiveImageRegionWidth),
              ),
              // Flexible spacing on the right
              if (widget.showRightSpacing) ...[
                const Spacer(),
              ],
            ],
          ),
        ],
      ),
    );

    if (widget.onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            setState(() {
              _isSelected = !_isSelected; // Toggle selection state
            });
            // Notify parent of selection change
            widget.onSelectionChanged?.call(_isSelected);
            widget.onTap!();
          },
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: content,
        ),
      );
    }

    return content;
  }

  /// Calculate dynamic height based on padding and spacing
  double _calculateDynamicHeight(EdgeInsetsGeometry padding) {
    final EdgeInsetsGeometry effectivePadding = padding;
    final double topPadding = effectivePadding.resolve(TextDirection.ltr).top;
    final double bottomPadding = effectivePadding.resolve(TextDirection.ltr).bottom;
    
    // Use actual image card height
    final double imageCardHeight = widget.imageCardHeight ?? 40.0;
    
    // Calculate title height based on text style
    final double titleHeight = _calculateTitleHeight();
    
    // Add spacing between title and images
    final double titleImageSpacing = widget.titleImageSpacing ?? 0.0;
    
    // Add extra buffer for safe rendering and borders
    final double bufferHeight = 12.0;
    
    // Calculate total height with buffer
    final double totalHeight = topPadding + 
                               titleHeight + 
                               titleImageSpacing + 
                               imageCardHeight + 
                               bottomPadding +
                               bufferHeight;
    
    // Ensure minimum height
    return totalHeight.clamp(60.0, double.infinity);
  }

  /// Calculate title height based on text style
  double _calculateTitleHeight() {
    // Get the effective text style
    final TextStyle? titleStyle = widget.titleStyle;
    final double fontSize = titleStyle?.fontSize ?? 16.0;
    final FontWeight fontWeight = titleStyle?.fontWeight ?? FontWeight.w600;
    
    // Calculate height based on font size and weight
    final double baseHeight = fontSize * 1.2; // Line height multiplier
    final double weightAdjustment = fontWeight == FontWeight.bold ? 2.0 : 0.0;
    
    return baseHeight + weightAdjustment;
  }

  Widget _buildPaymentImagesRow(double imageRegionWidth) {
    final double imageRowHeight = widget.imageCardHeight ?? 40.0; // Use provided height or default 40px
    
    return SizedBox(
      height: imageRowHeight, // Fixed height for consistent image area
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: _buildPaymentImageButtons(imageRegionWidth, imageRowHeight),
      ),
    );
  }

  List<Widget> _buildPaymentImageButtons(double imageRegionWidth, double imageRowHeight) {
    final int imageCount = widget.paymentImages.length;
    final double availableWidth = imageRegionWidth;
    final double marginBetweenContainers = (availableWidth * 0.02).clamp(2.0, 8.0); // Responsive margin
    
    // Calculate total spacing needed between containers
    final double totalSpacing = (imageCount - 1) * marginBetweenContainers;
    
    // Calculate available width for containers (after subtracting spacing)
    final double availableForContainers = availableWidth - totalSpacing;
    
    // Calculate exact container width
    final double containerWidth = availableForContainers / imageCount;
    
    // Use the fixed height for all containers
    final double containerHeight = imageRowHeight;
    
    // Calculate image size (container size minus padding)
    final double imageSize = (containerWidth < containerHeight ? containerWidth : containerHeight) - 2; // 1px padding on each side
    
    return widget.paymentImages.asMap().entries.map((entry) {
      final int index = entry.key;
      final Widget image = entry.value;
      final bool isLastItem = index == imageCount - 1;
      
      return Container(
        width: containerWidth,
        height: containerHeight, // Use the fixed height
        margin: EdgeInsets.only(right: isLastItem ? 0 : marginBetweenContainers),
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.grey.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 1),
              spreadRadius: 0,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: FittedBox(
            fit: BoxFit.contain,
            child: SizedBox(
              width: imageSize,
              height: imageSize,
              child: image,
            ),
          ),
        ),
      );
    }).toList();
  }

}
