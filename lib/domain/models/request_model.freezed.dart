// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RequestModel _$RequestModelFromJson(Map<String, dynamic> json) {
  return _RequestModel.fromJson(json);
}

/// @nodoc
mixin _$RequestModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  HttpMethod get method => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String? get collectionId => throw _privateConstructorUsedError;
  String? get folderId => throw _privateConstructorUsedError;
  List<RequestHeaderModel> get headers => throw _privateConstructorUsedError;
  List<RequestParamModel> get params => throw _privateConstructorUsedError;
  BodyType get bodyType => throw _privateConstructorUsedError;
  String? get bodyContent => throw _privateConstructorUsedError;
  List<FormDataFieldModel> get formData => throw _privateConstructorUsedError;
  List<UrlEncodedFieldModel> get urlEncodedData =>
      throw _privateConstructorUsedError;
  AuthModel? get auth => throw _privateConstructorUsedError;
  String? get preRequestScript => throw _privateConstructorUsedError;
  String? get testScript => throw _privateConstructorUsedError;

  /// Serializes this RequestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RequestModelCopyWith<RequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RequestModelCopyWith<$Res> {
  factory $RequestModelCopyWith(
          RequestModel value, $Res Function(RequestModel) then) =
      _$RequestModelCopyWithImpl<$Res, RequestModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      HttpMethod method,
      String url,
      String? collectionId,
      String? folderId,
      List<RequestHeaderModel> headers,
      List<RequestParamModel> params,
      BodyType bodyType,
      String? bodyContent,
      List<FormDataFieldModel> formData,
      List<UrlEncodedFieldModel> urlEncodedData,
      AuthModel? auth,
      String? preRequestScript,
      String? testScript});

  $AuthModelCopyWith<$Res>? get auth;
}

