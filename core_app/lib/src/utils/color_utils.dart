import 'package:flutter/material.dart';

class ColorUtils {
  const ColorUtils._();

  static Color fromHex(String? hexColor,
      {Color fallback = Colors.transparent}) {
    if (hexColor == null || hexColor.isEmpty) {
      return fallback;
    }

    final buffer = StringBuffer();
    final value = hexColor.replaceAll('#', '').trim();

    if (value.length == 6) {
      buffer.write('ff$value');
    } else if (value.length == 8) {
      buffer.write(value);
    } else {
      return fallback;
    }

    final parsed = int.tryParse(buffer.toString(), radix: 16);
    if (parsed == null) {
      return fallback;
    }
    return Color(parsed);
  }
}
