// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'screen_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScreenConfig _$ScreenConfigFromJson(Map<String, dynamic> json) => ScreenConfig(
  screenId: json['screenId'] as String,
  tenantId: json['tenantId'] as String,
  components: (json['components'] as List<dynamic>)
      .map((e) => ComponentData.fromJson(e as Map<String, dynamic>))
      .toList(),
  metadata: json['metadata'] as Map<String, dynamic>?,
  version: json['version'] as String,
  createdAt: ScreenConfig._dateTimeFromJson(json['createdAt']),
  updatedAt: ScreenConfig._dateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$ScreenConfigToJson(ScreenConfig instance) =>
    <String, dynamic>{
      'screenId': instance.screenId,
      'tenantId': instance.tenantId,
      'components': instance.components,
      'metadata': ?instance.metadata,
      'version': instance.version,
      'createdAt': ScreenConfig._dateTimeToJson(instance.createdAt),
      'updatedAt': ScreenConfig._dateTimeToJson(instance.updatedAt),
    };
