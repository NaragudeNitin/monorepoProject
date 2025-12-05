import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A versatile widget that intelligently renders an image or SVG
/// from either a network URL or a local asset path.
class FxImage extends StatelessWidget {
  const FxImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.color, // Color applies to SVGs and can be used as a filter on Images
    this.placeholder = const Center(child: CircularProgressIndicator()),
    this.errorWidget = const Center(
      child: Icon(Icons.broken_image, color: Colors.grey, size: 30),
    ),
  });

  /// The string that dictates the content source and type:
  /// - Starts with 'http' or 'https': Network Image/SVG.
  /// - Any other string: Local Asset Image/SVG (e.g., 'assets/images/logo.png').
  final String url;

  /// The width of the content.
  final double? width;

  /// The height of the content.
  final double? height;

  /// How the image should be inscribed into the space allocated during layout.
  final BoxFit fit;

  /// Color to apply as a filter to the image/SVG.
  final Color? color;

  /// Widget shown while a network image is loading.
  final Widget placeholder;

  /// Widget shown if an image fails to load.
  final Widget errorWidget;

  /// Determines the content type based on the URL string.
  _ContentType _getContentType() {
    final lowerUrl = url.toLowerCase();

    // Check for network scheme
    if (lowerUrl.startsWith('http') || lowerUrl.startsWith('https')) {
      return lowerUrl.endsWith('.svg')
          ? _ContentType.networkSvg
          : _ContentType.networkImage;
    }

    // Assume local asset path otherwise
    return lowerUrl.endsWith('.svg')
        ? _ContentType.assetSvg
        : _ContentType.assetImage;
  }

  @override
  Widget build(BuildContext context) {
    final contentType = _getContentType();

    // Color filter for SVGs
    final svgColorFilter = color != null
        ? ColorFilter.mode(color!, BlendMode.srcIn)
        : null;

    // Color filter for raster images (less common, but available)
    final imageColor = color;

    switch (contentType) {
      // 1. Network Image (png, jpg, webp, etc.)
      case _ContentType.networkImage:
        return Image.network(
          url,
          width: width,
          height: height,
          fit: fit,
          color: imageColor, // Apply color as a filter
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            // Show placeholder while loading
            return SizedBox(width: width, height: height, child: placeholder);
          },
          errorBuilder: (context, error, stackTrace) => errorWidget,
        );

      // 2. Asset Image (png, jpg, webp, etc.)
      case _ContentType.assetImage:
        return Image.asset(
          url,
          width: width,
          height: height,
          fit: fit,
          color: imageColor, // Apply color as a filter
          errorBuilder: (context, error, stackTrace) => errorWidget,
        );

      // 3. Network SVG
      case _ContentType.networkSvg:
        return SvgPicture.network(
          url,
          width: width,
          height: height,
          fit: fit,
          colorFilter: svgColorFilter,
          // Placeholder for network SVGs
          placeholderBuilder: (context) =>
              SizedBox(width: width, height: height, child: placeholder),
        );

      // 4. Asset SVG
      case _ContentType.assetSvg:
        return SvgPicture.asset(
          url,
          width: width,
          height: height,
          fit: fit,
          colorFilter: svgColorFilter,
          // Assets load immediately, use errorWidget if asset path is bad.
          placeholderBuilder: (context) => errorWidget,
        );
    }
  }
}

/// Internal enum to categorize the content type.
enum _ContentType { networkImage, assetImage, networkSvg, assetSvg }
