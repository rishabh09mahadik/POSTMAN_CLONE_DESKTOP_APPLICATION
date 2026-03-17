import 'package:freezed_annotation/freezed_annotation.dart';

part 'test_result_model.freezed.dart';
part 'test_result_model.g.dart';

@freezed
class TestResultModel with _$TestResultModel {
  const factory TestResultModel({
    required String name,
    required bool passed,
    String? message,
  }) = _TestResultModel;

  factory TestResultModel.fromJson(Map<String, dynamic> json) => _$TestResultModelFromJson(json);
}
