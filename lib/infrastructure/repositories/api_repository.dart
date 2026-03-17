import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../domain/models/request_model.dart';
import '../database/database.dart';

import '../../domain/models/environment_model.dart';

class ApiRepository {
  final AppDatabase _db;

  ApiRepository(this._db);

  // --- Workspaces ---
  Stream<List<Workspace>> watchWorkspaces() => _db.select(_db.workspaces).watch();
  
  Future<String> createWorkspace(String name) async {
    final id = const Uuid().v4();
    await _db.into(_db.workspaces).insert(WorkspacesCompanion(
      id: Value(id),
      name: Value(name),
    ));
    return id;
  }

  // --- Environments ---
  Stream<List<EnvironmentModel>> watchEnvironments(String workspaceId) {
    return (_db.select(_db.environments)..where((t) => t.workspaceId.equals(workspaceId)))
        .watch()
        .map((rows) => rows.map((r) => EnvironmentModel(
          id: r.id, 
          name: r.name, 
          workspaceId: r.workspaceId,
          variables: [], 
        )).toList());
  }

  Future<EnvironmentModel?> getEnvironment(String id) async {
    final envRow = await (_db.select(_db.environments)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (envRow == null) return null;

    final vars = await (_db.select(_db.environmentVariables)..where((t) => t.environmentId.equals(id))).get();

    return EnvironmentModel(
      id: envRow.id,
      name: envRow.name,
      workspaceId: envRow.workspaceId,
      variables: vars.map((v) => EnvironmentVariableModel(
        id: v.id,
        key: v.key,
        value: v.value,
        isEnabled: v.isEnabled,
      )).toList(),
    );
  }

  Future<void> createEnvironment(String name, String workspaceId) async {
    final id = const Uuid().v4();
    await _db.into(_db.environments).insert(EnvironmentsCompanion(
      id: Value(id),
      workspaceId: Value(workspaceId),
      name: Value(name),
    ));
  }
  
  Future<void> updateEnvironment(EnvironmentModel env) async {
     await _db.transaction(() async {
        // Update name
        await (_db.update(_db.environments)..where((t) => t.id.equals(env.id))).write(EnvironmentsCompanion(
          name: Value(env.name),
        ));

        // Replace vars
        await (_db.delete(_db.environmentVariables)..where((t) => t.environmentId.equals(env.id))).go();
        for (var v in env.variables) {
           await _db.into(_db.environmentVariables).insert(EnvironmentVariablesCompanion.insert(
             id: v.id.isNotEmpty ? v.id : const Uuid().v4(),
             environmentId: env.id,
             key: v.key,
             value: v.value,
             isEnabled: Value(v.isEnabled),
           ));
        }
     });
  }

  Future<void> deleteEnvironment(String id) async {
    await (_db.delete(_db.environments)..where((t) => t.id.equals(id))).go();
  }

  // --- Collections ---
  Stream<List<Collection>> watchCollections(String workspaceId) {
    return (_db.select(_db.collections)..where((t) => t.workspaceId.equals(workspaceId))).watch();
  }

  Future<String> createCollection(String name, String workspaceId) async {
    final id = const Uuid().v4();
    await _db.into(_db.collections).insert(CollectionsCompanion(
      id: Value(id),
      workspaceId: Value(workspaceId),
      name: Value(name),
    ));
    return id;
  }

  Future<void> deleteCollection(String id) async {
    await (_db.delete(_db.collections)..where((t) => t.id.equals(id))).go();
  }

  // --- Folders ---
  Stream<List<RequestFolder>> watchFolders(String collectionId) {
    return (_db.select(_db.requestFolders)
      ..where((t) => t.collectionId.equals(collectionId))
      ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
      .watch();
  }

  Future<String> createFolder({required String name, required String collectionId}) async {
    final id = const Uuid().v4();
    await _db.into(_db.requestFolders).insert(RequestFoldersCompanion(
      id: Value(id),
      collectionId: Value(collectionId),
      name: Value(name),
      sortOrder: const Value(0),
    ));
    return id;
  }

  Future<void> deleteFolder(String id) async {
    await (_db.delete(_db.requestFolders)..where((t) => t.id.equals(id))).go();
  }

  // --- Requests ---
  // Complex: Get full request model
  Future<RequestModel?> getRequest(String id) async {
    final reqRow = await (_db.select(_db.apiRequests)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (reqRow == null) return null;

    final headers = await (_db.select(_db.requestHeaders)..where((t) => t.requestId.equals(id))).get();
    final params = await (_db.select(_db.requestParams)..where((t) => t.requestId.equals(id))).get();
    final bodyFields = await (_db.select(_db.requestBodyFields)..where((t) => t.requestId.equals(id))).get();

    // Map Auth
    AuthModel? auth;
    if (reqRow.authConfig != null) {
      try {
        auth = AuthModel.fromJson(jsonDecode(reqRow.authConfig!));
      } catch (_) {}
    }

    return RequestModel(
      id: reqRow.id,
      name: reqRow.name,
      method: HttpMethod.values.firstWhere((e) => e.name == reqRow.method, orElse: () => HttpMethod.get),
      url: reqRow.url,
      collectionId: reqRow.collectionId,
      folderId: reqRow.folderId, // Mapped
      bodyType: BodyType.values.firstWhere((e) => e.name == reqRow.bodyType, orElse: () => BodyType.none),
      bodyContent: reqRow.bodyContent,
      headers: headers.map((h) => RequestHeaderModel(
        key: h.key, value: h.value, isEnabled: h.isEnabled, description: h.description
      )).toList(),
      params: params.map((p) => RequestParamModel(
        key: p.key, value: p.value, isEnabled: p.isEnabled, description: p.description
      )).toList(),
      formData: reqRow.bodyType == BodyType.formData.name 
          ? bodyFields.map((f) => FormDataFieldModel(
              key: f.key,
              value: f.value,
              type: f.type.toLowerCase(), // 'text' or 'file'
              isEnabled: f.isEnabled,
              description: f.description,
            )).toList()
          : [],
      urlEncodedData: reqRow.bodyType == BodyType.xWwwFormUrlEncoded.name 
          ? bodyFields.map((f) => UrlEncodedFieldModel(
              key: f.key,
              value: f.value,
              isEnabled: f.isEnabled,
              description: f.description,
            )).toList()
          : [],
      
      auth: auth,
      preRequestScript: reqRow.preRequestScript,
      testScript: reqRow.testScript,
    );
  }

  Future<void> saveRequest(RequestModel request) async {
    await _db.transaction(() async {
      await _db.into(_db.apiRequests).insertOnConflictUpdate(ApiRequestsCompanion(
        id: Value(request.id),
        name: Value(request.name),
        method: Value(request.method.name),
        url: Value(request.url),
        bodyType: Value(request.bodyType.name),
        bodyContent: Value(request.bodyContent),
        authConfig: Value(request.auth != null ? jsonEncode(request.auth!.toJson()) : null),
        preRequestScript: Value(request.preRequestScript),
        testScript: Value(request.testScript),
        collectionId: Value(request.collectionId),
        folderId: Value(request.folderId), // Mapped
      ));

      // Replace details
      // Headers
      await (_db.delete(_db.requestHeaders)..where((t) => t.requestId.equals(request.id))).go();
      for (var h in request.headers) {
        await _db.into(_db.requestHeaders).insert(RequestHeadersCompanion.insert(
          id: const Uuid().v4(),
          requestId: request.id,
          key: h.key,
          value: h.value,
          isEnabled: Value(h.isEnabled),
          description: Value(h.description),
        ));
      }

      // Params
      await (_db.delete(_db.requestParams)..where((t) => t.requestId.equals(request.id))).go();
      for (var p in request.params) {
        await _db.into(_db.requestParams).insert(RequestParamsCompanion.insert(
          id: const Uuid().v4(),
          requestId: request.id,
          key: p.key,
          value: p.value,
          isEnabled: Value(p.isEnabled),
          description: Value(p.description),
        ));
      }

      // Body Fields (Form Data / Url Encoded)
      await (_db.delete(_db.requestBodyFields)..where((t) => t.requestId.equals(request.id))).go();
      // Combine formData and urlEncoded into this table based on bodyType of request? 
      // Or just map all.
      // If bodyType is formData, save formData fields.
      if (request.bodyType == BodyType.formData) {
        for (var f in request.formData) {
          await _db.into(_db.requestBodyFields).insert(RequestBodyFieldsCompanion.insert(
            id: const Uuid().v4(),
            requestId: request.id,
            key: f.key,
            value: f.value,
            type: 'File', // Or Text based on f.type from model which is string 'text'/'file'
            isEnabled: Value(f.isEnabled),
            description: Value(f.description),
          ));
        }
      } else if (request.bodyType == BodyType.xWwwFormUrlEncoded) {
        for (var f in request.urlEncodedData) {
           await _db.into(_db.requestBodyFields).insert(RequestBodyFieldsCompanion.insert(
            id: const Uuid().v4(),
            requestId: request.id,
            key: f.key,
            value: f.value,
            type: 'Text',
            isEnabled: Value(f.isEnabled),
            description: Value(f.description),
          ));       
        }
      }
    });
  }

  Future<void> addHistoryEntry({
    required String workspaceId,
    required String method,
    required String url,
    required int statusCode,
    required int durationMs,
    String? environmentId,
  }) async {
    await _db.into(_db.historyEntries).insert(HistoryEntriesCompanion.insert(
      id: const Uuid().v4(),
      workspaceId: workspaceId,
      method: method,
      url: url,
      statusCode: statusCode,
      timestamp: DateTime.now(),
      durationMs: durationMs,
      environmentId: Value(environmentId),
    ));
  }

  Stream<List<HistoryEntry>> watchHistory(String workspaceId) {
    return (_db.select(_db.historyEntries)
      ..where((t) => t.workspaceId.equals(workspaceId))
      ..orderBy([(t) => OrderingTerm(expression: t.timestamp, mode: OrderingMode.desc)])
    ).watch();
  }

  Stream<List<RequestModel>> watchRequestsInCollection(String collectionId) {
    return (_db.select(_db.apiRequests)..where((t) => t.collectionId.equals(collectionId)))
        .watch()
        .map((rows) => rows.map((r) => RequestModel(
              id: r.id,
              name: r.name,
              method: HttpMethod.values.firstWhere((e) => e.name == r.method, orElse: () => HttpMethod.get),
              url: r.url,
              collectionId: r.collectionId,
              folderId: r.folderId,
            )).toList());
  }

  Future<void> deleteRequest(String id) async {
    await (_db.delete(_db.apiRequests)..where((t) => t.id.equals(id))).go();
  }
  // --- Export Helpers ---
  Future<Collection?> getCollection(String id) async {
    final row = await (_db.select(_db.collections)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    return Collection(
      id: row.id, 
      name: row.name, 
      workspaceId: row.workspaceId,
      description: row.description,
      sortOrder: row.sortOrder,
    );
  }

  Future<List<RequestModel>> getRequestsForCollection(String collectionId) async {
    final rows = await (_db.select(_db.apiRequests)..where((t) => t.collectionId.equals(collectionId))).get();
    
    // We need full details for export.
    final requests = <RequestModel>[];
    for (var row in rows) {
       final fullReq = await getRequest(row.id);
       if (fullReq != null) {
         requests.add(fullReq);
       }
    }
    return requests;
  }
}
