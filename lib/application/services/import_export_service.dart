import 'dart:convert';
import 'dart:typed_data';
import 'package:file_selector/file_selector.dart';
import 'package:uuid/uuid.dart';
import '../../domain/models/request_model.dart';
import '../../infrastructure/repositories/api_repository.dart';

class ImportExportService {
  final ApiRepository _repository;

  ImportExportService(this._repository);

  // --- Import ---
  Future<void> importPostmanCollection(String workspaceId) async {
    const typeGroup = XTypeGroup(
      label: 'json',
      extensions: ['json'],
    );
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file == null) return;

    final content = await file.readAsString();
    try {
      final Map<String, dynamic> json = jsonDecode(content);
      
      // Basic Postman v2.1 Parser
      // 1. Create Collection
      final info = json['info'] ?? {};
      final collectionName = info['name'] ?? 'Imported Collection';
      
      final collectionId = await _repository.createCollection(collectionName, workspaceId);
      
      final items = json['item'] as List?;
      if (items != null) {
        await _processItems(items, collectionId);
      }
      
    } catch (e) {
      print("Import Error: $e");
      rethrow;
    }
  }

  Future<void> _processItems(List items, String collectionId) async {
    for (var item in items) {
      if (item is Map) {
        if (item.containsKey('item')) {
          // It's a folder, recursion (flattened)
          // We could append folder name to request names to preserve structure context?
          // For now just recurse.
          await _processItems(item['item'] as List, collectionId);
        } else if (item.containsKey('request')) {
          // It's a request
          await _importRequest(item, collectionId);
        }
      }
    }
  }

  Future<void> _importRequest(Map item, String collectionId) async {
    try {
      final name = item['name'] ?? 'Untitled Request';
      final reqData = item['request'];
      
      String url = '';
      String method = 'GET';
      List<RequestHeaderModel> headers = [];
      String? bodyContent;
      BodyType bodyType = BodyType.none;
      List<RequestParamModel> params = [];
      
      if (reqData is String) {
        url = reqData;
      } else if (reqData is Map) {
        // Method
        method = reqData['method'] ?? 'GET';
        
        // URL
        final urlData = reqData['url'];
        if (urlData is String) {
          url = urlData;
        } else if (urlData is Map) {
          url = urlData['raw'] ?? '';
          // Parse params from query
          final query = urlData['query'] as List?;
          if (query != null) {
            params = query.map((q) => RequestParamModel(
               key: q['key'] ?? '',
               value: q['value'] ?? '',
               isEnabled: !(q['disabled'] == true),
               description: q['description']?.toString()
            )).toList();
          }
        }
        
        // Headers
        final hdrData = reqData['header'] as List?;
        if (hdrData != null) {
          headers = hdrData.map((h) => RequestHeaderModel(
            key: h['key'] ?? '',
            value: h['value'] ?? '', // Postman value can be complex, assume string
            isEnabled: !(h['disabled'] == true),
            description: h['description']?.toString()
          )).toList();
        }
        
        // Body
        final bodyData = reqData['body'];
        if (bodyData is Map) {
          final mode = bodyData['mode'];
          if (mode == 'raw') {
            bodyType = BodyType.json; // Default to JSON/Text for raw?
            bodyContent = bodyData['raw'];
            // Check language to set specific type?
          } else if (mode == 'formdata') {
             bodyType = BodyType.formData;
             // Import logic for form data fields...
          } else if (mode == 'urlencoded') {
             bodyType = BodyType.xWwwFormUrlEncoded;
          }
        }
      }

      final request = RequestModel(
        id: const Uuid().v4(),
        collectionId: collectionId,
        name: name,
        method: HttpMethod.values.firstWhere(
           (e) => e.name.toUpperCase() == method.toUpperCase(), 
           orElse: () => HttpMethod.get
        ),
        url: url,
        headers: headers,
        params: params,
        bodyType: bodyType,
        bodyContent: bodyContent,
        // TODO: Auth, FormData, etc.
      );

      await _repository.saveRequest(request);

    } catch (e) {
      print("Failed to import request ${item['name']}: $e");
    }
  }
  // --- Export ---
  Future<void> exportCollection(String collectionId) async {
    try {
      final collection = await _repository.getCollection(collectionId);
      if (collection == null) throw Exception("Collection not found");

      final requests = await _repository.getRequestsForCollection(collectionId);

      // Build Postman JSON
      final postmanJson = {
        "info": {
          "_postman_id": collection.id,
          "name": collection.name,
          "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
        },
        "item": requests.map((req) => _mapRequestToPostman(req)).toList(),
      };

      final jsonString = const JsonEncoder.withIndent('  ').convert(postmanJson);

      // Save File
      final fileName = '${collection.name.replaceAll(RegExp(r'[<>:"/\\|?*]'), '_')}.json';
      final path = await getSaveLocation(
        suggestedName: fileName,
        acceptedTypeGroups: [
           const XTypeGroup(label: 'JSON', extensions: ['json'])
        ],
      );

      if (path == null) return; // User cancelled

      final fileData = Uint8List.fromList(utf8.encode(jsonString));
      final file = XFile.fromData(fileData, name: fileName, mimeType: 'application/json');
      
      // For web, saveTo path might need different handling if getSaveLocation returns null/path?
      // file_selector handles web via download usually. 
      // Actually XFile has saveTo.
      
      // On desktop, getSaveLocation returns FileSaveLocation which has path.
      await file.saveTo(path.path);

    } catch (e) {
      print("Export Failed: $e");
      rethrow;
    }
  }

  Map<String, dynamic> _mapRequestToPostman(RequestModel req) {
    return {
      "name": req.name,
      "request": {
        "method": req.method.name.toUpperCase(),
        "header": req.headers.map((h) => {
          "key": h.key,
          "value": h.value,
          "type": "text",
          "disabled": !h.isEnabled,
          "description": h.description
        }).toList(),
        "url": {
          "raw": req.url,
          "protocol": req.url.startsWith("https") ? "https" : "http",
          "host": req.url.split('://').last.split('/'), // basic parsing
          "query": req.params.map((p) => {
             "key": p.key,
             "value": p.value,
             "disabled": !p.isEnabled,
             "description": p.description
          }).toList()
        },
        "body": _mapBodyToPostman(req),
      },
      "response": []
    };
  }

  Map<String, dynamic> _mapBodyToPostman(RequestModel req) {
    if (req.bodyType == BodyType.json) {
       return {
         "mode": "raw",
         "raw": req.bodyContent ?? "",
         "options": {
            "raw": { "language": "json" }
         }
       };
    } else if (req.bodyType == BodyType.text) {
       return {
         "mode": "raw",
         "raw": req.bodyContent ?? "",
         "options": {
            "raw": { "language": "text" }
         }
       };
    } else if (req.bodyType == BodyType.formData) {
       return {
         "mode": "formdata",
         "formdata": req.formData.map((f) => {
            "key": f.key,
            "value": f.value,
            "type": f.type, // text or file
            "disabled": !f.isEnabled,
            "description": f.description
         }).toList()
       };
    } else if (req.bodyType == BodyType.xWwwFormUrlEncoded) {
       return {
         "mode": "urlencoded",
         "urlencoded": req.urlEncodedData.map((f) => {
            "key": f.key,
            "value": f.value,
            "disabled": !f.isEnabled,
            "description": f.description
         }).toList()
       };
    }
    return { "mode": "none" };
  }
}
