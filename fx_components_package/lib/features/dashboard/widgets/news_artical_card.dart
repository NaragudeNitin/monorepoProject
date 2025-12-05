import 'package:flutter/material.dart';
import 'package:fx_components/fx_components/fx_image.dart';

/// A customizable news article card widget that displays an image, title, description,
/// date, time, and an automatic "read more" link for long text.
///
/// The widget automatically shows a "read more" link if the description exceeds
/// [descriptionCharacterLimit] (default 300 characters). Clicking the link expands
/// the text to show the full description.
class NewsArticleCard extends StatefulWidget {
  /// The URL of the image to display on the left side of the card
  final String imageUrl;

  /// The main title/headline of the news article
  final String title;

  /// The description or preview text of the article
  final String description;

  /// The publication date string (e.g., "26 Mar 2025")
  final String date;

  /// The publication time string (e.g., "09:00 AM")
  final String time;

  /// Optional callback function triggered when the "read more" link is tapped.
  /// If not provided, the widget will still expand/collapse the text automatically.
  final VoidCallback? onReadMore;

  /// Callback function triggered when the entire card is tapped
  final VoidCallback? onCardTap;

  /// Character limit before showing "read more" link. Defaults to 300
  final int descriptionCharacterLimit;

  /// Width of the image thumbnail. Defaults to 160
  final double imageWidth;

  /// Height of the image thumbnail. Defaults to 120
  final double imageHeight;

  /// Border radius for the image. Defaults to 6
  final double imageBorderRadius;

  /// Border radius for the card container. Defaults to 8
  final double cardBorderRadius;

  /// Background color of the card. Defaults to white
  final Color cardBackgroundColor;

  /// Shadow color for the card elevation. Defaults to black with 0.05 opacity
  final Color shadowColor;

  /// Blur radius for the card shadow. Defaults to 10
  final double shadowBlurRadius;

  /// Offset for the card shadow. Defaults to Offset(0, 2)
  final Offset shadowOffset;

  /// Padding inside the card. Defaults to 20 on all sides
  final EdgeInsets cardPadding;

  /// Spacing between the image and content section. Defaults to 24
  final double imageContentSpacing;

  /// Font size for the title text. Defaults to 20
  final double titleFontSize;

  /// Font weight for the title. Defaults to w600
  final FontWeight titleFontWeight;

  /// Color of the title text. Defaults to #1a1a1a
  final Color titleColor;

  /// Line height for the title text. Defaults to 1.3
  final double titleLineHeight;

  /// Spacing between title and description. Defaults to 16
  final double titleDescriptionSpacing;

  /// Font size for the description text. Defaults to 14
  final double descriptionFontSize;

  /// Line height for the description text. Defaults to 1.6
  final double descriptionLineHeight;

  /// Color of the description text. Defaults to grey[700]
  final Color? descriptionColor;

  /// Font size for the date and time text. Defaults to 13
  final double dateTimeFontSize;

  /// Color of the date and time text. Defaults to grey[600]
  final Color? dateTimeColor;

  /// Size of the date and time icons. Defaults to 16
  final double dateTimeIconSize;

  /// Spacing between date/time elements. Defaults to 6
  final double dateTimeSpacing;

  /// Spacing between date and time groups. Defaults to 16
  final double dateTimeGroupSpacing;

  /// Text to display for the read more link. Defaults to "read more"
  final String readMoreText;

  /// Text to display for the show less link. Defaults to "show less"
  final String showLessText;

  /// Color of the read more link. Defaults to blue[600]
  final Color? readMoreColor;

  /// Font weight for the read more link. Defaults to w500
  final FontWeight readMoreFontWeight;

  /// Icon to display for the date. Defaults to calendar_today_outlined
  final IconData dateIcon;

  /// Icon to display for the time. Defaults to access_time
  final IconData timeIcon;

  /// Placeholder icon shown when image fails to load. Defaults to Icons.image
  final IconData placeholderIcon;