/// @nodoc
class _$RequestModelCopyWithImpl<$Res, $Val extends RequestModel>
    implements $RequestModelCopyWith<$Res> {
  _$RequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? method = null,
    Object? url = null,
    Object? collectionId = freezed,
    Object? folderId = freezed,
    Object? headers = null,
    Object? params = null,
    Object? bodyType = null,
    Object? bodyContent = freezed,
    Object? formData = null,
    Object? urlEncodedData = null,
    Object? auth = freezed,
    Object? preRequestScript = freezed,
    Object? testScript = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      method: null == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as HttpMethod,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      collectionId: freezed == collectionId
          ? _value.collectionId
          : collectionId // ignore: cast_nullable_to_non_nullable
              as String?,
      folderId: freezed == folderId
          ? _value.folderId
          : folderId // ignore: cast_nullable_to_non_nullable
              as String?,
      headers: null == headers
          ? _value.headers
          : headers // ignore: cast_nullable_to_non_nullable
              as List<RequestHeaderModel>,
      params: null == params
          ? _value.params
          : params // ignore: cast_nullable_to_non_nullable
              as List<RequestParamModel>,
      bodyType: null == bodyType
          ? _value.bodyType
          : bodyType // ignore: cast_nullable_to_non_nullable
              as BodyType,
      bodyContent: freezed == bodyContent
          ? _value.bodyContent
          : bodyContent // ignore: cast_nullable_to_non_nullable
              as String?,
      formData: null == formData
          ? _value.formData
          : formData // ignore: cast_nullable_to_non_nullable
              as List<FormDataFieldModel>,
      urlEncodedData: null == urlEncodedData
          ? _value.urlEncodedData
          : urlEncodedData // ignore: cast_nullable_to_non_nullable
              as List<UrlEncodedFieldModel>,
      auth: freezed == auth
          ? _value.auth
          : auth // ignore: cast_nullable_to_non_nullable
              as AuthModel?,
      preRequestScript: freezed == preRequestScript
          ? _value.preRequestScript
          : preRequestScript // ignore: cast_nullable_to_non_nullable
              as String?,
      testScript: freezed == testScript
          ? _value.testScript
          : testScript // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of RequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthModelCopyWith<$Res>? get auth {
    if (_value.auth == null) {
      return null;
    }

    return $AuthModelCopyWith<$Res>(_value.auth!, (value) {
      return _then(_value.copyWith(auth: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RequestModelImplCopyWith<$Res>
    implements $RequestModelCopyWith<$Res> {
  factory _$$RequestModelImplCopyWith(
          _$RequestModelImpl value, $Res Function(_$RequestModelImpl) then) =
      __$$RequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      HttpMethod method,
      String url,
      String? collectionId,
      String? folderId,
      List<RequestHeaderModel> headers,
      List<RequestParamModel> params,
      BodyType bodyType,
      String? bodyContent,
      List<FormDataFieldModel> formData,
      List<UrlEncodedFieldModel> urlEncodedData,
      AuthModel? auth,
      String? preRequestScript,
      String? testScript});

  @override
  $AuthModelCopyWith<$Res>? get auth;
}

/// @nodoc
class __$$RequestModelImplCopyWithImpl<$Res>
    extends _$RequestModelCopyWithImpl<$Res, _$RequestModelImpl>
    implements _$$RequestModelImplCopyWith<$Res> {
  __$$RequestModelImplCopyWithImpl(
      _$RequestModelImpl _value, $Res Function(_$RequestModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? method = null,
    Object? url = null,
    Object? collectionId = freezed,
    Object? folderId = freezed,
    Object? headers = null,
    Object? params = null,
    Object? bodyType = null,
    Object? bodyContent = freezed,
    Object? formData = null,
    Object? urlEncodedData = null,
    Object? auth = freezed,
    Object? preRequestScript = freezed,
    Object? testScript = freezed,
  }) {
    return _then(_$RequestModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      method: null == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as HttpMethod,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      collectionId: freezed == collectionId
          ? _value.collectionId
          : collectionId // ignore: cast_nullable_to_non_nullable
              as String?,
      folderId: freezed == folderId
          ? _value.folderId
          : folderId // ignore: cast_nullable_to_non_nullable
              as String?,
      headers: null == headers
          ? _value._headers
          : headers // ignore: cast_nullable_to_non_nullable
              as List<RequestHeaderModel>,
      params: null == params
          ? _value._params
          : params // ignore: cast_nullable_to_non_nullable
              as List<RequestParamModel>,
      bodyType: null == bodyType
          ? _value.bodyType
          : bodyType // ignore: cast_nullable_to_non_nullable
              as BodyType,
      bodyContent: freezed == bodyContent
          ? _value.bodyContent
          : bodyContent // ignore: cast_nullable_to_non_nullable
              as String?,
      formData: null == formData
          ? _value._formData
          : formData // ignore: cast_nullable_to_non_nullable
              as List<FormDataFieldModel>,
      urlEncodedData: null == urlEncodedData
          ? _value._urlEncodedData
          : urlEncodedData // ignore: cast_nullable_to_non_nullable
              as List<UrlEncodedFieldModel>,
      auth: freezed == auth
          ? _value.auth
          : auth // ignore: cast_nullable_to_non_nullable
              as AuthModel?,
      preRequestScript: freezed == preRequestScript
          ? _value.preRequestScript
          : preRequestScript // ignore: cast_nullable_to_non_nullable
              as String?,
      testScript: freezed == testScript
          ? _value.testScript
          : testScript // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RequestModelImpl with DiagnosticableTreeMixin implements _RequestModel {
  const _$RequestModelImpl(
      {required this.id,
      required this.name,
      required this.method,
      required this.url,
      this.collectionId,
      this.folderId,
      final List<RequestHeaderModel> headers = const [],
      final List<RequestParamModel> params = const [],
      this.bodyType = BodyType.none,
      this.bodyContent,
      final List<FormDataFieldModel> formData = const [],
      final List<UrlEncodedFieldModel> urlEncodedData = const [],
      this.auth,
      this.preRequestScript,
      this.testScript})
      : _headers = headers,
        _params = params,
        _formData = formData,
        _urlEncodedData = urlEncodedData;

  factory _$RequestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RequestModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final HttpMethod method;
  @override
  final String url;
  @override
  final String? collectionId;
  @override
  final String? folderId;
  final List<RequestHeaderModel> _headers;
  @override
  @JsonKey()
  List<RequestHeaderModel> get headers {
    if (_headers is EqualUnmodifiableListView) return _headers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_headers);
  }

  final List<RequestParamModel> _params;
  @override
  @JsonKey()
  List<RequestParamModel> get params {
    if (_params is EqualUnmodifiableListView) return _params;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_params);
  }

  @override
  @JsonKey()
  final BodyType bodyType;
  @override
  final String? bodyContent;
  final List<FormDataFieldModel> _formData;
  @override
  @JsonKey()
  List<FormDataFieldModel> get formData {
    if (_formData is EqualUnmodifiableListView) return _formData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_formData);
  }

  final List<UrlEncodedFieldModel> _urlEncodedData;
  @override
  @JsonKey()
  List<UrlEncodedFieldModel> get urlEncodedData {
    if (_urlEncodedData is EqualUnmodifiableListView) return _urlEncodedData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_urlEncodedData);
  }

  @override
  final AuthModel? auth;
  @override
  final String? preRequestScript;
  @override
  final String? testScript;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RequestModel(id: $id, name: $name, method: $method, url: $url, collectionId: $collectionId, folderId: $folderId, headers: $headers, params: $params, bodyType: $bodyType, bodyContent: $bodyContent, formData: $formData, urlEncodedData: $urlEncodedData, auth: $auth, preRequestScript: $preRequestScript, testScript: $testScript)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'RequestModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('method', method))
      ..add(DiagnosticsProperty('url', url))
      ..add(DiagnosticsProperty('collectionId', collectionId))
      ..add(DiagnosticsProperty('folderId', folderId))
      ..add(DiagnosticsProperty('headers', headers))
      ..add(DiagnosticsProperty('params', params))
      ..add(DiagnosticsProperty('bodyType', bodyType))
      ..add(DiagnosticsProperty('bodyContent', bodyContent))
      ..add(DiagnosticsProperty('formData', formData))
      ..add(DiagnosticsProperty('urlEncodedData', urlEncodedData))
      ..add(DiagnosticsProperty('auth', auth))
      ..add(DiagnosticsProperty('preRequestScript', preRequestScript))
      ..add(DiagnosticsProperty('testScript', testScript));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.collectionId, collectionId) ||
                other.collectionId == collectionId) &&
            (identical(other.folderId, folderId) ||
                other.folderId == folderId) &&
            const DeepCollectionEquality().equals(other._headers, _headers) &&
            const DeepCollectionEquality().equals(other._params, _params) &&
            (identical(other.bodyType, bodyType) ||
                other.bodyType == bodyType) &&
            (identical(other.bodyContent, bodyContent) ||
                other.bodyContent == bodyContent) &&
            const DeepCollectionEquality().equals(other._formData, _formData) &&
            const DeepCollectionEquality()
                .equals(other._urlEncodedData, _urlEncodedData) &&
            (identical(other.auth, auth) || other.auth == auth) &&
            (identical(other.preRequestScript, preRequestScript) ||
                other.preRequestScript == preRequestScript) &&
            (identical(other.testScript, testScript) ||
                other.testScript == testScript));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      method,
      url,
      collectionId,
      folderId,
      const DeepCollectionEquality().hash(_headers),
      const DeepCollectionEquality().hash(_params),
      bodyType,
      bodyContent,
      const DeepCollectionEquality().hash(_formData),
      const DeepCollectionEquality().hash(_urlEncodedData),
      auth,
      preRequestScript,
      testScript);

  /// Create a copy of RequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RequestModelImplCopyWith<_$RequestModelImpl> get copyWith =>
      __$$RequestModelImplCopyWithImpl<_$RequestModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RequestModelImplToJson(
      this,
    );
  }
}

