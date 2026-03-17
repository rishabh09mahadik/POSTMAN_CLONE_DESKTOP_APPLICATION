import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
// ignore: implementation_imports
import 'package:dio/src/adapters/io_adapter.dart'; 
import '../../domain/models/request_model.dart';
import '../../domain/models/response_model.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        validateStatus: (status) => true, // Don't throw on 4xx/5xx
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

     // Handle self-signed certs if needed (for dev) - ONLY ON MOBILE/DESKTOP
    if (!kIsWeb) {
      (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient();
        client.badCertificateCallback = (cert, host, port) => true; 
        return client;
      };
    }
  }

  Future<ResponseModel> sendRequest(RequestModel request) async {
    final stopwatch = Stopwatch()..start();
    
    try {
      // 1. Prepare Headers
      final Map<String, dynamic> headers = {};
      for (var h in request.headers) {
        if (h.isEnabled) headers[h.key] = h.value;
      }
      
      // 2. Prepare Query Params
      final Map<String, dynamic> queryParams = {};
      for (var p in request.params) {
        if (p.isEnabled) queryParams[p.key] = p.value;
      }

      // 3. Prepare Auth
      // Logic: Auth can modify headers or query params
      // NOTE: We assume the caller might have already handled this, 
      // but if RequestModel has auth info, we apply it here.
      // Ideally, a separate "AuthHandler" does this or we do it here.
      _applyAuth(request.auth, headers, queryParams);

      // 4. Prepare Body
      dynamic data;
      if (request.method != HttpMethod.get && request.method != HttpMethod.head) {
        data = await _prepareBody(request);
      }

      // 5. Execute
      final response = await _dio.request(
        request.url,
        data: data,
        queryParameters: queryParams,
        options: Options(
          method: request.method.name.toUpperCase(),
          headers: headers,
          responseType: ResponseType.plain, // Get raw string, parse later
        ),
      );

      stopwatch.stop();

      // 6. Map to ResponseModel
      // Try to parse JSON if content-type says so or if it looks like JSON
      dynamic responseBody = response.data;
      // We requested plain text, so we can try to parse it if we want internal object
      // But the display usually wants raw text + pretty print.
      // ResponseModel 'body' can be the raw string or parsed map.
      // Let's store raw string (or whatever Dio gave us) and let UI parse.
      // Actually, ResponseModel needs to be serializable if we store history?
      // History only stores metadata. Response is transient in UI.
      
      return ResponseModel(
        statusCode: response.statusCode ?? 0,
        statusMessage: response.statusMessage ?? '',
        headers: response.headers.map,
        body: responseBody,
        timeMs: stopwatch.elapsedMilliseconds,
        sizeBytes: response.data.toString().length, // Approx
      );

    } on DioException catch (e) {
      stopwatch.stop();
      return ResponseModel(
        statusCode: e.response?.statusCode ?? 0,
        statusMessage: e.message ?? 'Unknown Error',
        headers: e.response?.headers.map ?? {},
        body: e.response?.data ?? e.toString(),
        timeMs: stopwatch.elapsedMilliseconds,
        sizeBytes: 0,
        error: e.toString(),
      );
    } catch (e) {
      stopwatch.stop();
      return ResponseModel(
        statusCode: 0,
        statusMessage: 'Client Error',
        headers: {},
        body: null,
        timeMs: stopwatch.elapsedMilliseconds,
        sizeBytes: 0,
        error: e.toString(),
      );
    }
  }

  void _applyAuth(AuthModel? auth, Map<String, dynamic> headers, Map<String, dynamic> queryParams) {
    if (auth == null) return;
    auth.map(
      none: (_) {},
      bearer: (a) {
        if (a.token.isNotEmpty) {
          headers['Authorization'] = 'Bearer ${a.token}';
        }
      },
      basic: (a) {
        if (a.username.isNotEmpty || a.password.isNotEmpty) {
          final token = base64Encode(utf8.encode('${a.username}:${a.password}'));
          headers['Authorization'] = 'Basic $token';
        }
      },
      apiKey: (a) {
        if (a.key.isNotEmpty && a.value.isNotEmpty) {
          if (a.location == 'Header') {
            headers[a.key] = a.value;
          } else if (a.location == 'Query') {
            queryParams[a.key] = a.value;
          }
        }
      },
    );
  }

  Future<dynamic> _prepareBody(RequestModel request) async {
    switch (request.bodyType) {
      case BodyType.json:
        return request.bodyContent; // String, Dio sends as is? No, need to set Content-Type if raw.
        // If we pass string to Dio with ResponseType.plain, it sends string.
        // We should add Content-Type header if not present.
        // Handled by caller usually. But let's assume raw string.
      case BodyType.text:
      case BodyType.xml:
        return request.bodyContent;
      case BodyType.xWwwFormUrlEncoded:
        final map = <String, String>{};
        for (var f in request.urlEncodedData) {
          if (f.isEnabled) map[f.key] = f.value;
        }
        return map; // Dio handles this if we don't converting it
      case BodyType.formData:
        final map = <String, dynamic>{};
        for (var f in request.formData) {
          if (!f.isEnabled) continue;
          if (f.type == 'file') {
             // Handle file upload
             // f.value is path?
             if (f.value.isNotEmpty) {
               try {
                 if (!kIsWeb) {
                    final filename = f.value.split(Platform.pathSeparator).last;
                    map[f.key] = await MultipartFile.fromFile(f.value, filename: filename);
                 } else {
                    // TODO: Handle web file uploads (need bytes or browser File object)
                 }
               } catch (e) {
                 // ignore file error
               }
             }
          } else {
            map[f.key] = f.value;
          }
        }
        return FormData.fromMap(map);
      case BodyType.none:
      default:
        return null;
    }
  }
}