  /// Size of the placeholder icon. Defaults to 40
  final double placeholderIconSize;

  /// Color of the placeholder icon. Defaults to grey
  final Color? placeholderIconColor;

  /// Background color of the image container. Defaults to grey[300]
  final Color? imageBackgroundColor;

  /// Whether to show a loading indicator while image loads. Defaults to true
  final bool showLoadingIndicator;

  /// Color of the loading indicator. Defaults to primary color
  final Color? loadingIndicatorColor;

  /// Image fit property. Defaults to BoxFit.cover
  final BoxFit imageFit;

  const NewsArticleCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    this.onReadMore,
    this.onCardTap,
    this.descriptionCharacterLimit = 300,
    this.imageWidth = 128,
    this.imageHeight = 96,
    this.imageBorderRadius = 6,
    this.cardBorderRadius = 8,
    this.cardBackgroundColor = Colors.white,
    this.shadowColor = const Color(0x0D000000),
    this.shadowBlurRadius = 10,
    this.shadowOffset = const Offset(0, 2),
    this.cardPadding = const EdgeInsets.all(20),
    this.imageContentSpacing = 24,
    this.titleFontSize = 20,
    this.titleFontWeight = FontWeight.w600,
    this.titleColor = const Color(0xFF1a1a1a),
    this.titleLineHeight = 1.3,
    this.titleDescriptionSpacing = 16,
    this.descriptionFontSize = 14,
    this.descriptionLineHeight = 1.6,
    this.descriptionColor,
    this.dateTimeFontSize = 13,
    this.dateTimeColor,
    this.dateTimeIconSize = 16,
    this.dateTimeSpacing = 6,
    this.dateTimeGroupSpacing = 16,
    this.readMoreText = 'read more',
    this.showLessText = 'show less',
    this.readMoreColor,
    this.readMoreFontWeight = FontWeight.w500,
    this.dateIcon = Icons.calendar_today_outlined,
    this.timeIcon = Icons.access_time,
    this.placeholderIcon = Icons.image,
    this.placeholderIconSize = 40,
    this.placeholderIconColor,
    this.imageBackgroundColor,
    this.showLoadingIndicator = true,
    this.loadingIndicatorColor,
    this.imageFit = BoxFit.cover,
  });

  @override
  State<NewsArticleCard> createState() => _NewsArticleCardState();
}