abstract class _RequestModel implements RequestModel {
  const factory _RequestModel(
      {required final String id,
      required final String name,
      required final HttpMethod method,
      required final String url,
      final String? collectionId,
      final String? folderId,
      final List<RequestHeaderModel> headers,
      final List<RequestParamModel> params,
      final BodyType bodyType,
      final String? bodyContent,
      final List<FormDataFieldModel> formData,
      final List<UrlEncodedFieldModel> urlEncodedData,
      final AuthModel? auth,
      final String? preRequestScript,
      final String? testScript}) = _$RequestModelImpl;

  factory _RequestModel.fromJson(Map<String, dynamic> json) =
      _$RequestModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  HttpMethod get method;
  @override
  String get url;
  @override
  String? get collectionId;
  @override
  String? get folderId;
  @override
  List<RequestHeaderModel> get headers;
  @override
  List<RequestParamModel> get params;
  @override
  BodyType get bodyType;
  @override
  String? get bodyContent;
  @override
  List<FormDataFieldModel> get formData;
  @override
  List<UrlEncodedFieldModel> get urlEncodedData;
  @override
  AuthModel? get auth;
  @override
  String? get preRequestScript;
  @override
  String? get testScript;

  /// Create a copy of RequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RequestModelImplCopyWith<_$RequestModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RequestHeaderModel _$RequestHeaderModelFromJson(Map<String, dynamic> json) {
  return _RequestHeaderModel.fromJson(json);
}

/// @nodoc
mixin _$RequestHeaderModel {
  String get key => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  bool get isEnabled => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this RequestHeaderModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RequestHeaderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RequestHeaderModelCopyWith<RequestHeaderModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RequestHeaderModelCopyWith<$Res> {
  factory $RequestHeaderModelCopyWith(
          RequestHeaderModel value, $Res Function(RequestHeaderModel) then) =
      _$RequestHeaderModelCopyWithImpl<$Res, RequestHeaderModel>;
  @useResult
  $Res call({String key, String value, bool isEnabled, String? description});
}

/// @nodoc
class _$RequestHeaderModelCopyWithImpl<$Res, $Val extends RequestHeaderModel>
    implements $RequestHeaderModelCopyWith<$Res> {
  _$RequestHeaderModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RequestHeaderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? isEnabled = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RequestHeaderModelImplCopyWith<$Res>
    implements $RequestHeaderModelCopyWith<$Res> {
  factory _$$RequestHeaderModelImplCopyWith(_$RequestHeaderModelImpl value,
          $Res Function(_$RequestHeaderModelImpl) then) =
      __$$RequestHeaderModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, String value, bool isEnabled, String? description});
}

/// @nodoc
class __$$RequestHeaderModelImplCopyWithImpl<$Res>
    extends _$RequestHeaderModelCopyWithImpl<$Res, _$RequestHeaderModelImpl>
    implements _$$RequestHeaderModelImplCopyWith<$Res> {
  __$$RequestHeaderModelImplCopyWithImpl(_$RequestHeaderModelImpl _value,
      $Res Function(_$RequestHeaderModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RequestHeaderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? isEnabled = null,
    Object? description = freezed,
  }) {
    return _then(_$RequestHeaderModelImpl(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RequestHeaderModelImpl
    with DiagnosticableTreeMixin
    implements _RequestHeaderModel {
  const _$RequestHeaderModelImpl(
      {required this.key,
      required this.value,
      this.isEnabled = true,
      this.description});

  factory _$RequestHeaderModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RequestHeaderModelImplFromJson(json);

  @override
  final String key;
  @override
  final String value;
  @override
  @JsonKey()
  final bool isEnabled;
  @override
  final String? description;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RequestHeaderModel(key: $key, value: $value, isEnabled: $isEnabled, description: $description)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'RequestHeaderModel'))
      ..add(DiagnosticsProperty('key', key))
      ..add(DiagnosticsProperty('value', value))
      ..add(DiagnosticsProperty('isEnabled', isEnabled))
      ..add(DiagnosticsProperty('description', description));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestHeaderModelImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, key, value, isEnabled, description);

  /// Create a copy of RequestHeaderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RequestHeaderModelImplCopyWith<_$RequestHeaderModelImpl> get copyWith =>
      __$$RequestHeaderModelImplCopyWithImpl<_$RequestHeaderModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RequestHeaderModelImplToJson(
      this,
    );
  }
}

