import 'package:sharp_api_client/domain/models/environment_model.dart';
import 'package:sharp_api_client/domain/models/request_model.dart';
import 'package:sharp_api_client/domain/models/response_model.dart';
import 'package:sharp_api_client/domain/models/test_result_model.dart';

class ScriptExecutionResult {
  final EnvironmentModel environment;
  final List<TestResultModel> testResults;

  ScriptExecutionResult({required this.environment, this.testResults = const []});
}

abstract class ScriptingServiceBase {
  void dispose();
  Future<ScriptExecutionResult> runScript({
    required String script,
    required EnvironmentModel environment,
    RequestModel? request,
    ResponseModel? response,
  });
}

ScriptingServiceBase getScriptingService() => throw UnsupportedError("Platform not supported");
