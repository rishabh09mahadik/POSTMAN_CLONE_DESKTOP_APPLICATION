// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'environment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EnvironmentModelImpl _$$EnvironmentModelImplFromJson(
        Map<String, dynamic> json) =>
    _$EnvironmentModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      workspaceId: json['workspaceId'] as String,
      variables: (json['variables'] as List<dynamic>?)
              ?.map((e) =>
                  EnvironmentVariableModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$EnvironmentModelImplToJson(
        _$EnvironmentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'workspaceId': instance.workspaceId,
      'variables': instance.variables,
    };

_$EnvironmentVariableModelImpl _$$EnvironmentVariableModelImplFromJson(
        Map<String, dynamic> json) =>
    _$EnvironmentVariableModelImpl(
      id: json['id'] as String,
      key: json['key'] as String,
      value: json['value'] as String,
      isEnabled: json['isEnabled'] as bool? ?? true,
    );

Map<String, dynamic> _$$EnvironmentVariableModelImplToJson(
        _$EnvironmentVariableModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'key': instance.key,
      'value': instance.value,
      'isEnabled': instance.isEnabled,
    };