abstract class _RequestHeaderModel implements RequestHeaderModel {
  const factory _RequestHeaderModel(
      {required final String key,
      required final String value,
      final bool isEnabled,
      final String? description}) = _$RequestHeaderModelImpl;

  factory _RequestHeaderModel.fromJson(Map<String, dynamic> json) =
      _$RequestHeaderModelImpl.fromJson;

  @override
  String get key;
  @override
  String get value;
  @override
  bool get isEnabled;
  @override
  String? get description;

  /// Create a copy of RequestHeaderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RequestHeaderModelImplCopyWith<_$RequestHeaderModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RequestParamModel _$RequestParamModelFromJson(Map<String, dynamic> json) {
  return _RequestParamModel.fromJson(json);
}

/// @nodoc
mixin _$RequestParamModel {
  String get key => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  bool get isEnabled => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this RequestParamModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RequestParamModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RequestParamModelCopyWith<RequestParamModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RequestParamModelCopyWith<$Res> {
  factory $RequestParamModelCopyWith(
          RequestParamModel value, $Res Function(RequestParamModel) then) =
      _$RequestParamModelCopyWithImpl<$Res, RequestParamModel>;
  @useResult
  $Res call({String key, String value, bool isEnabled, String? description});
}

/// @nodoc
class _$RequestParamModelCopyWithImpl<$Res, $Val extends RequestParamModel>
    implements $RequestParamModelCopyWith<$Res> {
  _$RequestParamModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RequestParamModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? isEnabled = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RequestParamModelImplCopyWith<$Res>
    implements $RequestParamModelCopyWith<$Res> {
  factory _$$RequestParamModelImplCopyWith(_$RequestParamModelImpl value,
          $Res Function(_$RequestParamModelImpl) then) =
      __$$RequestParamModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, String value, bool isEnabled, String? description});
}

/// @nodoc
class __$$RequestParamModelImplCopyWithImpl<$Res>
    extends _$RequestParamModelCopyWithImpl<$Res, _$RequestParamModelImpl>
    implements _$$RequestParamModelImplCopyWith<$Res> {
  __$$RequestParamModelImplCopyWithImpl(_$RequestParamModelImpl _value,
      $Res Function(_$RequestParamModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RequestParamModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? isEnabled = null,
    Object? description = freezed,
  }) {
    return _then(_$RequestParamModelImpl(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RequestParamModelImpl
    with DiagnosticableTreeMixin
    implements _RequestParamModel {
  const _$RequestParamModelImpl(
      {required this.key,
      required this.value,
      this.isEnabled = true,
      this.description});

  factory _$RequestParamModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RequestParamModelImplFromJson(json);

  @override
  final String key;
  @override
  final String value;
  @override
  @JsonKey()
  final bool isEnabled;
  @override
  final String? description;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RequestParamModel(key: $key, value: $value, isEnabled: $isEnabled, description: $description)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'RequestParamModel'))
      ..add(DiagnosticsProperty('key', key))
      ..add(DiagnosticsProperty('value', value))
      ..add(DiagnosticsProperty('isEnabled', isEnabled))
      ..add(DiagnosticsProperty('description', description));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestParamModelImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, key, value, isEnabled, description);

  /// Create a copy of RequestParamModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RequestParamModelImplCopyWith<_$RequestParamModelImpl> get copyWith =>
      __$$RequestParamModelImplCopyWithImpl<_$RequestParamModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RequestParamModelImplToJson(
      this,
    );
  }
}

abstract class _RequestParamModel implements RequestParamModel {
  const factory _RequestParamModel(
      {required final String key,
      required final String value,
      final bool isEnabled,
      final String? description}) = _$RequestParamModelImpl;

  factory _RequestParamModel.fromJson(Map<String, dynamic> json) =
      _$RequestParamModelImpl.fromJson;

  @override
  String get key;
  @override
  String get value;
  @override
  bool get isEnabled;
  @override
  String? get description;

  /// Create a copy of RequestParamModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RequestParamModelImplCopyWith<_$RequestParamModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FormDataFieldModel _$FormDataFieldModelFromJson(Map<String, dynamic> json) {
  return _FormDataFieldModel.fromJson(json);
}

