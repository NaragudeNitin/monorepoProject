import 'package:flutter/material.dart';

/// Small icon widget used inside the text field label area.
/// A reusable widget for prefix icons inside text fields.
///
/// This widget supports:
/// - 🎯 A built-in [IconData] (e.g., `Icons.search`)
/// - 🖼️ A single [url] parameter for images (both local asset and network)
///
/// Behavior:
/// - If [iconData] is provided, it displays an [Icon].
/// - If [url] is provided and starts with `http` or `https`, it loads a network image.
/// - If [url] is provided and does not start with `http`/`https`, it loads a local asset image.
/// - **You must not provide both [iconData] and [url] at the same time.**
///
/// Example usage:
///
/// ```dart
/// // Using a built-in icon
/// TextFieldPrefixIconWidget(
///   iconData: Icons.search,
///   iconColor: Colors.grey,
/// )
///
/// // Using a local asset image
/// TextFieldPrefixIconWidget(
///   url: 'assets/icons/user.png',
///   iconSize: 20,
/// )
///
/// // Using a network image
/// TextFieldPrefixIconWidget(
///   url: 'https://example.com/icon.png',
///   iconSize: 24,
/// )
/// ```
class TextFieldPrefixIconWidget extends StatelessWidget {
  /// Creates a prefix icon widget for text fields.
  ///
  /// Provide either [iconData] or [url], but **not both**.
  const TextFieldPrefixIconWidget({
    super.key,
    this.iconData,
    this.iconColor,
    this.iconSize = 16,
    this.bottomPadding = 4,
    this.url,
    this.fit = BoxFit.contain,
  }) : assert(
         (iconData != null && url == null) || (iconData == null && url != null),
         'You must provide either iconData OR url, not both.',
       );

  /// A built-in Flutter icon.
  final IconData? iconData;

  /// Color of the icon or image overlay.
  final Color? iconColor;

  /// The size of the icon or image.
  final double iconSize;

  /// Bottom padding for alignment within the text field.
  final double bottomPadding;

  /// A single URL that can point to either:
  /// - A **network image** (starts with `http` or `https`)
  /// - A **local asset** (any other string path)
  final String? url;

  /// How to inscribe the image into the space allocated.
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    Widget child;

    if (iconData != null) {
      // 🟢 Use built-in Flutter Icon
      child = Icon(iconData, color: iconColor ?? Colors.black, size: iconSize);
    } else if (url != null) {
      // 🔗 Use single `url` param for both network & asset
      if (url!.startsWith('http')) {
        // 🌐 Network image
        child = Image.network(
          url!,
          width: iconSize,
          height: iconSize,
          fit: fit,
          color: iconColor,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.error, size: 16, color: Colors.red),
        );
      } else {
        // 📁 Local asset image
        child = Image.asset(
          url!,
          width: iconSize,
          height: iconSize,
          fit: fit,
          color: iconColor,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, size: 16, color: Colors.red),
        );
      }
    } else {
      // ⚠️ Should never happen because of assert, but safety first
      child = const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: SizedBox(
        height: iconSize,
        width: iconSize,
        child: FittedBox(child: child),
      ),
    );
  }
}
