// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ResponseModelImpl _$$ResponseModelImplFromJson(Map<String, dynamic> json) =>
    _$ResponseModelImpl(
      statusCode: (json['statusCode'] as num).toInt(),
      statusMessage: json['statusMessage'] as String,
      headers: (json['headers'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ),
      body: json['body'],
      timeMs: (json['timeMs'] as num).toInt(),
      sizeBytes: (json['sizeBytes'] as num).toInt(),
      testResults: (json['testResults'] as List<dynamic>?)
              ?.map((e) => TestResultModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      error: json['error'] as String? ?? null,
    );

Map<String, dynamic> _$$ResponseModelImplToJson(_$ResponseModelImpl instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'statusMessage': instance.statusMessage,
      'headers': instance.headers,
      'body': instance.body,
      'timeMs': instance.timeMs,
      'sizeBytes': instance.sizeBytes,
      'testResults': instance.testResults,
      'error': instance.error,
    };