/// @nodoc
mixin _$FormDataFieldModel {
  String get key => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError; // text or file
  bool get isEnabled => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this FormDataFieldModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FormDataFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FormDataFieldModelCopyWith<FormDataFieldModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FormDataFieldModelCopyWith<$Res> {
  factory $FormDataFieldModelCopyWith(
          FormDataFieldModel value, $Res Function(FormDataFieldModel) then) =
      _$FormDataFieldModelCopyWithImpl<$Res, FormDataFieldModel>;
  @useResult
  $Res call(
      {String key,
      String value,
      String type,
      bool isEnabled,
      String? description});
}

/// @nodoc
class _$FormDataFieldModelCopyWithImpl<$Res, $Val extends FormDataFieldModel>
    implements $FormDataFieldModelCopyWith<$Res> {
  _$FormDataFieldModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FormDataFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? type = null,
    Object? isEnabled = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FormDataFieldModelImplCopyWith<$Res>
    implements $FormDataFieldModelCopyWith<$Res> {
  factory _$$FormDataFieldModelImplCopyWith(_$FormDataFieldModelImpl value,
          $Res Function(_$FormDataFieldModelImpl) then) =
      __$$FormDataFieldModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String key,
      String value,
      String type,
      bool isEnabled,
      String? description});
}

