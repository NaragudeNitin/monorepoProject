import 'tenant_theme.dart';

/// Represents the full tenant configuration resolved from the JSON payload.
class TenantConfig {
  final TenantColors colors;
  final TenantTypography typography;
  final SocialMediaLinks socialMedia;
  final TenantLogos logos;
  final List<String> banners;

  const TenantConfig({
    required this.colors,
    required this.typography,
    required this.socialMedia,
    required this.logos,
    required this.banners,
  });

  factory TenantConfig.fromJson(Map<String, dynamic> json) {
    return TenantConfig(
      colors: TenantColors.fromJson(_map(json['colors'])),
      typography: TenantTypography.fromJson(_map(json['typography'])),
      socialMedia: SocialMediaLinks.fromJson(_map(json['socialMedia'])),
      logos: TenantLogos.fromJson(_map(json['logos'])),
      banners: _parseBannerList(json['banners']),
    );
  }

  factory TenantConfig.fallback() => TenantConfig.fromJson(
      Map<String, dynamic>.from(_defaultTenantConfigJson));

  TenantConfig copyWith({
    TenantColors? colors,
    TenantTypography? typography,
    SocialMediaLinks? socialMedia,
    TenantLogos? logos,
    List<String>? banners,
  }) {
    return TenantConfig(
      colors: colors ?? this.colors,
      typography: typography ?? this.typography,
      socialMedia: socialMedia ?? this.socialMedia,
      logos: logos ?? this.logos,
      banners: banners ?? this.banners,
    );
  }

  static List<String> _parseBannerList(Object? data) {
    if (data is List) {
      return data
          .map((e) => e?.toString())
          .whereType<String>()
          .where((element) => element.isNotEmpty)
          .toList(growable: false);
    }
    return const <String>[];
  }
}

/// Typography section (fonts + scales) used by tenants.
class TenantTypography {
  final TypographyStyle heading;
  final TypographyStyle body;

  const TenantTypography({
    this.heading = const TypographyStyle(),
    this.body = const TypographyStyle(),
  });

  factory TenantTypography.fromJson(Map<String, dynamic> json) {
    return TenantTypography(
      heading: TypographyStyle.fromJson(_map(json['heading'])),
      body: TypographyStyle.fromJson(_map(json['body'])),
    );
  }
}

class TypographyStyle {
  final String font;
  final double scale;

  const TypographyStyle({
    this.font = 'Inter',
    this.scale = 100,
  });

  factory TypographyStyle.fromJson(Map<String, dynamic> json) {
    return TypographyStyle(
      font: json['font']?.toString() ?? 'Inter',
      scale: _toDouble(json['scale']) ?? 100,
    );
  }
}

/// Social media links block.
class SocialMediaLinks {
  final String? facebook;
  final String? twitter;
  final String? linkedin;
  final String? instagram;

  const SocialMediaLinks({
    this.facebook,
    this.twitter,
    this.linkedin,
    this.instagram,
  });

  factory SocialMediaLinks.fromJson(Map<String, dynamic> json) {
    return SocialMediaLinks(
      facebook: _nullableString(json['facebook']),
      twitter: _nullableString(json['twitter']),
      linkedin: _nullableString(json['linkedin']),
      instagram: _nullableString(json['instagram']),
    );
  }
}

/// Logo block grouped by target surface (web/mobile/email).
class TenantLogos {
  final LogoSet web;
  final LogoSet mobile;
  final LogoSet email;

  const TenantLogos({
    this.web = const LogoSet(),
    this.mobile = const LogoSet(),
    this.email = const LogoSet(),
  });

  factory TenantLogos.fromJson(Map<String, dynamic> json) {
    return TenantLogos(
      web: LogoSet.fromJson(_map(json['web'])),
      mobile: LogoSet.fromJson(_map(json['mobile'])),
      email: LogoSet.fromJson(_map(json['email'])),
    );
  }
}

class LogoSet {
  final LogoAsset logo;
  final LogoAsset favicon;

  const LogoSet({
    this.logo = const LogoAsset(),
    this.favicon = const LogoAsset(),
  });

  factory LogoSet.fromJson(Map<String, dynamic> json) {
    return LogoSet(
      logo: LogoAsset.fromJson(_map(json['logo'])),
      favicon: LogoAsset.fromJson(_map(json['favicon'])),
    );
  }
}

class LogoAsset {
  final int? widthPx;
  final int? sizePx;
  final String imageUrl;

  const LogoAsset({
    this.widthPx,
    this.sizePx,
    this.imageUrl = '',
  });

  factory LogoAsset.fromJson(Map<String, dynamic> json) {
    return LogoAsset(
      widthPx: _toInt(json['widthPx']),
      sizePx: _toInt(json['sizePx']),
      imageUrl:
          json['image_url']?.toString() ?? json['imageUrl']?.toString() ?? '',
    );
  }
}

Map<String, dynamic> _map(Object? data) {
  if (data is Map<String, dynamic>) return data;
  if (data is Map) {
    return data.map((key, value) => MapEntry(key.toString(), value));
  }
  return const <String, dynamic>{};
}

double? _toDouble(Object? value) {
  if (value is num) return value.toDouble();
  if (value is String) {
    return double.tryParse(value);
  }
  return null;
}

int? _toInt(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) {
    return int.tryParse(value);
  }
  return null;
}

String? _nullableString(Object? value) {
  final str = value?.toString();
  if (str == null || str.isEmpty) {
    return null;
  }
  return str;
}

const Map<String, Object?> _defaultTenantConfigJson = {
  'colors': {
    'format': 'hex',
    'general': {
      'primary': '#5869FD',
      'secondary': '#21A7C5',
      'tertiary': '#EA5BD7',
      'background': '#F0F0F0',
    },
    'typography': {
      'headingText': '#000000',
      'bodyText': '#4C4C4C',
      'labelText': '#AAAAAA',
      'link': '#5869FD',
    },
    'uiElements': {
      'buttonBackground': '#5869FD',
      'buttonText': '#FFFFFF',
      'inputFieldBackground': '#FFFFFF',
      'inputFieldBorder': '#CCCCCC',
      'navBarBackground': '#FFFFFF',
      'footerBackground': '#F8F8F8',
    },
    'status': {
      'success': '#28A745',
      'error': '#DC3545',
      'warning': '#FFC107',
      'info': '#17A2B8',
    },
  },
  'typography': {
    'heading': {'font': 'Hiragino Kaku Gothic Pro', 'scale': 100},
    'body': {'font': 'Inter', 'scale': 70},
  },
  'socialMedia': {
    'facebook': 'https://www.facebook.com/fynxt',
    'twitter': 'https://www.twitter.com/fynxt',
    'linkedin': 'https://www.linkedin.com/company/fynxt',
    'instagram': 'https://www.instagram.com/fynxt',
  },
  'logos': {
    'web': {
      'logo': {'widthPx': 90, 'image_url': 'https://www.fynxt.com/logo.png'},
      'favicon': {'sizePx': 32, 'image_url': 'https://www.fynxt.com/logo.png'},
    },
    'mobile': {
      'logo': {'widthPx': 90, 'image_url': 'https://www.fynxt.com/logo.png'},
      'favicon': {'sizePx': 32, 'image_url': 'https://www.fynxt.com/logo.png'},
    },
    'email': {
      'logo': {'widthPx': 90, 'image_url': 'https://www.fynxt.com/logo.png'},
      'favicon': {'sizePx': 32, 'image_url': 'https://www.fynxt.com/logo.png'},
    },
  },
  'banners': [
    'https://www.fynxt.com/banner1.png',
    'https://www.fynxt.com/banner2.png',
  ],
};
