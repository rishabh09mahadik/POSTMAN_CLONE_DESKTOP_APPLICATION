import 'package:freezed_annotation/freezed_annotation.dart';

part 'environment_model.freezed.dart';
part 'environment_model.g.dart';

@freezed
class EnvironmentModel with _$EnvironmentModel {
  const factory EnvironmentModel({
    required String id,
    required String name,
    required String workspaceId,
    @Default([]) List<EnvironmentVariableModel> variables,
  }) = _EnvironmentModel;

  factory EnvironmentModel.fromJson(Map<String, dynamic> json) => _$EnvironmentModelFromJson(json);
}

@freezed
class EnvironmentVariableModel with _$EnvironmentVariableModel {
  const factory EnvironmentVariableModel({
    required String id,
    required String key,
    required String value,
    @Default(true) bool isEnabled,
  }) = _EnvironmentVariableModel;

  factory EnvironmentVariableModel.fromJson(Map<String, dynamic> json) => _$EnvironmentVariableModelFromJson(json);
}