/// @nodoc
class __$$FormDataFieldModelImplCopyWithImpl<$Res>
    extends _$FormDataFieldModelCopyWithImpl<$Res, _$FormDataFieldModelImpl>
    implements _$$FormDataFieldModelImplCopyWith<$Res> {
  __$$FormDataFieldModelImplCopyWithImpl(_$FormDataFieldModelImpl _value,
      $Res Function(_$FormDataFieldModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of FormDataFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? type = null,
    Object? isEnabled = null,
    Object? description = freezed,
  }) {
    return _then(_$FormDataFieldModelImpl(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FormDataFieldModelImpl
    with DiagnosticableTreeMixin
    implements _FormDataFieldModel {
  const _$FormDataFieldModelImpl(
      {required this.key,
      required this.value,
      required this.type,
      this.isEnabled = true,
      this.description});

  factory _$FormDataFieldModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FormDataFieldModelImplFromJson(json);

  @override
  final String key;
  @override
  final String value;
  @override
  final String type;
// text or file
  @override
  @JsonKey()
  final bool isEnabled;
  @override
  final String? description;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'FormDataFieldModel(key: $key, value: $value, type: $type, isEnabled: $isEnabled, description: $description)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'FormDataFieldModel'))
      ..add(DiagnosticsProperty('key', key))
      ..add(DiagnosticsProperty('value', value))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('isEnabled', isEnabled))
      ..add(DiagnosticsProperty('description', description));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FormDataFieldModelImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, key, value, type, isEnabled, description);

  /// Create a copy of FormDataFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FormDataFieldModelImplCopyWith<_$FormDataFieldModelImpl> get copyWith =>
      __$$FormDataFieldModelImplCopyWithImpl<_$FormDataFieldModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FormDataFieldModelImplToJson(
      this,
    );
  }
}

abstract class _FormDataFieldModel implements FormDataFieldModel {
  const factory _FormDataFieldModel(
      {required final String key,
      required final String value,
      required final String type,
      final bool isEnabled,
      final String? description}) = _$FormDataFieldModelImpl;

  factory _FormDataFieldModel.fromJson(Map<String, dynamic> json) =
      _$FormDataFieldModelImpl.fromJson;

  @override
  String get key;
  @override
  String get value;
  @override
  String get type; // text or file
  @override
  bool get isEnabled;
  @override
  String? get description;

  /// Create a copy of FormDataFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FormDataFieldModelImplCopyWith<_$FormDataFieldModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UrlEncodedFieldModel _$UrlEncodedFieldModelFromJson(Map<String, dynamic> json) {
  return _UrlEncodedFieldModel.fromJson(json);
}

/// @nodoc
mixin _$UrlEncodedFieldModel {
  String get key => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  bool get isEnabled => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this UrlEncodedFieldModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UrlEncodedFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UrlEncodedFieldModelCopyWith<UrlEncodedFieldModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UrlEncodedFieldModelCopyWith<$Res> {
  factory $UrlEncodedFieldModelCopyWith(UrlEncodedFieldModel value,
          $Res Function(UrlEncodedFieldModel) then) =
      _$UrlEncodedFieldModelCopyWithImpl<$Res, UrlEncodedFieldModel>;
  @useResult
  $Res call({String key, String value, bool isEnabled, String? description});
}

/// @nodoc
class _$UrlEncodedFieldModelCopyWithImpl<$Res,
        $Val extends UrlEncodedFieldModel>
    implements $UrlEncodedFieldModelCopyWith<$Res> {
  _$UrlEncodedFieldModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UrlEncodedFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? isEnabled = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UrlEncodedFieldModelImplCopyWith<$Res>
    implements $UrlEncodedFieldModelCopyWith<$Res> {
  factory _$$UrlEncodedFieldModelImplCopyWith(_$UrlEncodedFieldModelImpl value,
          $Res Function(_$UrlEncodedFieldModelImpl) then) =
      __$$UrlEncodedFieldModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, String value, bool isEnabled, String? description});
}

/// @nodoc
class __$$UrlEncodedFieldModelImplCopyWithImpl<$Res>
    extends _$UrlEncodedFieldModelCopyWithImpl<$Res, _$UrlEncodedFieldModelImpl>
    implements _$$UrlEncodedFieldModelImplCopyWith<$Res> {
  __$$UrlEncodedFieldModelImplCopyWithImpl(_$UrlEncodedFieldModelImpl _value,
      $Res Function(_$UrlEncodedFieldModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UrlEncodedFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? isEnabled = null,
    Object? description = freezed,
  }) {
    return _then(_$UrlEncodedFieldModelImpl(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      isEnabled: null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UrlEncodedFieldModelImpl
    with DiagnosticableTreeMixin
    implements _UrlEncodedFieldModel {
  const _$UrlEncodedFieldModelImpl(
      {required this.key,
      required this.value,
      this.isEnabled = true,
      this.description});

  factory _$UrlEncodedFieldModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UrlEncodedFieldModelImplFromJson(json);

  @override
  final String key;
  @override
  final String value;
  @override
  @JsonKey()
  final bool isEnabled;
  @override
  final String? description;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'UrlEncodedFieldModel(key: $key, value: $value, isEnabled: $isEnabled, description: $description)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'UrlEncodedFieldModel'))
      ..add(DiagnosticsProperty('key', key))
      ..add(DiagnosticsProperty('value', value))
      ..add(DiagnosticsProperty('isEnabled', isEnabled))
      ..add(DiagnosticsProperty('description', description));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UrlEncodedFieldModelImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, key, value, isEnabled, description);

  /// Create a copy of UrlEncodedFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UrlEncodedFieldModelImplCopyWith<_$UrlEncodedFieldModelImpl>
      get copyWith =>
          __$$UrlEncodedFieldModelImplCopyWithImpl<_$UrlEncodedFieldModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UrlEncodedFieldModelImplToJson(
      this,
    );
  }
}

abstract class _UrlEncodedFieldModel implements UrlEncodedFieldModel {
  const factory _UrlEncodedFieldModel(
      {required final String key,
      required final String value,
      final bool isEnabled,
      final String? description}) = _$UrlEncodedFieldModelImpl;

  factory _UrlEncodedFieldModel.fromJson(Map<String, dynamic> json) =
      _$UrlEncodedFieldModelImpl.fromJson;

  @override
  String get key;
  @override
  String get value;
  @override
  bool get isEnabled;
  @override
  String? get description;

  /// Create a copy of UrlEncodedFieldModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UrlEncodedFieldModelImplCopyWith<_$UrlEncodedFieldModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AuthModel _$AuthModelFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'none':
      return AuthNone.fromJson(json);
    case 'bearer':
      return AuthBearer.fromJson(json);
    case 'basic':
      return AuthBasic.fromJson(json);
    case 'apiKey':
      return AuthApiKey.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'AuthModel',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$AuthModel {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() none,
    required TResult Function(String token) bearer,
    required TResult Function(String username, String password) basic,
    required TResult Function(String key, String value, String location) apiKey,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? none,
    TResult? Function(String token)? bearer,
    TResult? Function(String username, String password)? basic,
    TResult? Function(String key, String value, String location)? apiKey,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? none,
    TResult Function(String token)? bearer,
    TResult Function(String username, String password)? basic,
    TResult Function(String key, String value, String location)? apiKey,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthNone value) none,
    required TResult Function(AuthBearer value) bearer,
    required TResult Function(AuthBasic value) basic,
    required TResult Function(AuthApiKey value) apiKey,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthNone value)? none,
    TResult? Function(AuthBearer value)? bearer,
    TResult? Function(AuthBasic value)? basic,
    TResult? Function(AuthApiKey value)? apiKey,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthNone value)? none,
    TResult Function(AuthBearer value)? bearer,
    TResult Function(AuthBasic value)? basic,
    TResult Function(AuthApiKey value)? apiKey,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this AuthModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthModelCopyWith<$Res> {
  factory $AuthModelCopyWith(AuthModel value, $Res Function(AuthModel) then) =
      _$AuthModelCopyWithImpl<$Res, AuthModel>;
}

/// @nodoc
class _$AuthModelCopyWithImpl<$Res, $Val extends AuthModel>
    implements $AuthModelCopyWith<$Res> {
  _$AuthModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AuthNoneImplCopyWith<$Res> {
  factory _$$AuthNoneImplCopyWith(
          _$AuthNoneImpl value, $Res Function(_$AuthNoneImpl) then) =
      __$$AuthNoneImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthNoneImplCopyWithImpl<$Res>
    extends _$AuthModelCopyWithImpl<$Res, _$AuthNoneImpl>
    implements _$$AuthNoneImplCopyWith<$Res> {
  __$$AuthNoneImplCopyWithImpl(
      _$AuthNoneImpl _value, $Res Function(_$AuthNoneImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
@JsonSerializable()
class _$AuthNoneImpl with DiagnosticableTreeMixin implements AuthNone {
  const _$AuthNoneImpl({final String? $type}) : $type = $type ?? 'none';

  factory _$AuthNoneImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthNoneImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthModel.none()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'AuthModel.none'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AuthNoneImpl);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() none,
    required TResult Function(String token) bearer,
    required TResult Function(String username, String password) basic,
    required TResult Function(String key, String value, String location) apiKey,
  }) {
    return none();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? none,
    TResult? Function(String token)? bearer,
    TResult? Function(String username, String password)? basic,
    TResult? Function(String key, String value, String location)? apiKey,
  }) {
    return none?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? none,
    TResult Function(String token)? bearer,
    TResult Function(String username, String password)? basic,
    TResult Function(String key, String value, String location)? apiKey,
    required TResult orElse(),
  }) {
    if (none != null) {
      return none();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthNone value) none,
    required TResult Function(AuthBearer value) bearer,
    required TResult Function(AuthBasic value) basic,
    required TResult Function(AuthApiKey value) apiKey,
  }) {
    return none(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthNone value)? none,
    TResult? Function(AuthBearer value)? bearer,
    TResult? Function(AuthBasic value)? basic,
    TResult? Function(AuthApiKey value)? apiKey,
  }) {
    return none?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthNone value)? none,
    TResult Function(AuthBearer value)? bearer,
    TResult Function(AuthBasic value)? basic,
    TResult Function(AuthApiKey value)? apiKey,
    required TResult orElse(),
  }) {
    if (none != null) {
      return none(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthNoneImplToJson(
      this,
    );
  }
}

abstract class AuthNone implements AuthModel {
  const factory AuthNone() = _$AuthNoneImpl;

  factory AuthNone.fromJson(Map<String, dynamic> json) =
      _$AuthNoneImpl.fromJson;
}

/// @nodoc
abstract class _$$AuthBearerImplCopyWith<$Res> {
  factory _$$AuthBearerImplCopyWith(
          _$AuthBearerImpl value, $Res Function(_$AuthBearerImpl) then) =
      __$$AuthBearerImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String token});
}

