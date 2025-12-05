import 'package:json_annotation/json_annotation.dart';
import 'action_data.dart';

part 'component_data.g.dart';

/// Represents a UI component in the SDUI system
@JsonSerializable()
class ComponentData {
  /// Unique identifier for this component instance
  final String id;

  /// Component type (e.g., 'hero_banner', 'product_grid', 'button')
  final String type;

  /// Component properties/configuration
  final Map<String, dynamic> props;

  /// Child components (for nested structures)
  @JsonKey(includeIfNull: false)
  final List<ComponentData>? children;

  /// Actions bound to this component
  @JsonKey(includeIfNull: false)
  final List<ActionBinding>? actions;

  ComponentData({
    required this.id,
    required this.type,
    required this.props,
    this.children,
    this.actions,
  });

  factory ComponentData.fromJson(Map<String, dynamic> json) =>
      _$ComponentDataFromJson(json);

  Map<String, dynamic> toJson() => _$ComponentDataToJson(this);
}
