// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TestResultModelImpl _$$TestResultModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TestResultModelImpl(
      name: json['name'] as String,
      passed: json['passed'] as bool,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$$TestResultModelImplToJson(
        _$TestResultModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'passed': instance.passed,
      'message': instance.message,
    };
