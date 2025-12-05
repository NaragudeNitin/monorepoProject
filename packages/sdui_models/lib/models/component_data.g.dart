// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'component_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComponentData _$ComponentDataFromJson(Map<String, dynamic> json) =>
    ComponentData(
      id: json['id'] as String,
      type: json['type'] as String,
      props: json['props'] as Map<String, dynamic>,
      children: (json['children'] as List<dynamic>?)
          ?.map((e) => ComponentData.fromJson(e as Map<String, dynamic>))
          .toList(),
      actions: (json['actions'] as List<dynamic>?)
          ?.map((e) => ActionBinding.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ComponentDataToJson(ComponentData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'props': instance.props,
      'children': ?instance.children,
      'actions': ?instance.actions,
    };
