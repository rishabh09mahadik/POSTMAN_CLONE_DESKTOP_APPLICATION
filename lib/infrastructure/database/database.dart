import 'package:drift/drift.dart';

import 'tables.dart';

import 'connection/connection.dart' as impl;

part 'database.g.dart';

@DriftDatabase(tables: [
  Workspaces,
  Collections,
  RequestFolders,
  ApiRequests,
  RequestHeaders,
  RequestParams,
  RequestBodyFields,
  Environments,
  EnvironmentVariables,
  HistoryEntries,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(impl.connect());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
       if (from < 2) {
         // Added in v2: RequestFolders table and ApiRequests.folderId
         await m.createTable(requestFolders);
         await m.addColumn(apiRequests, apiRequests.folderId);
       }
    },
  );
}
