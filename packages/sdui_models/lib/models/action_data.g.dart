// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActionData _$ActionDataFromJson(Map<String, dynamic> json) => ActionData(
  type: json['type'] as String,
  payload: json['payload'] as Map<String, dynamic>,
);

Map<String, dynamic> _$ActionDataToJson(ActionData instance) =>
    <String, dynamic>{'type': instance.type, 'payload': instance.payload};

ActionBinding _$ActionBindingFromJson(Map<String, dynamic> json) =>
    ActionBinding(
      trigger: json['trigger'] as String,
      action: ActionData.fromJson(json['action'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActionBindingToJson(ActionBinding instance) =>
    <String, dynamic>{'trigger': instance.trigger, 'action': instance.action};
