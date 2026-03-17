import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../domain/models/request_model.dart';

part 'request_editor_provider.g.dart';

@riverpod
class RequestEditor extends _$RequestEditor {
  @override
  RequestModel build() {
    return RequestModel(
      id: const Uuid().v4(),
      name: 'New Request',
      method: HttpMethod.get,
      url: '',
    );
  }

  void loadRequest(RequestModel request) {
    state = request;
  }

  void updateMethod(HttpMethod method) {
    state = state.copyWith(method: method);
  }

  void updateUrl(String url) {
    state = state.copyWith(url: url);
  }

  // --- Params ---
  void addParam() {
    state = state.copyWith(params: [...state.params, const RequestParamModel(key: '', value: '')]);
  }
  
  void updateParam(int index, RequestParamModel param) {
    final newParams = [...state.params];
    newParams[index] = param;
    state = state.copyWith(params: newParams);
  }

  void removeParam(int index) {
    final newParams = [...state.params];
    newParams.removeAt(index);
    state = state.copyWith(params: newParams);
  }

  // --- Headers ---
  void addHeader() {
    state = state.copyWith(headers: [...state.headers, const RequestHeaderModel(key: '', value: '')]);
  }

  void updateHeader(int index, RequestHeaderModel header) {
    final newHeaders = [...state.headers];
    newHeaders[index] = header;
    state = state.copyWith(headers: newHeaders);
  }

  void removeHeader(int index) {
    final newHeaders = [...state.headers];
    newHeaders.removeAt(index);
    state = state.copyWith(headers: newHeaders);
  }

  // --- Body ---
  void updateBodyType(BodyType type) {
    state = state.copyWith(bodyType: type);
  }

  void updateBodyContent(String content) {
    state = state.copyWith(bodyContent: content);
  }

  // --- Form Data ---
  void addFormData() {
    state = state.copyWith(formData: [...state.formData, const FormDataFieldModel(key: '', value: '', type: 'text')]);
  }
  
  void updateFormData(int index, FormDataFieldModel field) {
    final newFields = [...state.formData];
    newFields[index] = field;
    state = state.copyWith(formData: newFields);
  }

  void removeFormData(int index) {
    final newFields = [...state.formData];
    newFields.removeAt(index);
    state = state.copyWith(formData: newFields);
  }

  // --- Url Encoded ---
  void addUrlEncoded() {
    state = state.copyWith(urlEncodedData: [...state.urlEncodedData, const UrlEncodedFieldModel(key: '', value: '')]);
  }
  
  void updateUrlEncoded(int index, UrlEncodedFieldModel field) {
    final newFields = [...state.urlEncodedData];
    newFields[index] = field;
    state = state.copyWith(urlEncodedData: newFields);
  }

  void removeUrlEncoded(int index) {
    final newFields = [...state.urlEncodedData];
    newFields.removeAt(index);
    state = state.copyWith(urlEncodedData: newFields);
  }

  // --- Auth ---
  void updateAuth(AuthModel auth) {
    state = state.copyWith(auth: auth);
  }

  // --- Scripts ---
  void updatePreRequestScript(String script) {
    state = state.copyWith(preRequestScript: script);
  }

  void updateTestScript(String script) {
    state = state.copyWith(testScript: script);
  }
}