/// @nodoc
class __$$AuthBearerImplCopyWithImpl<$Res>
    extends _$AuthModelCopyWithImpl<$Res, _$AuthBearerImpl>
    implements _$$AuthBearerImplCopyWith<$Res> {
  __$$AuthBearerImplCopyWithImpl(
      _$AuthBearerImpl _value, $Res Function(_$AuthBearerImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
  }) {
    return _then(_$AuthBearerImpl(
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthBearerImpl with DiagnosticableTreeMixin implements AuthBearer {
  const _$AuthBearerImpl({required this.token, final String? $type})
      : $type = $type ?? 'bearer';

  factory _$AuthBearerImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthBearerImplFromJson(json);

  @override
  final String token;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthModel.bearer(token: $token)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthModel.bearer'))
      ..add(DiagnosticsProperty('token', token));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthBearerImpl &&
            (identical(other.token, token) || other.token == token));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, token);

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthBearerImplCopyWith<_$AuthBearerImpl> get copyWith =>
      __$$AuthBearerImplCopyWithImpl<_$AuthBearerImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() none,
    required TResult Function(String token) bearer,
    required TResult Function(String username, String password) basic,
    required TResult Function(String key, String value, String location) apiKey,
  }) {
    return bearer(token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? none,
    TResult? Function(String token)? bearer,
    TResult? Function(String username, String password)? basic,
    TResult? Function(String key, String value, String location)? apiKey,
  }) {
    return bearer?.call(token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? none,
    TResult Function(String token)? bearer,
    TResult Function(String username, String password)? basic,
    TResult Function(String key, String value, String location)? apiKey,
    required TResult orElse(),
  }) {
    if (bearer != null) {
      return bearer(token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthNone value) none,
    required TResult Function(AuthBearer value) bearer,
    required TResult Function(AuthBasic value) basic,
    required TResult Function(AuthApiKey value) apiKey,
  }) {
    return bearer(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthNone value)? none,
    TResult? Function(AuthBearer value)? bearer,
    TResult? Function(AuthBasic value)? basic,
    TResult? Function(AuthApiKey value)? apiKey,
  }) {
    return bearer?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthNone value)? none,
    TResult Function(AuthBearer value)? bearer,
    TResult Function(AuthBasic value)? basic,
    TResult Function(AuthApiKey value)? apiKey,
    required TResult orElse(),
  }) {
    if (bearer != null) {
      return bearer(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthBearerImplToJson(
      this,
    );
  }
}

abstract class AuthBearer implements AuthModel {
  const factory AuthBearer({required final String token}) = _$AuthBearerImpl;

  factory AuthBearer.fromJson(Map<String, dynamic> json) =
      _$AuthBearerImpl.fromJson;

  String get token;

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthBearerImplCopyWith<_$AuthBearerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthBasicImplCopyWith<$Res> {
  factory _$$AuthBasicImplCopyWith(
          _$AuthBasicImpl value, $Res Function(_$AuthBasicImpl) then) =
      __$$AuthBasicImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String username, String password});
}

