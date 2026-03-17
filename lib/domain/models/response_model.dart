import 'package:freezed_annotation/freezed_annotation.dart';
import 'test_result_model.dart';

part 'response_model.freezed.dart';
part 'response_model.g.dart';

@freezed
class ResponseModel with _$ResponseModel {
  const factory ResponseModel({
    required int statusCode,
    required String statusMessage,
    required Map<String, List<String>> headers,
    required dynamic body, // Parsed JSON or String
    required int timeMs,
    required int sizeBytes,
    @Default([]) List<TestResultModel> testResults,
    @Default(null) String? error, // If request failed
  }) = _ResponseModel;

  factory ResponseModel.fromJson(Map<String, dynamic> json) => _$ResponseModelFromJson(json);
}
