class TenantColors {
  final String format;
  final GeneralColors general;
  final TypographyColors typography;
  final UiElementColors uiElements;
  final StatusColors status;

  const TenantColors({
    this.format = 'hex',
    this.general = const GeneralColors(),
    this.typography = const TypographyColors(),
    this.uiElements = const UiElementColors(),
    this.status = const StatusColors(),
  });

  factory TenantColors.fromJson(Map<String, dynamic> json) {
    return TenantColors(
      format: json['format']?.toString() ?? 'hex',
      general: GeneralColors.fromJson(_nested(json, 'general')),
      typography: TypographyColors.fromJson(_nested(json, 'typography')),
      uiElements: UiElementColors.fromJson(_nested(json, 'uiElements')),
      status: StatusColors.fromJson(_nested(json, 'status')),
    );
  }
}

class GeneralColors {
  final String primary;
  final String secondary;
  final String tertiary;
  final String background;

  const GeneralColors({
    this.primary = '#5869FD',
    this.secondary = '#21A7C5',
    this.tertiary = '#EA5BD7',
    this.background = '#F0F0F0',
  });

  factory GeneralColors.fromJson(Map<String, dynamic> json) {
    return GeneralColors(
      primary: json['primary']?.toString() ?? '#5869FD',
      secondary: json['secondary']?.toString() ?? '#21A7C5',
      tertiary: json['tertiary']?.toString() ?? '#EA5BD7',
      background: json['background']?.toString() ?? '#F0F0F0',
    );
  }
}

class TypographyColors {
  final String headingText;
  final String bodyText;
  final String labelText;
  final String link;

  const TypographyColors({
    this.headingText = '#000000',
    this.bodyText = '#4C4C4C',
    this.labelText = '#AAAAAA',
    this.link = '#5869FD',
  });

  factory TypographyColors.fromJson(Map<String, dynamic> json) {
    return TypographyColors(
      headingText: json['headingText']?.toString() ?? '#000000',
      bodyText: json['bodyText']?.toString() ?? '#4C4C4C',
      labelText: json['labelText']?.toString() ?? '#AAAAAA',
      link: json['link']?.toString() ?? '#5869FD',
    );
  }
}

class UiElementColors {
  final String buttonBackground;
  final String buttonText;
  final String inputFieldBackground;
  final String inputFieldBorder;
  final String navBarBackground;
  final String footerBackground;

  const UiElementColors({
    this.buttonBackground = '#5869FD',
    this.buttonText = '#FFFFFF',
    this.inputFieldBackground = '#FFFFFF',
    this.inputFieldBorder = '#CCCCCC',
    this.navBarBackground = '#FFFFFF',
    this.footerBackground = '#F8F8F8',
  });

  factory UiElementColors.fromJson(Map<String, dynamic> json) {
    return UiElementColors(
      buttonBackground: json['buttonBackground']?.toString() ?? '#5869FD',
      buttonText: json['buttonText']?.toString() ?? '#FFFFFF',
      inputFieldBackground:
          json['inputFieldBackground']?.toString() ?? '#FFFFFF',
      inputFieldBorder: json['inputFieldBorder']?.toString() ?? '#CCCCCC',
      navBarBackground: json['navBarBackground']?.toString() ?? '#FFFFFF',
      footerBackground: json['footerBackground']?.toString() ?? '#F8F8F8',
    );
  }
}

class StatusColors {
  final String success;
  final String error;
  final String warning;
  final String info;

  const StatusColors({
    this.success = '#28A745',
    this.error = '#DC3545',
    this.warning = '#FFC107',
    this.info = '#17A2B8',
  });

  factory StatusColors.fromJson(Map<String, dynamic> json) {
    return StatusColors(
      success: json['success']?.toString() ?? '#28A745',
      error: json['error']?.toString() ?? '#DC3545',
      warning: json['warning']?.toString() ?? '#FFC107',
      info: json['info']?.toString() ?? '#17A2B8',
    );
  }
}

Map<String, dynamic> _nested(Map<String, dynamic> json, String key) {
  final Object? value = json[key];
  if (value is Map<String, dynamic>) {
    return value;
  }
  if (value is Map) {
    return value.map((k, v) => MapEntry(k.toString(), v));
  }
  return const <String, dynamic>{};
}
