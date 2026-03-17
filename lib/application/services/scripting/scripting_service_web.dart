import 'dart:convert';
import 'package:js/js.dart';
import 'package:js/js_util.dart';
import 'package:sharp_api_client/domain/models/environment_model.dart';
import 'package:sharp_api_client/domain/models/request_model.dart';
import 'package:sharp_api_client/domain/models/response_model.dart';
import 'package:sharp_api_client/domain/models/test_result_model.dart';
import 'scripting_service_stub.dart';
export 'scripting_service_stub.dart';

@JS('eval')
external dynamic _jsEval(String script);

class ScriptingServiceWeb implements ScriptingServiceBase {

  ScriptingServiceWeb();

  @override
  void dispose() {
    // Nothing to dispose on web
  }

  @override
  Future<ScriptExecutionResult> runScript({
    required String script,
    required EnvironmentModel environment,
    RequestModel? request,
    ResponseModel? response,
  }) async {
    if (script.trim().isEmpty) return ScriptExecutionResult(environment: environment);

    final initialEnvJson = jsonEncode(
      { for (var v in environment.variables) v.key: v.value }
    );
    
    // Web implementation using direct JS eval
    final envStr = initialEnvJson.replaceAll("'", "\\'");
    // Actually we inject json directly in the template below

    final wrapperScript = """
      (function() {
        var env = $initialEnvJson;
        var outputEnv = {...env};
        var testResults = [];
        
        var pm = {
          environment: {
            get: function(key) { return env[key]; },
            set: function(key, value) { outputEnv[key] = value; },
            has: function(key) { return env.hasOwnProperty(key); },
            unset: function(key) { delete outputEnv[key]; }
          },
          request: ${request != null ? jsonEncode(_mapRequest(request)) : 'null'},
          response: ${response != null ? jsonEncode(_mapResponse(response)) : 'null'},
          test: function(name, callback) {
             var passed = false;
             var message = null;
             try {
               callback();
               passed = true;
             } catch(e) {
               passed = false;
               message = e.toString();
             }
             testResults.push({ name: name, passed: passed, message: message });
          }
        };

        try {
          $script
        } catch(e) {
          console.log("Script Error: " + e);
        }
        
        return JSON.stringify({
          env: outputEnv,
          tests: testResults
        });
      })()
    """;

    try {
      final resultJson = _jsEval(wrapperScript);
      
      final Map<String, dynamic> resultData = jsonDecode(resultJson);
      
      // Env logic
      final Map<String, dynamic> newEnvMap = resultData['env'] ?? {};
      List<EnvironmentVariableModel> newVariables = [];
      
      for (var existingVar in environment.variables) {
        if (newEnvMap.containsKey(existingVar.key)) {
           newVariables.add(existingVar.copyWith(value: newEnvMap[existingVar.key].toString()));
           newEnvMap.remove(existingVar.key); 
        }
      }
      
      newEnvMap.forEach((k, v) {
         newVariables.add(EnvironmentVariableModel(
           id: DateTime.now().millisecondsSinceEpoch.toString() + k,
           key: k,
           value: v.toString(),
           isEnabled: true,
         ));
      });
      
      // Tests logic
      final List<dynamic> testsJson = resultData['tests'] ?? [];
      final testResults = testsJson.map((t) => TestResultModel(
        name: t['name'] ?? 'Unknown Test',
        passed: t['passed'] == true,
        message: t['message']?.toString(),
      )).toList();

      return ScriptExecutionResult(
        environment: environment.copyWith(variables: newVariables),
        testResults: testResults,
      );

    } catch (e) {
      print("Web Script Error: $e");
      return ScriptExecutionResult(environment: environment);
    }
  }

  static Map<String, dynamic> _mapRequest(RequestModel r) {
    return {
      'url': r.url,
      'method': r.method.name.toUpperCase(),
      'headers': { for (var h in r.headers) h.key: h.value },
      'body': r.bodyContent
    };
  }

  static Map<String, dynamic> _mapResponse(ResponseModel r) {
    return {
      'code': r.statusCode,
      'status': r.statusCode == 200 ? "OK" : "Error", 
      'responseTime': r.timeMs,
      'body': r.body,
      'headers': r.headers, 
    };
  }
}

ScriptingServiceBase getScriptingService() => ScriptingServiceWeb();