class _NewsArticleCardState extends State<NewsArticleCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final effectiveDescriptionColor =
        widget.descriptionColor ?? Colors.grey[700];
    final effectiveDateTimeColor = widget.dateTimeColor ?? Colors.grey[600];
    final effectiveReadMoreColor = widget.readMoreColor ?? Colors.blue[600];
    final effectivePlaceholderIconColor =
        widget.placeholderIconColor ?? Colors.grey;
    final effectiveImageBackgroundColor =
        widget.imageBackgroundColor ?? Colors.grey[300];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: InkWell(
        onTap: widget.onCardTap,
        borderRadius: BorderRadius.circular(widget.cardBorderRadius),
        child: Container(
          decoration: BoxDecoration(
            color: widget.cardBackgroundColor,
            borderRadius: BorderRadius.circular(widget.cardBorderRadius),
            boxShadow: [
              BoxShadow(
                color: widget.shadowColor,
                blurRadius: widget.shadowBlurRadius,
                offset: widget.shadowOffset,
              ),
            ],
          ),
          child: Padding(
            padding: widget.cardPadding,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🖼 Image section – dynamically resizes on mobile
                _buildImageSection(
                  effectiveImageBackgroundColor,
                  effectivePlaceholderIconColor,
                  isMobile,
                ),
                SizedBox(width: widget.imageContentSpacing),

                // 📄 Content section – layout changes based on platform
                Expanded(
                  child: _buildContentSection(
                    context,
                    effectiveDateTimeColor,
                    effectiveDescriptionColor,
                    effectiveReadMoreColor,
                    isMobile,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageSection(
    Color? backgroundColor,
    Color iconColor,
    bool isMobile,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.imageBorderRadius),
      child: Container(
        width: isMobile ? widget.imageWidth / 2.5 : widget.imageWidth,
        height: isMobile ? widget.imageWidth / 2.5 : widget.imageHeight,
        color: backgroundColor,
        child: FxImage(url: widget.imageUrl, fit: widget.imageFit),
      ),
    );
  }

  Widget _buildContentSection(
    BuildContext context,
    Color? dateTimeColor,
    Color? descriptionTextColor,
    Color? readMoreLinkColor,
    bool isMobile,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 📆 Date & time section
        if (isMobile) ...[
          // 📰 Title (and possibly date/time below on mobile)
          Text(
            widget.title,
            style: TextStyle(
              fontSize: widget.titleFontSize,

              /// In future change according to mobile font style and size
              fontWeight: widget.titleFontWeight,
              color: widget.titleColor,
              height: widget.titleLineHeight,
            ),
          ),

          SizedBox(height: 6),
          _buildDateTimeSection(dateTimeColor),
        ] else ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 📰 Title (and possibly date/time below on mobile)
              Flexible(
                child: Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: widget.titleFontSize,

                    /// In future change according to mobile font style and size
                    fontWeight: widget.titleFontWeight,
                    color: widget.titleColor,
                    height: widget.titleLineHeight,
                  ),
                ),
              ),

              const SizedBox(width: 4), // spacer to align date/time right
              _buildDateTimeSection(dateTimeColor),
            ],
          ),
        ],

        SizedBox(height: widget.titleDescriptionSpacing),

        // 📜 Description with Read More
        _buildDescriptionSection(descriptionTextColor, readMoreLinkColor),
      ],
    );
  }

  Widget _buildDateTimeSection(Color? color) {
    return Row(
      children: [
        Icon(widget.dateIcon, size: widget.dateTimeIconSize, color: color),
        SizedBox(width: widget.dateTimeSpacing),
        Text(
          widget.date,
          style: TextStyle(fontSize: widget.dateTimeFontSize, color: color),
        ),
        SizedBox(width: widget.dateTimeGroupSpacing),
        Icon(widget.timeIcon, size: widget.dateTimeIconSize, color: color),
        SizedBox(width: widget.dateTimeSpacing),
        Text(
          widget.time,
          style: TextStyle(fontSize: widget.dateTimeFontSize, color: color),
        ),
      ],
    );
  }

  Widget _buildDescriptionSection(Color? textColor, Color? linkColor) {
    final bool shouldTruncate =
        widget.description.length > widget.descriptionCharacterLimit;
    final ValueNotifier<bool> isExpandedNotifier = ValueNotifier<bool>(
      _isExpanded,
    );

    return ValueListenableBuilder<bool>(
      valueListenable: isExpandedNotifier,
      builder: (context, isExpanded, child) {
        final displayText = shouldTruncate && !isExpanded
            ? widget.description.substring(0, widget.descriptionCharacterLimit)
            : widget.description;

        final linkText = isExpanded ? widget.showLessText : widget.readMoreText;

        return RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: widget.descriptionFontSize,
              height: widget.descriptionLineHeight,
              color: textColor,
            ),
            children: [
              TextSpan(text: displayText),
              if (shouldTruncate && !isExpanded) const TextSpan(text: '... '),
              if (shouldTruncate)
                WidgetSpan(
                  child: GestureDetector(
                    onTap: () {
                      isExpandedNotifier.value = !isExpandedNotifier.value;
                      _isExpanded = isExpandedNotifier.value;
                      widget.onReadMore?.call();
                    },
                    child: Text(
                      linkText,
                      style: TextStyle(
                        fontSize: widget.descriptionFontSize,
                        color: linkColor,
                        fontWeight: widget.readMoreFontWeight,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
