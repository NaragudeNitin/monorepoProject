import 'package:flutter/material.dart';

/// Helper functions for parsing JSON to Flutter types
/// These are shared across all component registrations

FontWeight? parseFontWeight(String? weight) {
  if (weight == null) return null;
  switch (weight.toLowerCase()) {
    case 'bold':
      return FontWeight.bold;
    case 'w100':
      return FontWeight.w100;
    case 'w200':
      return FontWeight.w200;
    case 'w300':
      return FontWeight.w300;
    case 'w400':
    case 'normal':
      return FontWeight.normal;
    case 'w500':
      return FontWeight.w500;
    case 'w600':
      return FontWeight.w600;
    case 'w700':
      return FontWeight.w700;
    case 'w800':
      return FontWeight.w800;
    case 'w900':
      return FontWeight.w900;
    default:
      return null;
  }
}

Color? parseColor(String? colorString) {
  if (colorString == null) return null;
  // Handle hex colors like "#FF0000" or "FF0000"
  final hex = colorString.replaceFirst('#', '');
  if (hex.length == 6) {
    return Color(int.parse('FF$hex', radix: 16));
  } else if (hex.length == 8) {
    return Color(int.parse(hex, radix: 16));
  }
  return null;
}

TextAlign? parseTextAlign(String? align) {
  if (align == null) return null;
  switch (align.toLowerCase()) {
    case 'left':
      return TextAlign.left;
    case 'right':
      return TextAlign.right;
    case 'center':
      return TextAlign.center;
    case 'justify':
      return TextAlign.justify;
    default:
      return null;
  }
}

EdgeInsets? parseEdgeInsets(Map<String, dynamic>? padding) {
  if (padding == null) return null;
  return EdgeInsets.only(
    top: (padding['top'] as num?)?.toDouble() ?? 0,
    bottom: (padding['bottom'] as num?)?.toDouble() ?? 0,
    left: (padding['left'] as num?)?.toDouble() ?? 0,
    right: (padding['right'] as num?)?.toDouble() ?? 0,
  );
}

BorderRadius? parseBorderRadius(num? radius) {
  if (radius == null) return null;
  return BorderRadius.circular(radius.toDouble());
}

MainAxisAlignment parseMainAxisAlignment(String? alignment) {
  if (alignment == null) return MainAxisAlignment.start;
  switch (alignment.toLowerCase()) {
    case 'start':
      return MainAxisAlignment.start;
    case 'end':
      return MainAxisAlignment.end;
    case 'center':
      return MainAxisAlignment.center;
    case 'spacebetween':
      return MainAxisAlignment.spaceBetween;
    case 'spacearound':
      return MainAxisAlignment.spaceAround;
    case 'spaceevenly':
      return MainAxisAlignment.spaceEvenly;
    default:
      return MainAxisAlignment.start;
  }
}

CrossAxisAlignment parseCrossAxisAlignment(String? alignment) {
  if (alignment == null) return CrossAxisAlignment.center;
  switch (alignment.toLowerCase()) {
    case 'start':
      return CrossAxisAlignment.start;
    case 'end':
      return CrossAxisAlignment.end;
    case 'center':
      return CrossAxisAlignment.center;
    case 'stretch':
      return CrossAxisAlignment.stretch;
    case 'baseline':
      return CrossAxisAlignment.baseline;
    default:
      return CrossAxisAlignment.center;
  }
}

IconData? parseIcon(String? iconName) {
  if (iconName == null) return null;
  // Map common icon names to IconData
  switch (iconName.toLowerCase()) {
    case 'home':
      return Icons.home;
    case 'settings':
      return Icons.settings;
    case 'help':
      return Icons.help;
    case 'support':
      return Icons.support_agent;
    case 'info':
      return Icons.info;
    case 'email':
      return Icons.email;
    case 'phone':
      return Icons.phone;
    case 'search':
      return Icons.search;
    case 'add':
      return Icons.add;
    case 'delete':
      return Icons.delete;
    case 'edit':
      return Icons.edit;
    case 'close':
      return Icons.close;
    case 'check':
      return Icons.check;
    case 'arrow_back':
      return Icons.arrow_back;
    case 'arrow_forward':
      return Icons.arrow_forward;
    default:
      return Icons.help_outline;
  }
}


