import 'package:json_annotation/json_annotation.dart';

part 'action_data.g.dart';

/// Represents an action that can be triggered by user interactions
@JsonSerializable()
class ActionData {
  /// Type of action: 'navigate', 'openLink', 'submitForm', 'custom', etc.
  final String type;

  /// Payload containing action-specific data
  final Map<String, dynamic> payload;

  ActionData({
    required this.type,
    required this.payload,
  });

  factory ActionData.fromJson(Map<String, dynamic> json) =>
      _$ActionDataFromJson(json);

  Map<String, dynamic> toJson() => _$ActionDataToJson(this);
}

/// Binds an action to a specific trigger event
@JsonSerializable()
class ActionBinding {
  /// Trigger event: 'onTap', 'onSubmit', 'onLongPress', etc.
  final String trigger;

  /// The action to execute when trigger is fired
  final ActionData action;

  ActionBinding({
    required this.trigger,
    required this.action,
  });

  factory ActionBinding.fromJson(Map<String, dynamic> json) =>
      _$ActionBindingFromJson(json);

  Map<String, dynamic> toJson() => _$ActionBindingToJson(this);
}

