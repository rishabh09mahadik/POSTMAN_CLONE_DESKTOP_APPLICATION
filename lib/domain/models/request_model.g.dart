// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RequestModelImpl _$$RequestModelImplFromJson(Map<String, dynamic> json) =>
    _$RequestModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      method: $enumDecode(_$HttpMethodEnumMap, json['method']),
      url: json['url'] as String,
      collectionId: json['collectionId'] as String?,
      folderId: json['folderId'] as String?,
      headers: (json['headers'] as List<dynamic>?)
              ?.map(
                  (e) => RequestHeaderModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      params: (json['params'] as List<dynamic>?)
              ?.map(
                  (e) => RequestParamModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      bodyType: $enumDecodeNullable(_$BodyTypeEnumMap, json['bodyType']) ??
          BodyType.none,
      bodyContent: json['bodyContent'] as String?,
      formData: (json['formData'] as List<dynamic>?)
              ?.map(
                  (e) => FormDataFieldModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      urlEncodedData: (json['urlEncodedData'] as List<dynamic>?)
              ?.map((e) =>
                  UrlEncodedFieldModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      auth: json['auth'] == null
          ? null
          : AuthModel.fromJson(json['auth'] as Map<String, dynamic>),
      preRequestScript: json['preRequestScript'] as String?,
      testScript: json['testScript'] as String?,
    );

Map<String, dynamic> _$$RequestModelImplToJson(_$RequestModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'method': _$HttpMethodEnumMap[instance.method]!,
      'url': instance.url,
      'collectionId': instance.collectionId,
      'folderId': instance.folderId,
      'headers': instance.headers,
      'params': instance.params,
      'bodyType': _$BodyTypeEnumMap[instance.bodyType]!,
      'bodyContent': instance.bodyContent,
      'formData': instance.formData,
      'urlEncodedData': instance.urlEncodedData,
      'auth': instance.auth,
      'preRequestScript': instance.preRequestScript,
      'testScript': instance.testScript,
    };

const _$HttpMethodEnumMap = {
  HttpMethod.get: 'get',
  HttpMethod.post: 'post',
  HttpMethod.put: 'put',
  HttpMethod.delete: 'delete',
  HttpMethod.patch: 'patch',
  HttpMethod.head: 'head',
  HttpMethod.options: 'options',
};

const _$BodyTypeEnumMap = {
  BodyType.none: 'none',
  BodyType.json: 'json',
  BodyType.text: 'text',
  BodyType.xml: 'xml',
  BodyType.formData: 'formData',
  BodyType.xWwwFormUrlEncoded: 'xWwwFormUrlEncoded',
};

_$RequestHeaderModelImpl _$$RequestHeaderModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RequestHeaderModelImpl(
      key: json['key'] as String,
      value: json['value'] as String,
      isEnabled: json['isEnabled'] as bool? ?? true,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$RequestHeaderModelImplToJson(
        _$RequestHeaderModelImpl instance) =>
    <String, dynamic>{
      'key': instance.key,
      'value': instance.value,
      'isEnabled': instance.isEnabled,
      'description': instance.description,
    };

_$RequestParamModelImpl _$$RequestParamModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RequestParamModelImpl(
      key: json['key'] as String,
      value: json['value'] as String,
      isEnabled: json['isEnabled'] as bool? ?? true,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$RequestParamModelImplToJson(
        _$RequestParamModelImpl instance) =>
    <String, dynamic>{
      'key': instance.key,
      'value': instance.value,
      'isEnabled': instance.isEnabled,
      'description': instance.description,
    };

_$FormDataFieldModelImpl _$$FormDataFieldModelImplFromJson(
        Map<String, dynamic> json) =>
    _$FormDataFieldModelImpl(
      key: json['key'] as String,
      value: json['value'] as String,
      type: json['type'] as String,
      isEnabled: json['isEnabled'] as bool? ?? true,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$FormDataFieldModelImplToJson(
        _$FormDataFieldModelImpl instance) =>
    <String, dynamic>{
      'key': instance.key,
      'value': instance.value,
      'type': instance.type,
      'isEnabled': instance.isEnabled,
      'description': instance.description,
    };

_$UrlEncodedFieldModelImpl _$$UrlEncodedFieldModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UrlEncodedFieldModelImpl(
      key: json['key'] as String,
      value: json['value'] as String,
      isEnabled: json['isEnabled'] as bool? ?? true,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$UrlEncodedFieldModelImplToJson(
        _$UrlEncodedFieldModelImpl instance) =>
    <String, dynamic>{
      'key': instance.key,
      'value': instance.value,
      'isEnabled': instance.isEnabled,
      'description': instance.description,
    };

_$AuthNoneImpl _$$AuthNoneImplFromJson(Map<String, dynamic> json) =>
    _$AuthNoneImpl(
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$AuthNoneImplToJson(_$AuthNoneImpl instance) =>
    <String, dynamic>{
      'runtimeType': instance.$type,
    };

_$AuthBearerImpl _$$AuthBearerImplFromJson(Map<String, dynamic> json) =>
    _$AuthBearerImpl(
      token: json['token'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$AuthBearerImplToJson(_$AuthBearerImpl instance) =>
    <String, dynamic>{
      'token': instance.token,
      'runtimeType': instance.$type,
    };

_$AuthBasicImpl _$$AuthBasicImplFromJson(Map<String, dynamic> json) =>
    _$AuthBasicImpl(
      username: json['username'] as String,
      password: json['password'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$AuthBasicImplToJson(_$AuthBasicImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'runtimeType': instance.$type,
    };

_$AuthApiKeyImpl _$$AuthApiKeyImplFromJson(Map<String, dynamic> json) =>
    _$AuthApiKeyImpl(
      key: json['key'] as String,
      value: json['value'] as String,
      location: json['location'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$AuthApiKeyImplToJson(_$AuthApiKeyImpl instance) =>
    <String, dynamic>{
      'key': instance.key,
      'value': instance.value,
      'location': instance.location,
      'runtimeType': instance.$type,
    };
