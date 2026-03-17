import 'package:drift/drift.dart';

class Workspaces extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  
  @override
  Set<Column> get primaryKey => {id};
}

class Collections extends Table {
  TextColumn get id => text()();
  TextColumn get workspaceId => text().references(Workspaces, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

class RequestFolders extends Table {
  TextColumn get id => text()();
  TextColumn get collectionId => text().references(Collections, #id, onDelete: KeyAction.cascade)();
  TextColumn get parentFolderId => text().nullable().references(RequestFolders, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

class ApiRequests extends Table {
  TextColumn get id => text()();
  TextColumn get collectionId => text().nullable().references(Collections, #id, onDelete: KeyAction.cascade)();
  TextColumn get folderId => text().nullable().references(RequestFolders, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get method => text()(); // GET, POST, etc.
  TextColumn get url => text()();
  TextColumn get bodyType => text()(); // none, raw, formData, urlencoded
  TextColumn get bodyContent => text().nullable()(); // for raw
  TextColumn get authConfig => text().nullable()(); // JSON serialized
  TextColumn get preRequestScript => text().nullable()();
  TextColumn get testScript => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

class RequestHeaders extends Table {
  TextColumn get id => text()();
  TextColumn get requestId => text().references(ApiRequests, #id, onDelete: KeyAction.cascade)();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get key => text()();
  TextColumn get value => text()();
  TextColumn get description => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class RequestParams extends Table {
  TextColumn get id => text()();
  TextColumn get requestId => text().references(ApiRequests, #id, onDelete: KeyAction.cascade)();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get key => text()();
  TextColumn get value => text()();
  TextColumn get description => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class RequestBodyFields extends Table {
  TextColumn get id => text()();
  TextColumn get requestId => text().references(ApiRequests, #id, onDelete: KeyAction.cascade)();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get key => text()();
  TextColumn get value => text()();
  TextColumn get type => text()(); // Text, File
  TextColumn get description => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Environments extends Table {
  TextColumn get id => text()();
  TextColumn get workspaceId => text().references(Workspaces, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class EnvironmentVariables extends Table {
  TextColumn get id => text()();
  TextColumn get environmentId => text().references(Environments, #id, onDelete: KeyAction.cascade)();
  TextColumn get key => text()();
  TextColumn get value => text()();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

class HistoryEntries extends Table {
  TextColumn get id => text()();
  TextColumn get workspaceId => text().references(Workspaces, #id, onDelete: KeyAction.cascade)();
  TextColumn get environmentId => text().nullable().references(Environments, #id, onDelete: KeyAction.setNull)();
  TextColumn get method => text()();
  TextColumn get url => text()();
  IntColumn get statusCode => integer()();
  DateTimeColumn get timestamp => dateTime()();
  IntColumn get durationMs => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
