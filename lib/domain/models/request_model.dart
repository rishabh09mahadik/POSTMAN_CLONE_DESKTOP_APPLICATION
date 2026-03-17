import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

// Trigger rebuild

part 'request_model.freezed.dart';
part 'request_model.g.dart';

enum HttpMethod { get, post, put, delete, patch, head, options }
enum BodyType { none, json, text, xml, formData, xWwwFormUrlEncoded }

@freezed
class RequestModel with _$RequestModel {
  const factory RequestModel({
    required String id,
    required String name,
    required HttpMethod method,
    required String url,
    String? collectionId,
    String? folderId,
    @Default([]) List<RequestHeaderModel> headers,
    @Default([]) List<RequestParamModel> params,
    @Default(BodyType.none) BodyType bodyType,
    String? bodyContent,
    @Default([]) List<FormDataFieldModel> formData,
    @Default([]) List<UrlEncodedFieldModel> urlEncodedData,
    AuthModel? auth,
    String? preRequestScript,
    String? testScript,
  }) = _RequestModel;

  factory RequestModel.fromJson(Map<String, dynamic> json) => _$RequestModelFromJson(json);
}

@freezed
class RequestHeaderModel with _$RequestHeaderModel {
  const factory RequestHeaderModel({
    required String key,
    required String value,
    @Default(true) bool isEnabled,
    String? description,
  }) = _RequestHeaderModel;

  factory RequestHeaderModel.fromJson(Map<String, dynamic> json) => _$RequestHeaderModelFromJson(json);
}

@freezed
class RequestParamModel with _$RequestParamModel {
  const factory RequestParamModel({
    required String key,
    required String value,
    @Default(true) bool isEnabled,
    String? description,
  }) = _RequestParamModel;

  factory RequestParamModel.fromJson(Map<String, dynamic> json) => _$RequestParamModelFromJson(json);
}

@freezed
class FormDataFieldModel with _$FormDataFieldModel {
  const factory FormDataFieldModel({
    required String key,
    required String value,
    required String type, // text or file
    @Default(true) bool isEnabled,
    String? description,
  }) = _FormDataFieldModel;

  factory FormDataFieldModel.fromJson(Map<String, dynamic> json) => _$FormDataFieldModelFromJson(json);
}

@freezed
class UrlEncodedFieldModel with _$UrlEncodedFieldModel {
  const factory UrlEncodedFieldModel({
    required String key,
    required String value,
    @Default(true) bool isEnabled,
    String? description,
  }) = _UrlEncodedFieldModel;

  factory UrlEncodedFieldModel.fromJson(Map<String, dynamic> json) => _$UrlEncodedFieldModelFromJson(json);
}

@freezed
class AuthModel with _$AuthModel {
  const factory AuthModel.none() = AuthNone;
  const factory AuthModel.bearer({required String token}) = AuthBearer;
  const factory AuthModel.basic({required String username, required String password}) = AuthBasic;
  const factory AuthModel.apiKey({required String key, required String value, required String location}) = AuthApiKey;

  factory AuthModel.fromJson(Map<String, dynamic> json) => _$AuthModelFromJson(json);
}
