import 'package:json_annotation/json_annotation.dart';
import 'component_data.dart';

part 'screen_config.g.dart';

/// Represents a complete screen configuration for SDUI
@JsonSerializable()
class ScreenConfig {
  /// Unique identifier for this screen
  final String screenId;

  /// Tenant ID this screen belongs to
  final String tenantId;

  /// List of root components to render
  final List<ComponentData> components;

  /// Additional metadata (title, description, etc.)
  @JsonKey(includeIfNull: false)
  final Map<String, dynamic>? metadata;

  /// Version of this screen configuration
  final String version;

  /// Creation timestamp
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;

  /// Last update timestamp
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;

  ScreenConfig({
    required this.screenId,
    required this.tenantId,
    required this.components,
    this.metadata,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ScreenConfig.fromJson(Map<String, dynamic> json) =>
      _$ScreenConfigFromJson(json);

  Map<String, dynamic> toJson() => _$ScreenConfigToJson(this);

  static DateTime _dateTimeFromJson(dynamic value) {
    if (value is String) {
      return DateTime.parse(value);
    }
    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }
    return DateTime.now();
  }

  static String _dateTimeToJson(DateTime dateTime) {
    return dateTime.toIso8601String();
  }
}

