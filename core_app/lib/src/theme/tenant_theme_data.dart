import 'package:flutter/material.dart';
import 'package:service_layer/service_layer.dart';

import '../utils/color_utils.dart';

class TenantThemeData {
  final Color primaryColor;
  final Color secondaryColor;
  final Color tertiaryColor;
  final Color backgroundColor;
  final Color headingColor;
  final Color bodyTextColor;
  final Color navBarColor;
  final Color buttonBackgroundColor;
  final Color buttonTextColor;
  final List<BrandColorSwatch> brandColors;
  final List<SocialLinkInfo> socialLinks;

  const TenantThemeData({
    required this.primaryColor,
    required this.secondaryColor,
    required this.tertiaryColor,
    required this.backgroundColor,
    required this.headingColor,
    required this.bodyTextColor,
    required this.navBarColor,
    required this.buttonBackgroundColor,
    required this.buttonTextColor,
    required this.brandColors,
    required this.socialLinks,
  });

  factory TenantThemeData.fromConfig(TenantConfig? config) {
    final tenantColors = config?.colors;
    final general = tenantColors?.general;
    final typography = tenantColors?.typography;
    final ui = tenantColors?.uiElements;
    final social = config?.socialMedia;

    Color _color(String? hex, Color fallback) =>
        ColorUtils.fromHex(hex, fallback: fallback);

    final primary = _color(general?.primary, const Color(0xFF5869FD));
    final secondary = _color(general?.secondary, const Color(0xFF21A7C5));
    final tertiary = _color(general?.tertiary, const Color(0xFFEA5BD7));
    final background = _color(general?.background, const Color(0xFFF0F0F0));
    final heading = _color(typography?.headingText, Colors.black);
    final body = _color(typography?.bodyText, const Color(0xFF4C4C4C));
    final navBar = _color(ui?.navBarBackground, Colors.white);
    final buttonBg = _color(ui?.buttonBackground, primary);
    final buttonText = _color(ui?.buttonText, Colors.white);

    return TenantThemeData(
      primaryColor: primary,
      secondaryColor: secondary,
      tertiaryColor: tertiary,
      backgroundColor: background,
      headingColor: heading,
      bodyTextColor: body,
      navBarColor: navBar,
      buttonBackgroundColor: buttonBg,
      buttonTextColor: buttonText,
      brandColors: _buildBrandColors(
        primary,
        secondary,
        tertiary,
        buttonBg,
      ),
      socialLinks: _buildSocialLinks(social),
    );
  }

  static List<BrandColorSwatch> _buildBrandColors(
    Color primary,
    Color secondary,
    Color tertiary,
    Color button,
  ) {
    return [
      BrandColorSwatch(label: 'Primary', color: primary),
      BrandColorSwatch(label: 'Secondary', color: secondary),
      BrandColorSwatch(label: 'Tertiary', color: tertiary),
      BrandColorSwatch(label: 'Buttons', color: button),
    ];
  }

  static List<SocialLinkInfo> _buildSocialLinks(SocialMediaLinks? links) {
    if (links == null) return const [];
    final items = <SocialLinkInfo>[];
    void add(String label, String? url) {
      if (url == null || url.isEmpty) return;
      items.add(SocialLinkInfo(label: label, url: url));
    }

    add('Facebook', links.facebook);
    add('Twitter', links.twitter);
    add('LinkedIn', links.linkedin);
    add('Instagram', links.instagram);
    return items;
  }
}

class BrandColorSwatch {
  final String label;
  final Color color;

  const BrandColorSwatch({
    required this.label,
    required this.color,
  });
}

class SocialLinkInfo {
  final String label;
  final String url;

  const SocialLinkInfo({
    required this.label,
    required this.url,
  });
}