/// @nodoc
class __$$AuthBasicImplCopyWithImpl<$Res>
    extends _$AuthModelCopyWithImpl<$Res, _$AuthBasicImpl>
    implements _$$AuthBasicImplCopyWith<$Res> {
  __$$AuthBasicImplCopyWithImpl(
      _$AuthBasicImpl _value, $Res Function(_$AuthBasicImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? password = null,
  }) {
    return _then(_$AuthBasicImpl(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthBasicImpl with DiagnosticableTreeMixin implements AuthBasic {
  const _$AuthBasicImpl(
      {required this.username, required this.password, final String? $type})
      : $type = $type ?? 'basic';

  factory _$AuthBasicImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthBasicImplFromJson(json);

  @override
  final String username;
  @override
  final String password;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthModel.basic(username: $username, password: $password)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthModel.basic'))
      ..add(DiagnosticsProperty('username', username))
      ..add(DiagnosticsProperty('password', password));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthBasicImpl &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, username, password);

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthBasicImplCopyWith<_$AuthBasicImpl> get copyWith =>
      __$$AuthBasicImplCopyWithImpl<_$AuthBasicImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() none,
    required TResult Function(String token) bearer,
    required TResult Function(String username, String password) basic,
    required TResult Function(String key, String value, String location) apiKey,
  }) {
    return basic(username, password);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? none,
    TResult? Function(String token)? bearer,
    TResult? Function(String username, String password)? basic,
    TResult? Function(String key, String value, String location)? apiKey,
  }) {
    return basic?.call(username, password);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? none,
    TResult Function(String token)? bearer,
    TResult Function(String username, String password)? basic,
    TResult Function(String key, String value, String location)? apiKey,
    required TResult orElse(),
  }) {
    if (basic != null) {
      return basic(username, password);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthNone value) none,
    required TResult Function(AuthBearer value) bearer,
    required TResult Function(AuthBasic value) basic,
    required TResult Function(AuthApiKey value) apiKey,
  }) {
    return basic(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthNone value)? none,
    TResult? Function(AuthBearer value)? bearer,
    TResult? Function(AuthBasic value)? basic,
    TResult? Function(AuthApiKey value)? apiKey,
  }) {
    return basic?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthNone value)? none,
    TResult Function(AuthBearer value)? bearer,
    TResult Function(AuthBasic value)? basic,
    TResult Function(AuthApiKey value)? apiKey,
    required TResult orElse(),
  }) {
    if (basic != null) {
      return basic(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthBasicImplToJson(
      this,
    );
  }
}

abstract class AuthBasic implements AuthModel {
  const factory AuthBasic(
      {required final String username,
      required final String password}) = _$AuthBasicImpl;

  factory AuthBasic.fromJson(Map<String, dynamic> json) =
      _$AuthBasicImpl.fromJson;

  String get username;
  String get password;

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthBasicImplCopyWith<_$AuthBasicImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthApiKeyImplCopyWith<$Res> {
  factory _$$AuthApiKeyImplCopyWith(
          _$AuthApiKeyImpl value, $Res Function(_$AuthApiKeyImpl) then) =
      __$$AuthApiKeyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String key, String value, String location});
}

/// @nodoc
class __$$AuthApiKeyImplCopyWithImpl<$Res>
    extends _$AuthModelCopyWithImpl<$Res, _$AuthApiKeyImpl>
    implements _$$AuthApiKeyImplCopyWith<$Res> {
  __$$AuthApiKeyImplCopyWithImpl(
      _$AuthApiKeyImpl _value, $Res Function(_$AuthApiKeyImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? value = null,
    Object? location = null,
  }) {
    return _then(_$AuthApiKeyImpl(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthApiKeyImpl with DiagnosticableTreeMixin implements AuthApiKey {
  const _$AuthApiKeyImpl(
      {required this.key,
      required this.value,
      required this.location,
      final String? $type})
      : $type = $type ?? 'apiKey';

  factory _$AuthApiKeyImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthApiKeyImplFromJson(json);

  @override
  final String key;
  @override
  final String value;
  @override
  final String location;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthModel.apiKey(key: $key, value: $value, location: $location)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthModel.apiKey'))
      ..add(DiagnosticsProperty('key', key))
      ..add(DiagnosticsProperty('value', value))
      ..add(DiagnosticsProperty('location', location));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthApiKeyImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, key, value, location);

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthApiKeyImplCopyWith<_$AuthApiKeyImpl> get copyWith =>
      __$$AuthApiKeyImplCopyWithImpl<_$AuthApiKeyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() none,
    required TResult Function(String token) bearer,
    required TResult Function(String username, String password) basic,
    required TResult Function(String key, String value, String location) apiKey,
  }) {
    return apiKey(key, value, location);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? none,
    TResult? Function(String token)? bearer,
    TResult? Function(String username, String password)? basic,
    TResult? Function(String key, String value, String location)? apiKey,
  }) {
    return apiKey?.call(key, value, location);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? none,
    TResult Function(String token)? bearer,
    TResult Function(String username, String password)? basic,
    TResult Function(String key, String value, String location)? apiKey,
    required TResult orElse(),
  }) {
    if (apiKey != null) {
      return apiKey(key, value, location);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthNone value) none,
    required TResult Function(AuthBearer value) bearer,
    required TResult Function(AuthBasic value) basic,
    required TResult Function(AuthApiKey value) apiKey,
  }) {
    return apiKey(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthNone value)? none,
    TResult? Function(AuthBearer value)? bearer,
    TResult? Function(AuthBasic value)? basic,
    TResult? Function(AuthApiKey value)? apiKey,
  }) {
    return apiKey?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthNone value)? none,
    TResult Function(AuthBearer value)? bearer,
    TResult Function(AuthBasic value)? basic,
    TResult Function(AuthApiKey value)? apiKey,
    required TResult orElse(),
  }) {
    if (apiKey != null) {
      return apiKey(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthApiKeyImplToJson(
      this,
    );
  }
}

abstract class AuthApiKey implements AuthModel {
  const factory AuthApiKey(
      {required final String key,
      required final String value,
      required final String location}) = _$AuthApiKeyImpl;

  factory AuthApiKey.fromJson(Map<String, dynamic> json) =
      _$AuthApiKeyImpl.fromJson;

  String get key;
  String get value;
  String get location;

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthApiKeyImplCopyWith<_$AuthApiKeyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
