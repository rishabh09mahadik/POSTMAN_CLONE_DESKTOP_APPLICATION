import 'package:sharp_api_client/domain/models/environment_model.dart';
import 'package:sharp_api_client/domain/models/request_model.dart';
import 'package:sharp_api_client/domain/models/response_model.dart';

import 'scripting/scripting_service_stub.dart'
    if (dart.library.io) 'scripting/scripting_service_native.dart'
    if (dart.library.html) 'scripting/scripting_service_web.dart';

class ScriptingService {
  late final ScriptingServiceBase _impl;

  ScriptingService() {
    _impl = getScriptingService();
  }

  void dispose() {
    _impl.dispose();
  }

  Future<ScriptExecutionResult> runScript({
    required String script,
    required EnvironmentModel environment,
    RequestModel? request,
    ResponseModel? response,
  }) {
    return _impl.runScript(
      script: script,
      environment: environment,
      request: request,
      response: response,
    );
  }
}
