import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/request_model.dart';
import '../../domain/models/response_model.dart';
import '../../domain/models/environment_model.dart';
import 'core_providers.dart';
import 'workspace_provider.dart';
import 'environment_provider.dart';
import '../../application/services/scripting_service.dart';
import '../../application/services/variable_interpolator.dart';

part 'execution_provider.g.dart';

@Riverpod(keepAlive: true)
class LastResponse extends _$LastResponse {
  @override
  ResponseModel? build() => null;

  void setResponse(ResponseModel response) {
    state = response;
  }
}

@riverpod
class RequestExecutor extends _$RequestExecutor {
  @override
  FutureOr<void> build() {}

  Future<void> execute(RequestModel request) async {
    state = const AsyncLoading();
    final scriptingService = ScriptingService();
    
    try {
      final workspaceId = ref.read(activeWorkspaceIdProvider);
      final client = ref.read(apiClientProvider);
      
      // 1. Get Environment
      var env = await ref.read(activeEnvironmentProvider.future);
      
      // 2. Pre-Request Script
      if (request.preRequestScript != null && request.preRequestScript!.isNotEmpty) {
        print("Running Pre-Request Script...");
        try {
          // If no env is selected, we might need a dummy one or skip vars?
          // We'll create a transient env if null to allow script to run
          final scriptEnv = env ?? const EnvironmentModel(id: 'temp', name: 'Temp', workspaceId: '');
          
          final result = await scriptingService.runScript(
             script: request.preRequestScript!,
             environment: scriptEnv,
             request: request, 
          );
          
          final resultEnv = result.environment;
          
          // If environment was real, we should update it? 
          // Postman persists changes in specific scope. 
          // For now, let's treat it as transient for this request unless we explicitly save?
          // Actually Postman `pm.environment.set` persists it.
          // So if we have a real environment, we should save it to DB/Provider.
          if (env != null && resultEnv.variables != env.variables) { // Simple check
             await ref.read(apiRepositoryProvider).updateEnvironment(resultEnv);
             // Refresh provider
             env = resultEnv; 
             // Note: activeEnvironmentProvider is FutureProvider, might need invalidate
             ref.invalidate(activeEnvironmentProvider); 
          } else {
             env = resultEnv; // Use transient changes for interpolation at least
          }
          
        } catch (e) {
          print("Pre-request script error: $e");
          // Proceed? Or Stop? Postman usually logs and proceeds.
        }
      }

      // 3. Variable Interpolation (using potentially updated env)
      var effectiveRequest = request.copyWith(
        url: VariableInterpolator.interpolate(request.url, env),
        bodyContent: request.bodyContent != null ? VariableInterpolator.interpolate(request.bodyContent!, env) : null,
      );

      effectiveRequest = effectiveRequest.copyWith(
        headers: request.headers.map((h) => h.copyWith(
          key: VariableInterpolator.interpolate(h.key, env),
          value: VariableInterpolator.interpolate(h.value, env),
        )).toList(),
      );

      effectiveRequest = effectiveRequest.copyWith(
        params: request.params.map((p) => p.copyWith(
           key: VariableInterpolator.interpolate(p.key, env),
           value: VariableInterpolator.interpolate(p.value, env),
        )).toList(),
      );
      
      effectiveRequest = effectiveRequest.copyWith(
         formData: request.formData.map((f) => f.copyWith(
            key: VariableInterpolator.interpolate(f.key, env),
            value: VariableInterpolator.interpolate(f.value, env),
         )).toList(),
         urlEncodedData: request.urlEncodedData.map((f) => f.copyWith(
            key: VariableInterpolator.interpolate(f.key, env),
            value: VariableInterpolator.interpolate(f.value, env),
         )).toList(),
      );
      
      // 4. Send Request
      final response = await client.sendRequest(effectiveRequest);
      
      print("Request Execution Success: ${response.statusCode}");
      ref.read(lastResponseProvider.notifier).setResponse(response);
      
      // 5. Test Script
      if (request.testScript != null && request.testScript!.isNotEmpty) {
         print("Running Test Script...");
         try {
           final scriptEnv = env ?? const EnvironmentModel(id: 'temp', name: 'Temp', workspaceId: '');
           // Tests might also update environment
           final result = await scriptingService.runScript(
             script: request.testScript!,
             environment: scriptEnv,
             request: effectiveRequest,
             response: response,
           );
           
           // Update Env
           final resultEnv = result.environment;
           if (env != null && resultEnv.variables != env.variables) {
             await ref.read(apiRepositoryProvider).updateEnvironment(resultEnv);
             ref.invalidate(activeEnvironmentProvider);
           }
           
           // Attach Test Results to Response
           final updatedResponse = response.copyWith(testResults: result.testResults);
           ref.read(lastResponseProvider.notifier).setResponse(updatedResponse);
           
         } catch(e) {
           print("Test script error: $e");
         }
      }
      
      // 6. Save History
      print("Active Workspace ID: $workspaceId");
      if (workspaceId != null) {
        await ref.read(apiRepositoryProvider).addHistoryEntry(
          workspaceId: workspaceId,
          method: request.method.name.toUpperCase(),
          url: effectiveRequest.url, 
          statusCode: response.statusCode,
          durationMs: response.timeMs,
          environmentId: env?.id == 'temp' ? null : env?.id,
        );
      } else {
        print("WARNING: No Active Workspace. History not saved.");
      }
      
      state = const AsyncData(null);
    } catch (e, st) {
      print("Request Execution Failed: $e");
      state = AsyncError(e, st);
    } finally {
       scriptingService.dispose();
    }
  }
}
