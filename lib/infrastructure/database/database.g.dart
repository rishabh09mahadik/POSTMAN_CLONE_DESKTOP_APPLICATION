// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $WorkspacesTable extends Workspaces
    with TableInfo<$WorkspacesTable, Workspace> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkspacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, name, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workspaces';
  @override
  VerificationContext validateIntegrity(Insertable<Workspace> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Workspace map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Workspace(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
    );
  }

  @override
  $WorkspacesTable createAlias(String alias) {
    return $WorkspacesTable(attachedDatabase, alias);
  }
}

class Workspace extends DataClass implements Insertable<Workspace> {
  final String id;
  final String name;
  final String? description;
  const Workspace({required this.id, required this.name, this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  WorkspacesCompanion toCompanion(bool nullToAbsent) {
    return WorkspacesCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory Workspace.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Workspace(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
    };
  }

  Workspace copyWith(
          {String? id,
          String? name,
          Value<String?> description = const Value.absent()}) =>
      Workspace(
        id: id ?? this.id,
        name: name ?? this.name,
        description: description.present ? description.value : this.description,
      );
  Workspace copyWithCompanion(WorkspacesCompanion data) {
    return Workspace(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Workspace(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Workspace &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description);
}

class WorkspacesCompanion extends UpdateCompanion<Workspace> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<int> rowid;
  const WorkspacesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkspacesCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name);
  static Insertable<Workspace> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkspacesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String?>? description,
      Value<int>? rowid}) {
    return WorkspacesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkspacesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CollectionsTable extends Collections
    with TableInfo<$CollectionsTable, Collection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CollectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES workspaces (id) ON DELETE CASCADE'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, workspaceId, name, description, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'collections';
  @override
  VerificationContext validateIntegrity(Insertable<Collection> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Collection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Collection(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
    );
  }

  @override
  $CollectionsTable createAlias(String alias) {
    return $CollectionsTable(attachedDatabase, alias);
  }
}

class Collection extends DataClass implements Insertable<Collection> {
  final String id;
  final String workspaceId;
  final String name;
  final String? description;
  final int sortOrder;
  const Collection(
      {required this.id,
      required this.workspaceId,
      required this.name,
      this.description,
      required this.sortOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workspace_id'] = Variable<String>(workspaceId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  CollectionsCompanion toCompanion(bool nullToAbsent) {
    return CollectionsCompanion(
      id: Value(id),
      workspaceId: Value(workspaceId),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      sortOrder: Value(sortOrder),
    );
  }

  factory Collection.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Collection(
      id: serializer.fromJson<String>(json['id']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Collection copyWith(
          {String? id,
          String? workspaceId,
          String? name,
          Value<String?> description = const Value.absent(),
          int? sortOrder}) =>
      Collection(
        id: id ?? this.id,
        workspaceId: workspaceId ?? this.workspaceId,
        name: name ?? this.name,
        description: description.present ? description.value : this.description,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  Collection copyWithCompanion(CollectionsCompanion data) {
    return Collection(
      id: data.id.present ? data.id.value : this.id,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Collection(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, workspaceId, name, description, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Collection &&
          other.id == this.id &&
          other.workspaceId == this.workspaceId &&
          other.name == this.name &&
          other.description == this.description &&
          other.sortOrder == this.sortOrder);
}

class CollectionsCompanion extends UpdateCompanion<Collection> {
  final Value<String> id;
  final Value<String> workspaceId;
  final Value<String> name;
  final Value<String?> description;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const CollectionsCompanion({
    this.id = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CollectionsCompanion.insert({
    required String id,
    required String workspaceId,
    required String name,
    this.description = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        workspaceId = Value(workspaceId),
        name = Value(name);
  static Insertable<Collection> custom({
    Expression<String>? id,
    Expression<String>? workspaceId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CollectionsCompanion copyWith(
      {Value<String>? id,
      Value<String>? workspaceId,
      Value<String>? name,
      Value<String?>? description,
      Value<int>? sortOrder,
      Value<int>? rowid}) {
    return CollectionsCompanion(
      id: id ?? this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      name: name ?? this.name,
      description: description ?? this.description,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CollectionsCompanion(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RequestFoldersTable extends RequestFolders
    with TableInfo<$RequestFoldersTable, RequestFolder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestFoldersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _collectionIdMeta =
      const VerificationMeta('collectionId');
  @override
  late final GeneratedColumn<String> collectionId = GeneratedColumn<String>(
      'collection_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES collections (id) ON DELETE CASCADE'));
  static const VerificationMeta _parentFolderIdMeta =
      const VerificationMeta('parentFolderId');
  @override
  late final GeneratedColumn<String> parentFolderId = GeneratedColumn<String>(
      'parent_folder_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES request_folders (id) ON DELETE CASCADE'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, collectionId, parentFolderId, name, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'request_folders';
  @override
  VerificationContext validateIntegrity(Insertable<RequestFolder> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('collection_id')) {
      context.handle(
          _collectionIdMeta,
          collectionId.isAcceptableOrUnknown(
              data['collection_id']!, _collectionIdMeta));
    } else if (isInserting) {
      context.missing(_collectionIdMeta);
    }
    if (data.containsKey('parent_folder_id')) {
      context.handle(
          _parentFolderIdMeta,
          parentFolderId.isAcceptableOrUnknown(
              data['parent_folder_id']!, _parentFolderIdMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RequestFolder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestFolder(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      collectionId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}collection_id'])!,
      parentFolderId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}parent_folder_id']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
    );
  }

  @override
  $RequestFoldersTable createAlias(String alias) {
    return $RequestFoldersTable(attachedDatabase, alias);
  }
}

class RequestFolder extends DataClass implements Insertable<RequestFolder> {
  final String id;
  final String collectionId;
  final String? parentFolderId;
  final String name;
  final int sortOrder;
  const RequestFolder(
      {required this.id,
      required this.collectionId,
      this.parentFolderId,
      required this.name,
      required this.sortOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['collection_id'] = Variable<String>(collectionId);
    if (!nullToAbsent || parentFolderId != null) {
      map['parent_folder_id'] = Variable<String>(parentFolderId);
    }
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  RequestFoldersCompanion toCompanion(bool nullToAbsent) {
    return RequestFoldersCompanion(
      id: Value(id),
      collectionId: Value(collectionId),
      parentFolderId: parentFolderId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentFolderId),
      name: Value(name),
      sortOrder: Value(sortOrder),
    );
  }

  factory RequestFolder.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestFolder(
      id: serializer.fromJson<String>(json['id']),
      collectionId: serializer.fromJson<String>(json['collectionId']),
      parentFolderId: serializer.fromJson<String?>(json['parentFolderId']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'collectionId': serializer.toJson<String>(collectionId),
      'parentFolderId': serializer.toJson<String?>(parentFolderId),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  RequestFolder copyWith(
          {String? id,
          String? collectionId,
          Value<String?> parentFolderId = const Value.absent(),
          String? name,
          int? sortOrder}) =>
      RequestFolder(
        id: id ?? this.id,
        collectionId: collectionId ?? this.collectionId,
        parentFolderId:
            parentFolderId.present ? parentFolderId.value : this.parentFolderId,
        name: name ?? this.name,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  RequestFolder copyWithCompanion(RequestFoldersCompanion data) {
    return RequestFolder(
      id: data.id.present ? data.id.value : this.id,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      parentFolderId: data.parentFolderId.present
          ? data.parentFolderId.value
          : this.parentFolderId,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestFolder(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('parentFolderId: $parentFolderId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, collectionId, parentFolderId, name, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestFolder &&
          other.id == this.id &&
          other.collectionId == this.collectionId &&
          other.parentFolderId == this.parentFolderId &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder);
}

class RequestFoldersCompanion extends UpdateCompanion<RequestFolder> {
  final Value<String> id;
  final Value<String> collectionId;
  final Value<String?> parentFolderId;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const RequestFoldersCompanion({
    this.id = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.parentFolderId = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RequestFoldersCompanion.insert({
    required String id,
    required String collectionId,
    this.parentFolderId = const Value.absent(),
    required String name,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        collectionId = Value(collectionId),
        name = Value(name);
  static Insertable<RequestFolder> custom({
    Expression<String>? id,
    Expression<String>? collectionId,
    Expression<String>? parentFolderId,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (collectionId != null) 'collection_id': collectionId,
      if (parentFolderId != null) 'parent_folder_id': parentFolderId,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RequestFoldersCompanion copyWith(
      {Value<String>? id,
      Value<String>? collectionId,
      Value<String?>? parentFolderId,
      Value<String>? name,
      Value<int>? sortOrder,
      Value<int>? rowid}) {
    return RequestFoldersCompanion(
      id: id ?? this.id,
      collectionId: collectionId ?? this.collectionId,
      parentFolderId: parentFolderId ?? this.parentFolderId,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<String>(collectionId.value);
    }
    if (parentFolderId.present) {
      map['parent_folder_id'] = Variable<String>(parentFolderId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RequestFoldersCompanion(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('parentFolderId: $parentFolderId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ApiRequestsTable extends ApiRequests
    with TableInfo<$ApiRequestsTable, ApiRequest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApiRequestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _collectionIdMeta =
      const VerificationMeta('collectionId');
  @override
  late final GeneratedColumn<String> collectionId = GeneratedColumn<String>(
      'collection_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES collections (id) ON DELETE CASCADE'));
  static const VerificationMeta _folderIdMeta =
      const VerificationMeta('folderId');
  @override
  late final GeneratedColumn<String> folderId = GeneratedColumn<String>(
      'folder_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES request_folders (id) ON DELETE CASCADE'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
      'method', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
      'url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyTypeMeta =
      const VerificationMeta('bodyType');
  @override
  late final GeneratedColumn<String> bodyType = GeneratedColumn<String>(
      'body_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyContentMeta =
      const VerificationMeta('bodyContent');
  @override
  late final GeneratedColumn<String> bodyContent = GeneratedColumn<String>(
      'body_content', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _authConfigMeta =
      const VerificationMeta('authConfig');
  @override
  late final GeneratedColumn<String> authConfig = GeneratedColumn<String>(
      'auth_config', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _preRequestScriptMeta =
      const VerificationMeta('preRequestScript');
  @override
  late final GeneratedColumn<String> preRequestScript = GeneratedColumn<String>(
      'pre_request_script', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _testScriptMeta =
      const VerificationMeta('testScript');
  @override
  late final GeneratedColumn<String> testScript = GeneratedColumn<String>(
      'test_script', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        collectionId,
        folderId,
        name,
        method,
        url,
        bodyType,
        bodyContent,
        authConfig,
        preRequestScript,
        testScript,
        sortOrder
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'api_requests';
  @override
  VerificationContext validateIntegrity(Insertable<ApiRequest> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('collection_id')) {
      context.handle(
          _collectionIdMeta,
          collectionId.isAcceptableOrUnknown(
              data['collection_id']!, _collectionIdMeta));
    }
    if (data.containsKey('folder_id')) {
      context.handle(_folderIdMeta,
          folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('method')) {
      context.handle(_methodMeta,
          method.isAcceptableOrUnknown(data['method']!, _methodMeta));
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
          _urlMeta, url.isAcceptableOrUnknown(data['url']!, _urlMeta));
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('body_type')) {
      context.handle(_bodyTypeMeta,
          bodyType.isAcceptableOrUnknown(data['body_type']!, _bodyTypeMeta));
    } else if (isInserting) {
      context.missing(_bodyTypeMeta);
    }
    if (data.containsKey('body_content')) {
      context.handle(
          _bodyContentMeta,
          bodyContent.isAcceptableOrUnknown(
              data['body_content']!, _bodyContentMeta));
    }
    if (data.containsKey('auth_config')) {
      context.handle(
          _authConfigMeta,
          authConfig.isAcceptableOrUnknown(
              data['auth_config']!, _authConfigMeta));
    }
    if (data.containsKey('pre_request_script')) {
      context.handle(
          _preRequestScriptMeta,
          preRequestScript.isAcceptableOrUnknown(
              data['pre_request_script']!, _preRequestScriptMeta));
    }
    if (data.containsKey('test_script')) {
      context.handle(
          _testScriptMeta,
          testScript.isAcceptableOrUnknown(
              data['test_script']!, _testScriptMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ApiRequest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ApiRequest(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      collectionId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}collection_id']),
      folderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}folder_id']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      method: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}method'])!,
      url: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}url'])!,
      bodyType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body_type'])!,
      bodyContent: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body_content']),
      authConfig: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}auth_config']),
      preRequestScript: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}pre_request_script']),
      testScript: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}test_script']),
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
    );
  }

  @override
  $ApiRequestsTable createAlias(String alias) {
    return $ApiRequestsTable(attachedDatabase, alias);
  }
}

class ApiRequest extends DataClass implements Insertable<ApiRequest> {
  final String id;
  final String? collectionId;
  final String? folderId;
  final String name;
  final String method;
  final String url;
  final String bodyType;
  final String? bodyContent;
  final String? authConfig;
  final String? preRequestScript;
  final String? testScript;
  final int sortOrder;
  const ApiRequest(
      {required this.id,
      this.collectionId,
      this.folderId,
      required this.name,
      required this.method,
      required this.url,
      required this.bodyType,
      this.bodyContent,
      this.authConfig,
      this.preRequestScript,
      this.testScript,
      required this.sortOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || collectionId != null) {
      map['collection_id'] = Variable<String>(collectionId);
    }
    if (!nullToAbsent || folderId != null) {
      map['folder_id'] = Variable<String>(folderId);
    }
    map['name'] = Variable<String>(name);
    map['method'] = Variable<String>(method);
    map['url'] = Variable<String>(url);
    map['body_type'] = Variable<String>(bodyType);
    if (!nullToAbsent || bodyContent != null) {
      map['body_content'] = Variable<String>(bodyContent);
    }
    if (!nullToAbsent || authConfig != null) {
      map['auth_config'] = Variable<String>(authConfig);
    }
    if (!nullToAbsent || preRequestScript != null) {
      map['pre_request_script'] = Variable<String>(preRequestScript);
    }
    if (!nullToAbsent || testScript != null) {
      map['test_script'] = Variable<String>(testScript);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ApiRequestsCompanion toCompanion(bool nullToAbsent) {
    return ApiRequestsCompanion(
      id: Value(id),
      collectionId: collectionId == null && nullToAbsent
          ? const Value.absent()
          : Value(collectionId),
      folderId: folderId == null && nullToAbsent
          ? const Value.absent()
          : Value(folderId),
      name: Value(name),
      method: Value(method),
      url: Value(url),
      bodyType: Value(bodyType),
      bodyContent: bodyContent == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyContent),
      authConfig: authConfig == null && nullToAbsent
          ? const Value.absent()
          : Value(authConfig),
      preRequestScript: preRequestScript == null && nullToAbsent
          ? const Value.absent()
          : Value(preRequestScript),
      testScript: testScript == null && nullToAbsent
          ? const Value.absent()
          : Value(testScript),
      sortOrder: Value(sortOrder),
    );
  }

  factory ApiRequest.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ApiRequest(
      id: serializer.fromJson<String>(json['id']),
      collectionId: serializer.fromJson<String?>(json['collectionId']),
      folderId: serializer.fromJson<String?>(json['folderId']),
      name: serializer.fromJson<String>(json['name']),
      method: serializer.fromJson<String>(json['method']),
      url: serializer.fromJson<String>(json['url']),
      bodyType: serializer.fromJson<String>(json['bodyType']),
      bodyContent: serializer.fromJson<String?>(json['bodyContent']),
      authConfig: serializer.fromJson<String?>(json['authConfig']),
      preRequestScript: serializer.fromJson<String?>(json['preRequestScript']),
      testScript: serializer.fromJson<String?>(json['testScript']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'collectionId': serializer.toJson<String?>(collectionId),
      'folderId': serializer.toJson<String?>(folderId),
      'name': serializer.toJson<String>(name),
      'method': serializer.toJson<String>(method),
      'url': serializer.toJson<String>(url),
      'bodyType': serializer.toJson<String>(bodyType),
      'bodyContent': serializer.toJson<String?>(bodyContent),
      'authConfig': serializer.toJson<String?>(authConfig),
      'preRequestScript': serializer.toJson<String?>(preRequestScript),
      'testScript': serializer.toJson<String?>(testScript),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ApiRequest copyWith(
          {String? id,
          Value<String?> collectionId = const Value.absent(),
          Value<String?> folderId = const Value.absent(),
          String? name,
          String? method,
          String? url,
          String? bodyType,
          Value<String?> bodyContent = const Value.absent(),
          Value<String?> authConfig = const Value.absent(),
          Value<String?> preRequestScript = const Value.absent(),
          Value<String?> testScript = const Value.absent(),
          int? sortOrder}) =>
      ApiRequest(
        id: id ?? this.id,
        collectionId:
            collectionId.present ? collectionId.value : this.collectionId,
        folderId: folderId.present ? folderId.value : this.folderId,
        name: name ?? this.name,
        method: method ?? this.method,
        url: url ?? this.url,
        bodyType: bodyType ?? this.bodyType,
        bodyContent: bodyContent.present ? bodyContent.value : this.bodyContent,
        authConfig: authConfig.present ? authConfig.value : this.authConfig,
        preRequestScript: preRequestScript.present
            ? preRequestScript.value
            : this.preRequestScript,
        testScript: testScript.present ? testScript.value : this.testScript,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  ApiRequest copyWithCompanion(ApiRequestsCompanion data) {
    return ApiRequest(
      id: data.id.present ? data.id.value : this.id,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      name: data.name.present ? data.name.value : this.name,
      method: data.method.present ? data.method.value : this.method,
      url: data.url.present ? data.url.value : this.url,
      bodyType: data.bodyType.present ? data.bodyType.value : this.bodyType,
      bodyContent:
          data.bodyContent.present ? data.bodyContent.value : this.bodyContent,
      authConfig:
          data.authConfig.present ? data.authConfig.value : this.authConfig,
      preRequestScript: data.preRequestScript.present
          ? data.preRequestScript.value
          : this.preRequestScript,
      testScript:
          data.testScript.present ? data.testScript.value : this.testScript,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ApiRequest(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('folderId: $folderId, ')
          ..write('name: $name, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('bodyType: $bodyType, ')
          ..write('bodyContent: $bodyContent, ')
          ..write('authConfig: $authConfig, ')
          ..write('preRequestScript: $preRequestScript, ')
          ..write('testScript: $testScript, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      collectionId,
      folderId,
      name,
      method,
      url,
      bodyType,
      bodyContent,
      authConfig,
      preRequestScript,
      testScript,
      sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApiRequest &&
          other.id == this.id &&
          other.collectionId == this.collectionId &&
          other.folderId == this.folderId &&
          other.name == this.name &&
          other.method == this.method &&
          other.url == this.url &&
          other.bodyType == this.bodyType &&
          other.bodyContent == this.bodyContent &&
          other.authConfig == this.authConfig &&
          other.preRequestScript == this.preRequestScript &&
          other.testScript == this.testScript &&
          other.sortOrder == this.sortOrder);
}

class ApiRequestsCompanion extends UpdateCompanion<ApiRequest> {
  final Value<String> id;
  final Value<String?> collectionId;
  final Value<String?> folderId;
  final Value<String> name;
  final Value<String> method;
  final Value<String> url;
  final Value<String> bodyType;
  final Value<String?> bodyContent;
  final Value<String?> authConfig;
  final Value<String?> preRequestScript;
  final Value<String?> testScript;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const ApiRequestsCompanion({
    this.id = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.folderId = const Value.absent(),
    this.name = const Value.absent(),
    this.method = const Value.absent(),
    this.url = const Value.absent(),
    this.bodyType = const Value.absent(),
    this.bodyContent = const Value.absent(),
    this.authConfig = const Value.absent(),
    this.preRequestScript = const Value.absent(),
    this.testScript = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ApiRequestsCompanion.insert({
    required String id,
    this.collectionId = const Value.absent(),
    this.folderId = const Value.absent(),
    required String name,
    required String method,
    required String url,
    required String bodyType,
    this.bodyContent = const Value.absent(),
    this.authConfig = const Value.absent(),
    this.preRequestScript = const Value.absent(),
    this.testScript = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        method = Value(method),
        url = Value(url),
        bodyType = Value(bodyType);
  static Insertable<ApiRequest> custom({
    Expression<String>? id,
    Expression<String>? collectionId,
    Expression<String>? folderId,
    Expression<String>? name,
    Expression<String>? method,
    Expression<String>? url,
    Expression<String>? bodyType,
    Expression<String>? bodyContent,
    Expression<String>? authConfig,
    Expression<String>? preRequestScript,
    Expression<String>? testScript,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (collectionId != null) 'collection_id': collectionId,
      if (folderId != null) 'folder_id': folderId,
      if (name != null) 'name': name,
      if (method != null) 'method': method,
      if (url != null) 'url': url,
      if (bodyType != null) 'body_type': bodyType,
      if (bodyContent != null) 'body_content': bodyContent,
      if (authConfig != null) 'auth_config': authConfig,
      if (preRequestScript != null) 'pre_request_script': preRequestScript,
      if (testScript != null) 'test_script': testScript,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ApiRequestsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? collectionId,
      Value<String?>? folderId,
      Value<String>? name,
      Value<String>? method,
      Value<String>? url,
      Value<String>? bodyType,
      Value<String?>? bodyContent,
      Value<String?>? authConfig,
      Value<String?>? preRequestScript,
      Value<String?>? testScript,
      Value<int>? sortOrder,
      Value<int>? rowid}) {
    return ApiRequestsCompanion(
      id: id ?? this.id,
      collectionId: collectionId ?? this.collectionId,
      folderId: folderId ?? this.folderId,
      name: name ?? this.name,
      method: method ?? this.method,
      url: url ?? this.url,
      bodyType: bodyType ?? this.bodyType,
      bodyContent: bodyContent ?? this.bodyContent,
      authConfig: authConfig ?? this.authConfig,
      preRequestScript: preRequestScript ?? this.preRequestScript,
      testScript: testScript ?? this.testScript,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<String>(collectionId.value);
    }
    if (folderId.present) {
      map['folder_id'] = Variable<String>(folderId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (bodyType.present) {
      map['body_type'] = Variable<String>(bodyType.value);
    }
    if (bodyContent.present) {
      map['body_content'] = Variable<String>(bodyContent.value);
    }
    if (authConfig.present) {
      map['auth_config'] = Variable<String>(authConfig.value);
    }
    if (preRequestScript.present) {
      map['pre_request_script'] = Variable<String>(preRequestScript.value);
    }
    if (testScript.present) {
      map['test_script'] = Variable<String>(testScript.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApiRequestsCompanion(')
          ..write('id: $id, ')
          ..write('collectionId: $collectionId, ')
          ..write('folderId: $folderId, ')
          ..write('name: $name, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('bodyType: $bodyType, ')
          ..write('bodyContent: $bodyContent, ')
          ..write('authConfig: $authConfig, ')
          ..write('preRequestScript: $preRequestScript, ')
          ..write('testScript: $testScript, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RequestHeadersTable extends RequestHeaders
    with TableInfo<$RequestHeadersTable, RequestHeader> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestHeadersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _requestIdMeta =
      const VerificationMeta('requestId');
  @override
  late final GeneratedColumn<String> requestId = GeneratedColumn<String>(
      'request_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES api_requests (id) ON DELETE CASCADE'));
  static const VerificationMeta _isEnabledMeta =
      const VerificationMeta('isEnabled');
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
      'is_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, requestId, isEnabled, key, value, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'request_headers';
  @override
  VerificationContext validateIntegrity(Insertable<RequestHeader> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('request_id')) {
      context.handle(_requestIdMeta,
          requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta));
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(_isEnabledMeta,
          isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta));
    }
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RequestHeader map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestHeader(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      requestId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}request_id'])!,
      isEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_enabled'])!,
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
    );
  }

  @override
  $RequestHeadersTable createAlias(String alias) {
    return $RequestHeadersTable(attachedDatabase, alias);
  }
}

class RequestHeader extends DataClass implements Insertable<RequestHeader> {
  final String id;
  final String requestId;
  final bool isEnabled;
  final String key;
  final String value;
  final String? description;
  const RequestHeader(
      {required this.id,
      required this.requestId,
      required this.isEnabled,
      required this.key,
      required this.value,
      this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['request_id'] = Variable<String>(requestId);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  RequestHeadersCompanion toCompanion(bool nullToAbsent) {
    return RequestHeadersCompanion(
      id: Value(id),
      requestId: Value(requestId),
      isEnabled: Value(isEnabled),
      key: Value(key),
      value: Value(value),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory RequestHeader.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestHeader(
      id: serializer.fromJson<String>(json['id']),
      requestId: serializer.fromJson<String>(json['requestId']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'requestId': serializer.toJson<String>(requestId),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'description': serializer.toJson<String?>(description),
    };
  }

  RequestHeader copyWith(
          {String? id,
          String? requestId,
          bool? isEnabled,
          String? key,
          String? value,
          Value<String?> description = const Value.absent()}) =>
      RequestHeader(
        id: id ?? this.id,
        requestId: requestId ?? this.requestId,
        isEnabled: isEnabled ?? this.isEnabled,
        key: key ?? this.key,
        value: value ?? this.value,
        description: description.present ? description.value : this.description,
      );
  RequestHeader copyWithCompanion(RequestHeadersCompanion data) {
    return RequestHeader(
      id: data.id.present ? data.id.value : this.id,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestHeader(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, requestId, isEnabled, key, value, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestHeader &&
          other.id == this.id &&
          other.requestId == this.requestId &&
          other.isEnabled == this.isEnabled &&
          other.key == this.key &&
          other.value == this.value &&
          other.description == this.description);
}

class RequestHeadersCompanion extends UpdateCompanion<RequestHeader> {
  final Value<String> id;
  final Value<String> requestId;
  final Value<bool> isEnabled;
  final Value<String> key;
  final Value<String> value;
  final Value<String?> description;
  final Value<int> rowid;
  const RequestHeadersCompanion({
    this.id = const Value.absent(),
    this.requestId = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RequestHeadersCompanion.insert({
    required String id,
    required String requestId,
    this.isEnabled = const Value.absent(),
    required String key,
    required String value,
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        requestId = Value(requestId),
        key = Value(key),
        value = Value(value);
  static Insertable<RequestHeader> custom({
    Expression<String>? id,
    Expression<String>? requestId,
    Expression<bool>? isEnabled,
    Expression<String>? key,
    Expression<String>? value,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (requestId != null) 'request_id': requestId,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RequestHeadersCompanion copyWith(
      {Value<String>? id,
      Value<String>? requestId,
      Value<bool>? isEnabled,
      Value<String>? key,
      Value<String>? value,
      Value<String?>? description,
      Value<int>? rowid}) {
    return RequestHeadersCompanion(
      id: id ?? this.id,
      requestId: requestId ?? this.requestId,
      isEnabled: isEnabled ?? this.isEnabled,
      key: key ?? this.key,
      value: value ?? this.value,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<String>(requestId.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RequestHeadersCompanion(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RequestParamsTable extends RequestParams
    with TableInfo<$RequestParamsTable, RequestParam> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestParamsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _requestIdMeta =
      const VerificationMeta('requestId');
  @override
  late final GeneratedColumn<String> requestId = GeneratedColumn<String>(
      'request_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES api_requests (id) ON DELETE CASCADE'));
  static const VerificationMeta _isEnabledMeta =
      const VerificationMeta('isEnabled');
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
      'is_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, requestId, isEnabled, key, value, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'request_params';
  @override
  VerificationContext validateIntegrity(Insertable<RequestParam> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('request_id')) {
      context.handle(_requestIdMeta,
          requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta));
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(_isEnabledMeta,
          isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta));
    }
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RequestParam map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestParam(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      requestId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}request_id'])!,
      isEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_enabled'])!,
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
    );
  }

  @override
  $RequestParamsTable createAlias(String alias) {
    return $RequestParamsTable(attachedDatabase, alias);
  }
}

class RequestParam extends DataClass implements Insertable<RequestParam> {
  final String id;
  final String requestId;
  final bool isEnabled;
  final String key;
  final String value;
  final String? description;
  const RequestParam(
      {required this.id,
      required this.requestId,
      required this.isEnabled,
      required this.key,
      required this.value,
      this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['request_id'] = Variable<String>(requestId);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  RequestParamsCompanion toCompanion(bool nullToAbsent) {
    return RequestParamsCompanion(
      id: Value(id),
      requestId: Value(requestId),
      isEnabled: Value(isEnabled),
      key: Value(key),
      value: Value(value),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory RequestParam.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestParam(
      id: serializer.fromJson<String>(json['id']),
      requestId: serializer.fromJson<String>(json['requestId']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'requestId': serializer.toJson<String>(requestId),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'description': serializer.toJson<String?>(description),
    };
  }

  RequestParam copyWith(
          {String? id,
          String? requestId,
          bool? isEnabled,
          String? key,
          String? value,
          Value<String?> description = const Value.absent()}) =>
      RequestParam(
        id: id ?? this.id,
        requestId: requestId ?? this.requestId,
        isEnabled: isEnabled ?? this.isEnabled,
        key: key ?? this.key,
        value: value ?? this.value,
        description: description.present ? description.value : this.description,
      );
  RequestParam copyWithCompanion(RequestParamsCompanion data) {
    return RequestParam(
      id: data.id.present ? data.id.value : this.id,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestParam(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, requestId, isEnabled, key, value, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestParam &&
          other.id == this.id &&
          other.requestId == this.requestId &&
          other.isEnabled == this.isEnabled &&
          other.key == this.key &&
          other.value == this.value &&
          other.description == this.description);
}

class RequestParamsCompanion extends UpdateCompanion<RequestParam> {
  final Value<String> id;
  final Value<String> requestId;
  final Value<bool> isEnabled;
  final Value<String> key;
  final Value<String> value;
  final Value<String?> description;
  final Value<int> rowid;
  const RequestParamsCompanion({
    this.id = const Value.absent(),
    this.requestId = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RequestParamsCompanion.insert({
    required String id,
    required String requestId,
    this.isEnabled = const Value.absent(),
    required String key,
    required String value,
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        requestId = Value(requestId),
        key = Value(key),
        value = Value(value);
  static Insertable<RequestParam> custom({
    Expression<String>? id,
    Expression<String>? requestId,
    Expression<bool>? isEnabled,
    Expression<String>? key,
    Expression<String>? value,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (requestId != null) 'request_id': requestId,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RequestParamsCompanion copyWith(
      {Value<String>? id,
      Value<String>? requestId,
      Value<bool>? isEnabled,
      Value<String>? key,
      Value<String>? value,
      Value<String?>? description,
      Value<int>? rowid}) {
    return RequestParamsCompanion(
      id: id ?? this.id,
      requestId: requestId ?? this.requestId,
      isEnabled: isEnabled ?? this.isEnabled,
      key: key ?? this.key,
      value: value ?? this.value,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<String>(requestId.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RequestParamsCompanion(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RequestBodyFieldsTable extends RequestBodyFields
    with TableInfo<$RequestBodyFieldsTable, RequestBodyField> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestBodyFieldsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _requestIdMeta =
      const VerificationMeta('requestId');
  @override
  late final GeneratedColumn<String> requestId = GeneratedColumn<String>(
      'request_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES api_requests (id) ON DELETE CASCADE'));
  static const VerificationMeta _isEnabledMeta =
      const VerificationMeta('isEnabled');
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
      'is_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, requestId, isEnabled, key, value, type, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'request_body_fields';
  @override
  VerificationContext validateIntegrity(Insertable<RequestBodyField> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('request_id')) {
      context.handle(_requestIdMeta,
          requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta));
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(_isEnabledMeta,
          isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta));
    }
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RequestBodyField map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestBodyField(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      requestId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}request_id'])!,
      isEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_enabled'])!,
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
    );
  }

  @override
  $RequestBodyFieldsTable createAlias(String alias) {
    return $RequestBodyFieldsTable(attachedDatabase, alias);
  }
}

class RequestBodyField extends DataClass
    implements Insertable<RequestBodyField> {
  final String id;
  final String requestId;
  final bool isEnabled;
  final String key;
  final String value;
  final String type;
  final String? description;
  const RequestBodyField(
      {required this.id,
      required this.requestId,
      required this.isEnabled,
      required this.key,
      required this.value,
      required this.type,
      this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['request_id'] = Variable<String>(requestId);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  RequestBodyFieldsCompanion toCompanion(bool nullToAbsent) {
    return RequestBodyFieldsCompanion(
      id: Value(id),
      requestId: Value(requestId),
      isEnabled: Value(isEnabled),
      key: Value(key),
      value: Value(value),
      type: Value(type),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory RequestBodyField.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestBodyField(
      id: serializer.fromJson<String>(json['id']),
      requestId: serializer.fromJson<String>(json['requestId']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      type: serializer.fromJson<String>(json['type']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'requestId': serializer.toJson<String>(requestId),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'type': serializer.toJson<String>(type),
      'description': serializer.toJson<String?>(description),
    };
  }

  RequestBodyField copyWith(
          {String? id,
          String? requestId,
          bool? isEnabled,
          String? key,
          String? value,
          String? type,
          Value<String?> description = const Value.absent()}) =>
      RequestBodyField(
        id: id ?? this.id,
        requestId: requestId ?? this.requestId,
        isEnabled: isEnabled ?? this.isEnabled,
        key: key ?? this.key,
        value: value ?? this.value,
        type: type ?? this.type,
        description: description.present ? description.value : this.description,
      );
  RequestBodyField copyWithCompanion(RequestBodyFieldsCompanion data) {
    return RequestBodyField(
      id: data.id.present ? data.id.value : this.id,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      type: data.type.present ? data.type.value : this.type,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestBodyField(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('type: $type, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, requestId, isEnabled, key, value, type, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestBodyField &&
          other.id == this.id &&
          other.requestId == this.requestId &&
          other.isEnabled == this.isEnabled &&
          other.key == this.key &&
          other.value == this.value &&
          other.type == this.type &&
          other.description == this.description);
}

class RequestBodyFieldsCompanion extends UpdateCompanion<RequestBodyField> {
  final Value<String> id;
  final Value<String> requestId;
  final Value<bool> isEnabled;
  final Value<String> key;
  final Value<String> value;
  final Value<String> type;
  final Value<String?> description;
  final Value<int> rowid;
  const RequestBodyFieldsCompanion({
    this.id = const Value.absent(),
    this.requestId = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.type = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RequestBodyFieldsCompanion.insert({
    required String id,
    required String requestId,
    this.isEnabled = const Value.absent(),
    required String key,
    required String value,
    required String type,
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        requestId = Value(requestId),
        key = Value(key),
        value = Value(value),
        type = Value(type);
  static Insertable<RequestBodyField> custom({
    Expression<String>? id,
    Expression<String>? requestId,
    Expression<bool>? isEnabled,
    Expression<String>? key,
    Expression<String>? value,
    Expression<String>? type,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (requestId != null) 'request_id': requestId,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (type != null) 'type': type,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RequestBodyFieldsCompanion copyWith(
      {Value<String>? id,
      Value<String>? requestId,
      Value<bool>? isEnabled,
      Value<String>? key,
      Value<String>? value,
      Value<String>? type,
      Value<String?>? description,
      Value<int>? rowid}) {
    return RequestBodyFieldsCompanion(
      id: id ?? this.id,
      requestId: requestId ?? this.requestId,
      isEnabled: isEnabled ?? this.isEnabled,
      key: key ?? this.key,
      value: value ?? this.value,
      type: type ?? this.type,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<String>(requestId.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RequestBodyFieldsCompanion(')
          ..write('id: $id, ')
          ..write('requestId: $requestId, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('type: $type, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EnvironmentsTable extends Environments
    with TableInfo<$EnvironmentsTable, Environment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnvironmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES workspaces (id) ON DELETE CASCADE'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, workspaceId, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'environments';
  @override
  VerificationContext validateIntegrity(Insertable<Environment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Environment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Environment(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $EnvironmentsTable createAlias(String alias) {
    return $EnvironmentsTable(attachedDatabase, alias);
  }
}

class Environment extends DataClass implements Insertable<Environment> {
  final String id;
  final String workspaceId;
  final String name;
  const Environment(
      {required this.id, required this.workspaceId, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workspace_id'] = Variable<String>(workspaceId);
    map['name'] = Variable<String>(name);
    return map;
  }

  EnvironmentsCompanion toCompanion(bool nullToAbsent) {
    return EnvironmentsCompanion(
      id: Value(id),
      workspaceId: Value(workspaceId),
      name: Value(name),
    );
  }

  factory Environment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Environment(
      id: serializer.fromJson<String>(json['id']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'name': serializer.toJson<String>(name),
    };
  }

  Environment copyWith({String? id, String? workspaceId, String? name}) =>
      Environment(
        id: id ?? this.id,
        workspaceId: workspaceId ?? this.workspaceId,
        name: name ?? this.name,
      );
  Environment copyWithCompanion(EnvironmentsCompanion data) {
    return Environment(
      id: data.id.present ? data.id.value : this.id,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Environment(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, workspaceId, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Environment &&
          other.id == this.id &&
          other.workspaceId == this.workspaceId &&
          other.name == this.name);
}

class EnvironmentsCompanion extends UpdateCompanion<Environment> {
  final Value<String> id;
  final Value<String> workspaceId;
  final Value<String> name;
  final Value<int> rowid;
  const EnvironmentsCompanion({
    this.id = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EnvironmentsCompanion.insert({
    required String id,
    required String workspaceId,
    required String name,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        workspaceId = Value(workspaceId),
        name = Value(name);
  static Insertable<Environment> custom({
    Expression<String>? id,
    Expression<String>? workspaceId,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EnvironmentsCompanion copyWith(
      {Value<String>? id,
      Value<String>? workspaceId,
      Value<String>? name,
      Value<int>? rowid}) {
    return EnvironmentsCompanion(
      id: id ?? this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentsCompanion(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EnvironmentVariablesTable extends EnvironmentVariables
    with TableInfo<$EnvironmentVariablesTable, EnvironmentVariable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnvironmentVariablesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _environmentIdMeta =
      const VerificationMeta('environmentId');
  @override
  late final GeneratedColumn<String> environmentId = GeneratedColumn<String>(
      'environment_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES environments (id) ON DELETE CASCADE'));
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isEnabledMeta =
      const VerificationMeta('isEnabled');
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
      'is_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, environmentId, key, value, isEnabled];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'environment_variables';
  @override
  VerificationContext validateIntegrity(
      Insertable<EnvironmentVariable> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('environment_id')) {
      context.handle(
          _environmentIdMeta,
          environmentId.isAcceptableOrUnknown(
              data['environment_id']!, _environmentIdMeta));
    } else if (isInserting) {
      context.missing(_environmentIdMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(_isEnabledMeta,
          isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EnvironmentVariable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EnvironmentVariable(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      environmentId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}environment_id'])!,
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
      isEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_enabled'])!,
    );
  }

  @override
  $EnvironmentVariablesTable createAlias(String alias) {
    return $EnvironmentVariablesTable(attachedDatabase, alias);
  }
}

class EnvironmentVariable extends DataClass
    implements Insertable<EnvironmentVariable> {
  final String id;
  final String environmentId;
  final String key;
  final String value;
  final bool isEnabled;
  const EnvironmentVariable(
      {required this.id,
      required this.environmentId,
      required this.key,
      required this.value,
      required this.isEnabled});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['environment_id'] = Variable<String>(environmentId);
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['is_enabled'] = Variable<bool>(isEnabled);
    return map;
  }

  EnvironmentVariablesCompanion toCompanion(bool nullToAbsent) {
    return EnvironmentVariablesCompanion(
      id: Value(id),
      environmentId: Value(environmentId),
      key: Value(key),
      value: Value(value),
      isEnabled: Value(isEnabled),
    );
  }

  factory EnvironmentVariable.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EnvironmentVariable(
      id: serializer.fromJson<String>(json['id']),
      environmentId: serializer.fromJson<String>(json['environmentId']),
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'environmentId': serializer.toJson<String>(environmentId),
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'isEnabled': serializer.toJson<bool>(isEnabled),
    };
  }

  EnvironmentVariable copyWith(
          {String? id,
          String? environmentId,
          String? key,
          String? value,
          bool? isEnabled}) =>
      EnvironmentVariable(
        id: id ?? this.id,
        environmentId: environmentId ?? this.environmentId,
        key: key ?? this.key,
        value: value ?? this.value,
        isEnabled: isEnabled ?? this.isEnabled,
      );
  EnvironmentVariable copyWithCompanion(EnvironmentVariablesCompanion data) {
    return EnvironmentVariable(
      id: data.id.present ? data.id.value : this.id,
      environmentId: data.environmentId.present
          ? data.environmentId.value
          : this.environmentId,
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentVariable(')
          ..write('id: $id, ')
          ..write('environmentId: $environmentId, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('isEnabled: $isEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, environmentId, key, value, isEnabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EnvironmentVariable &&
          other.id == this.id &&
          other.environmentId == this.environmentId &&
          other.key == this.key &&
          other.value == this.value &&
          other.isEnabled == this.isEnabled);
}

class EnvironmentVariablesCompanion
    extends UpdateCompanion<EnvironmentVariable> {
  final Value<String> id;
  final Value<String> environmentId;
  final Value<String> key;
  final Value<String> value;
  final Value<bool> isEnabled;
  final Value<int> rowid;
  const EnvironmentVariablesCompanion({
    this.id = const Value.absent(),
    this.environmentId = const Value.absent(),
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EnvironmentVariablesCompanion.insert({
    required String id,
    required String environmentId,
    required String key,
    required String value,
    this.isEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        environmentId = Value(environmentId),
        key = Value(key),
        value = Value(value);
  static Insertable<EnvironmentVariable> custom({
    Expression<String>? id,
    Expression<String>? environmentId,
    Expression<String>? key,
    Expression<String>? value,
    Expression<bool>? isEnabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (environmentId != null) 'environment_id': environmentId,
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EnvironmentVariablesCompanion copyWith(
      {Value<String>? id,
      Value<String>? environmentId,
      Value<String>? key,
      Value<String>? value,
      Value<bool>? isEnabled,
      Value<int>? rowid}) {
    return EnvironmentVariablesCompanion(
      id: id ?? this.id,
      environmentId: environmentId ?? this.environmentId,
      key: key ?? this.key,
      value: value ?? this.value,
      isEnabled: isEnabled ?? this.isEnabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (environmentId.present) {
      map['environment_id'] = Variable<String>(environmentId.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentVariablesCompanion(')
          ..write('id: $id, ')
          ..write('environmentId: $environmentId, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HistoryEntriesTable extends HistoryEntries
    with TableInfo<$HistoryEntriesTable, HistoryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HistoryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES workspaces (id) ON DELETE CASCADE'));
  static const VerificationMeta _environmentIdMeta =
      const VerificationMeta('environmentId');
  @override
  late final GeneratedColumn<String> environmentId = GeneratedColumn<String>(
      'environment_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES environments (id) ON DELETE SET NULL'));
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
      'method', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
      'url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusCodeMeta =
      const VerificationMeta('statusCode');
  @override
  late final GeneratedColumn<int> statusCode = GeneratedColumn<int>(
      'status_code', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _durationMsMeta =
      const VerificationMeta('durationMs');
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
      'duration_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        workspaceId,
        environmentId,
        method,
        url,
        statusCode,
        timestamp,
        durationMs
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'history_entries';
  @override
  VerificationContext validateIntegrity(Insertable<HistoryEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('environment_id')) {
      context.handle(
          _environmentIdMeta,
          environmentId.isAcceptableOrUnknown(
              data['environment_id']!, _environmentIdMeta));
    }
    if (data.containsKey('method')) {
      context.handle(_methodMeta,
          method.isAcceptableOrUnknown(data['method']!, _methodMeta));
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
          _urlMeta, url.isAcceptableOrUnknown(data['url']!, _urlMeta));
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('status_code')) {
      context.handle(
          _statusCodeMeta,
          statusCode.isAcceptableOrUnknown(
              data['status_code']!, _statusCodeMeta));
    } else if (isInserting) {
      context.missing(_statusCodeMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
          _durationMsMeta,
          durationMs.isAcceptableOrUnknown(
              data['duration_ms']!, _durationMsMeta));
    } else if (isInserting) {
      context.missing(_durationMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HistoryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HistoryEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id'])!,
      environmentId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}environment_id']),
      method: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}method'])!,
      url: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}url'])!,
      statusCode: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}status_code'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
      durationMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_ms'])!,
    );
  }

  @override
  $HistoryEntriesTable createAlias(String alias) {
    return $HistoryEntriesTable(attachedDatabase, alias);
  }
}

class HistoryEntry extends DataClass implements Insertable<HistoryEntry> {
  final String id;
  final String workspaceId;
  final String? environmentId;
  final String method;
  final String url;
  final int statusCode;
  final DateTime timestamp;
  final int durationMs;
  const HistoryEntry(
      {required this.id,
      required this.workspaceId,
      this.environmentId,
      required this.method,
      required this.url,
      required this.statusCode,
      required this.timestamp,
      required this.durationMs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workspace_id'] = Variable<String>(workspaceId);
    if (!nullToAbsent || environmentId != null) {
      map['environment_id'] = Variable<String>(environmentId);
    }
    map['method'] = Variable<String>(method);
    map['url'] = Variable<String>(url);
    map['status_code'] = Variable<int>(statusCode);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['duration_ms'] = Variable<int>(durationMs);
    return map;
  }

  HistoryEntriesCompanion toCompanion(bool nullToAbsent) {
    return HistoryEntriesCompanion(
      id: Value(id),
      workspaceId: Value(workspaceId),
      environmentId: environmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(environmentId),
      method: Value(method),
      url: Value(url),
      statusCode: Value(statusCode),
      timestamp: Value(timestamp),
      durationMs: Value(durationMs),
    );
  }

  factory HistoryEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HistoryEntry(
      id: serializer.fromJson<String>(json['id']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      environmentId: serializer.fromJson<String?>(json['environmentId']),
      method: serializer.fromJson<String>(json['method']),
      url: serializer.fromJson<String>(json['url']),
      statusCode: serializer.fromJson<int>(json['statusCode']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'environmentId': serializer.toJson<String?>(environmentId),
      'method': serializer.toJson<String>(method),
      'url': serializer.toJson<String>(url),
      'statusCode': serializer.toJson<int>(statusCode),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'durationMs': serializer.toJson<int>(durationMs),
    };
  }

  HistoryEntry copyWith(
          {String? id,
          String? workspaceId,
          Value<String?> environmentId = const Value.absent(),
          String? method,
          String? url,
          int? statusCode,
          DateTime? timestamp,
          int? durationMs}) =>
      HistoryEntry(
        id: id ?? this.id,
        workspaceId: workspaceId ?? this.workspaceId,
        environmentId:
            environmentId.present ? environmentId.value : this.environmentId,
        method: method ?? this.method,
        url: url ?? this.url,
        statusCode: statusCode ?? this.statusCode,
        timestamp: timestamp ?? this.timestamp,
        durationMs: durationMs ?? this.durationMs,
      );
  HistoryEntry copyWithCompanion(HistoryEntriesCompanion data) {
    return HistoryEntry(
      id: data.id.present ? data.id.value : this.id,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      environmentId: data.environmentId.present
          ? data.environmentId.value
          : this.environmentId,
      method: data.method.present ? data.method.value : this.method,
      url: data.url.present ? data.url.value : this.url,
      statusCode:
          data.statusCode.present ? data.statusCode.value : this.statusCode,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      durationMs:
          data.durationMs.present ? data.durationMs.value : this.durationMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HistoryEntry(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('environmentId: $environmentId, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('statusCode: $statusCode, ')
          ..write('timestamp: $timestamp, ')
          ..write('durationMs: $durationMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, workspaceId, environmentId, method, url,
      statusCode, timestamp, durationMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HistoryEntry &&
          other.id == this.id &&
          other.workspaceId == this.workspaceId &&
          other.environmentId == this.environmentId &&
          other.method == this.method &&
          other.url == this.url &&
          other.statusCode == this.statusCode &&
          other.timestamp == this.timestamp &&
          other.durationMs == this.durationMs);
}

class HistoryEntriesCompanion extends UpdateCompanion<HistoryEntry> {
  final Value<String> id;
  final Value<String> workspaceId;
  final Value<String?> environmentId;
  final Value<String> method;
  final Value<String> url;
  final Value<int> statusCode;
  final Value<DateTime> timestamp;
  final Value<int> durationMs;
  final Value<int> rowid;
  const HistoryEntriesCompanion({
    this.id = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.environmentId = const Value.absent(),
    this.method = const Value.absent(),
    this.url = const Value.absent(),
    this.statusCode = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HistoryEntriesCompanion.insert({
    required String id,
    required String workspaceId,
    this.environmentId = const Value.absent(),
    required String method,
    required String url,
    required int statusCode,
    required DateTime timestamp,
    required int durationMs,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        workspaceId = Value(workspaceId),
        method = Value(method),
        url = Value(url),
        statusCode = Value(statusCode),
        timestamp = Value(timestamp),
        durationMs = Value(durationMs);
  static Insertable<HistoryEntry> custom({
    Expression<String>? id,
    Expression<String>? workspaceId,
    Expression<String>? environmentId,
    Expression<String>? method,
    Expression<String>? url,
    Expression<int>? statusCode,
    Expression<DateTime>? timestamp,
    Expression<int>? durationMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (environmentId != null) 'environment_id': environmentId,
      if (method != null) 'method': method,
      if (url != null) 'url': url,
      if (statusCode != null) 'status_code': statusCode,
      if (timestamp != null) 'timestamp': timestamp,
      if (durationMs != null) 'duration_ms': durationMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HistoryEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? workspaceId,
      Value<String?>? environmentId,
      Value<String>? method,
      Value<String>? url,
      Value<int>? statusCode,
      Value<DateTime>? timestamp,
      Value<int>? durationMs,
      Value<int>? rowid}) {
    return HistoryEntriesCompanion(
      id: id ?? this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      environmentId: environmentId ?? this.environmentId,
      method: method ?? this.method,
      url: url ?? this.url,
      statusCode: statusCode ?? this.statusCode,
      timestamp: timestamp ?? this.timestamp,
      durationMs: durationMs ?? this.durationMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (environmentId.present) {
      map['environment_id'] = Variable<String>(environmentId.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (statusCode.present) {
      map['status_code'] = Variable<int>(statusCode.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HistoryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('environmentId: $environmentId, ')
          ..write('method: $method, ')
          ..write('url: $url, ')
          ..write('statusCode: $statusCode, ')
          ..write('timestamp: $timestamp, ')
          ..write('durationMs: $durationMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WorkspacesTable workspaces = $WorkspacesTable(this);
  late final $CollectionsTable collections = $CollectionsTable(this);
  late final $RequestFoldersTable requestFolders = $RequestFoldersTable(this);
  late final $ApiRequestsTable apiRequests = $ApiRequestsTable(this);
  late final $RequestHeadersTable requestHeaders = $RequestHeadersTable(this);
  late final $RequestParamsTable requestParams = $RequestParamsTable(this);
  late final $RequestBodyFieldsTable requestBodyFields =
      $RequestBodyFieldsTable(this);
  late final $EnvironmentsTable environments = $EnvironmentsTable(this);
  late final $EnvironmentVariablesTable environmentVariables =
      $EnvironmentVariablesTable(this);
  late final $HistoryEntriesTable historyEntries = $HistoryEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        workspaces,
        collections,
        requestFolders,
        apiRequests,
        requestHeaders,
        requestParams,
        requestBodyFields,
        environments,
        environmentVariables,
        historyEntries
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('workspaces',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('collections', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('collections',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('request_folders', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('request_folders',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('request_folders', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('collections',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('api_requests', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('request_folders',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('api_requests', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('api_requests',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('request_headers', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('api_requests',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('request_params', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('api_requests',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('request_body_fields', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('workspaces',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('environments', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('environments',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('environment_variables', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('workspaces',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('history_entries', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('environments',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('history_entries', kind: UpdateKind.update),
            ],
          ),
        ],
      );
}

typedef $$WorkspacesTableCreateCompanionBuilder = WorkspacesCompanion Function({
  required String id,
  required String name,
  Value<String?> description,
  Value<int> rowid,
});
typedef $$WorkspacesTableUpdateCompanionBuilder = WorkspacesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> description,
  Value<int> rowid,
});

final class $$WorkspacesTableReferences
    extends BaseReferences<_$AppDatabase, $WorkspacesTable, Workspace> {
  $$WorkspacesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CollectionsTable, List<Collection>>
      _collectionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.collections,
              aliasName: $_aliasNameGenerator(
                  db.workspaces.id, db.collections.workspaceId));

  $$CollectionsTableProcessedTableManager get collectionsRefs {
    final manager = $$CollectionsTableTableManager($_db, $_db.collections)
        .filter((f) => f.workspaceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_collectionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$EnvironmentsTable, List<Environment>>
      _environmentsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.environments,
              aliasName: $_aliasNameGenerator(
                  db.workspaces.id, db.environments.workspaceId));

  $$EnvironmentsTableProcessedTableManager get environmentsRefs {
    final manager = $$EnvironmentsTableTableManager($_db, $_db.environments)
        .filter((f) => f.workspaceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_environmentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$HistoryEntriesTable, List<HistoryEntry>>
      _historyEntriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.historyEntries,
              aliasName: $_aliasNameGenerator(
                  db.workspaces.id, db.historyEntries.workspaceId));

  $$HistoryEntriesTableProcessedTableManager get historyEntriesRefs {
    final manager = $$HistoryEntriesTableTableManager($_db, $_db.historyEntries)
        .filter((f) => f.workspaceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_historyEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkspacesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  Expression<bool> collectionsRefs(
      Expression<bool> Function($$CollectionsTableFilterComposer f) f) {
    final $$CollectionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.collections,
        getReferencedColumn: (t) => t.workspaceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CollectionsTableFilterComposer(
              $db: $db,
              $table: $db.collections,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> environmentsRefs(
      Expression<bool> Function($$EnvironmentsTableFilterComposer f) f) {
    final $$EnvironmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.environments,
        getReferencedColumn: (t) => t.workspaceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EnvironmentsTableFilterComposer(
              $db: $db,
              $table: $db.environments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> historyEntriesRefs(
      Expression<bool> Function($$HistoryEntriesTableFilterComposer f) f) {
    final $$HistoryEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.historyEntries,
        getReferencedColumn: (t) => t.workspaceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$HistoryEntriesTableFilterComposer(
              $db: $db,
              $table: $db.historyEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkspacesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));
}

class $$WorkspacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  Expression<T> collectionsRefs<T extends Object>(
      Expression<T> Function($$CollectionsTableAnnotationComposer a) f) {
    final $$CollectionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.collections,
        getReferencedColumn: (t) => t.workspaceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CollectionsTableAnnotationComposer(
              $db: $db,
              $table: $db.collections,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> environmentsRefs<T extends Object>(
      Expression<T> Function($$EnvironmentsTableAnnotationComposer a) f) {
    final $$EnvironmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.environments,
        getReferencedColumn: (t) => t.workspaceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EnvironmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.environments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> historyEntriesRefs<T extends Object>(
      Expression<T> Function($$HistoryEntriesTableAnnotationComposer a) f) {
    final $$HistoryEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.historyEntries,
        getReferencedColumn: (t) => t.workspaceId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$HistoryEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.historyEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkspacesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkspacesTable,
    Workspace,
    $$WorkspacesTableFilterComposer,
    $$WorkspacesTableOrderingComposer,
    $$WorkspacesTableAnnotationComposer,
    $$WorkspacesTableCreateCompanionBuilder,
    $$WorkspacesTableUpdateCompanionBuilder,
    (Workspace, $$WorkspacesTableReferences),
    Workspace,
    PrefetchHooks Function(
        {bool collectionsRefs,
        bool environmentsRefs,
        bool historyEntriesRefs})> {
  $$WorkspacesTableTableManager(_$AppDatabase db, $WorkspacesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkspacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkspacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkspacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkspacesCompanion(
            id: id,
            name: name,
            description: description,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkspacesCompanion.insert(
            id: id,
            name: name,
            description: description,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WorkspacesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {collectionsRefs = false,
              environmentsRefs = false,
              historyEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (collectionsRefs) db.collections,
                if (environmentsRefs) db.environments,
                if (historyEntriesRefs) db.historyEntries
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (collectionsRefs)
                    await $_getPrefetchedData<Workspace, $WorkspacesTable,
                            Collection>(
                        currentTable: table,
                        referencedTable: $$WorkspacesTableReferences
                            ._collectionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkspacesTableReferences(db, table, p0)
                                .collectionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.workspaceId == item.id),
                        typedResults: items),
                  if (environmentsRefs)
                    await $_getPrefetchedData<Workspace, $WorkspacesTable,
                            Environment>(
                        currentTable: table,
                        referencedTable: $$WorkspacesTableReferences
                            ._environmentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkspacesTableReferences(db, table, p0)
                                .environmentsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.workspaceId == item.id),
                        typedResults: items),
                  if (historyEntriesRefs)
                    await $_getPrefetchedData<Workspace, $WorkspacesTable,
                            HistoryEntry>(
                        currentTable: table,
                        referencedTable: $$WorkspacesTableReferences
                            ._historyEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkspacesTableReferences(db, table, p0)
                                .historyEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.workspaceId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WorkspacesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkspacesTable,
    Workspace,
    $$WorkspacesTableFilterComposer,
    $$WorkspacesTableOrderingComposer,
    $$WorkspacesTableAnnotationComposer,
    $$WorkspacesTableCreateCompanionBuilder,
    $$WorkspacesTableUpdateCompanionBuilder,
    (Workspace, $$WorkspacesTableReferences),
    Workspace,
    PrefetchHooks Function(
        {bool collectionsRefs,
        bool environmentsRefs,
        bool historyEntriesRefs})>;
typedef $$CollectionsTableCreateCompanionBuilder = CollectionsCompanion
    Function({
  required String id,
  required String workspaceId,
  required String name,
  Value<String?> description,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$CollectionsTableUpdateCompanionBuilder = CollectionsCompanion
    Function({
  Value<String> id,
  Value<String> workspaceId,
  Value<String> name,
  Value<String?> description,
  Value<int> sortOrder,
  Value<int> rowid,
});

final class $$CollectionsTableReferences
    extends BaseReferences<_$AppDatabase, $CollectionsTable, Collection> {
  $$CollectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias(
          $_aliasNameGenerator(db.collections.workspaceId, db.workspaces.id));

  $$WorkspacesTableProcessedTableManager get workspaceId {
    final $_column = $_itemColumn<String>('workspace_id')!;

    final manager = $$WorkspacesTableTableManager($_db, $_db.workspaces)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$RequestFoldersTable, List<RequestFolder>>
      _requestFoldersRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.requestFolders,
              aliasName: $_aliasNameGenerator(
                  db.collections.id, db.requestFolders.collectionId));

  $$RequestFoldersTableProcessedTableManager get requestFoldersRefs {
    final manager = $$RequestFoldersTableTableManager($_db, $_db.requestFolders)
        .filter(
            (f) => f.collectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_requestFoldersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ApiRequestsTable, List<ApiRequest>>
      _apiRequestsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.apiRequests,
              aliasName: $_aliasNameGenerator(
                  db.collections.id, db.apiRequests.collectionId));

  $$ApiRequestsTableProcessedTableManager get apiRequestsRefs {
    final manager = $$ApiRequestsTableTableManager($_db, $_db.apiRequests)
        .filter(
            (f) => f.collectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_apiRequestsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CollectionsTableFilterComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workspaceId,
        referencedTable: $db.workspaces,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkspacesTableFilterComposer(
              $db: $db,
              $table: $db.workspaces,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> requestFoldersRefs(
      Expression<bool> Function($$RequestFoldersTableFilterComposer f) f) {
    final $$RequestFoldersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.requestFolders,
        getReferencedColumn: (t) => t.collectionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestFoldersTableFilterComposer(
              $db: $db,
              $table: $db.requestFolders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> apiRequestsRefs(
      Expression<bool> Function($$ApiRequestsTableFilterComposer f) f) {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.collectionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableFilterComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CollectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workspaceId,
        referencedTable: $db.workspaces,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkspacesTableOrderingComposer(
              $db: $db,
              $table: $db.workspaces,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CollectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$WorkspacesTableAnnotationComposer get workspaceId {
    final $$WorkspacesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workspaceId,
        referencedTable: $db.workspaces,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkspacesTableAnnotationComposer(
              $db: $db,
              $table: $db.workspaces,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> requestFoldersRefs<T extends Object>(
      Expression<T> Function($$RequestFoldersTableAnnotationComposer a) f) {
    final $$RequestFoldersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.requestFolders,
        getReferencedColumn: (t) => t.collectionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestFoldersTableAnnotationComposer(
              $db: $db,
              $table: $db.requestFolders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> apiRequestsRefs<T extends Object>(
      Expression<T> Function($$ApiRequestsTableAnnotationComposer a) f) {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.collectionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableAnnotationComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CollectionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CollectionsTable,
    Collection,
    $$CollectionsTableFilterComposer,
    $$CollectionsTableOrderingComposer,
    $$CollectionsTableAnnotationComposer,
    $$CollectionsTableCreateCompanionBuilder,
    $$CollectionsTableUpdateCompanionBuilder,
    (Collection, $$CollectionsTableReferences),
    Collection,
    PrefetchHooks Function(
        {bool workspaceId, bool requestFoldersRefs, bool apiRequestsRefs})> {
  $$CollectionsTableTableManager(_$AppDatabase db, $CollectionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CollectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CollectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CollectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> workspaceId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CollectionsCompanion(
            id: id,
            workspaceId: workspaceId,
            name: name,
            description: description,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String workspaceId,
            required String name,
            Value<String?> description = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CollectionsCompanion.insert(
            id: id,
            workspaceId: workspaceId,
            name: name,
            description: description,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CollectionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workspaceId = false,
              requestFoldersRefs = false,
              apiRequestsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (requestFoldersRefs) db.requestFolders,
                if (apiRequestsRefs) db.apiRequests
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workspaceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workspaceId,
                    referencedTable:
                        $$CollectionsTableReferences._workspaceIdTable(db),
                    referencedColumn:
                        $$CollectionsTableReferences._workspaceIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (requestFoldersRefs)
                    await $_getPrefetchedData<Collection, $CollectionsTable,
                            RequestFolder>(
                        currentTable: table,
                        referencedTable: $$CollectionsTableReferences
                            ._requestFoldersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CollectionsTableReferences(db, table, p0)
                                .requestFoldersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.collectionId == item.id),
                        typedResults: items),
                  if (apiRequestsRefs)
                    await $_getPrefetchedData<Collection, $CollectionsTable,
                            ApiRequest>(
                        currentTable: table,
                        referencedTable: $$CollectionsTableReferences
                            ._apiRequestsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CollectionsTableReferences(db, table, p0)
                                .apiRequestsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.collectionId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CollectionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CollectionsTable,
    Collection,
    $$CollectionsTableFilterComposer,
    $$CollectionsTableOrderingComposer,
    $$CollectionsTableAnnotationComposer,
    $$CollectionsTableCreateCompanionBuilder,
    $$CollectionsTableUpdateCompanionBuilder,
    (Collection, $$CollectionsTableReferences),
    Collection,
    PrefetchHooks Function(
        {bool workspaceId, bool requestFoldersRefs, bool apiRequestsRefs})>;
typedef $$RequestFoldersTableCreateCompanionBuilder = RequestFoldersCompanion
    Function({
  required String id,
  required String collectionId,
  Value<String?> parentFolderId,
  required String name,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$RequestFoldersTableUpdateCompanionBuilder = RequestFoldersCompanion
    Function({
  Value<String> id,
  Value<String> collectionId,
  Value<String?> parentFolderId,
  Value<String> name,
  Value<int> sortOrder,
  Value<int> rowid,
});

final class $$RequestFoldersTableReferences
    extends BaseReferences<_$AppDatabase, $RequestFoldersTable, RequestFolder> {
  $$RequestFoldersTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $CollectionsTable _collectionIdTable(_$AppDatabase db) =>
      db.collections.createAlias($_aliasNameGenerator(
          db.requestFolders.collectionId, db.collections.id));

  $$CollectionsTableProcessedTableManager get collectionId {
    final $_column = $_itemColumn<String>('collection_id')!;

    final manager = $$CollectionsTableTableManager($_db, $_db.collections)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_collectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $RequestFoldersTable _parentFolderIdTable(_$AppDatabase db) =>
      db.requestFolders.createAlias($_aliasNameGenerator(
          db.requestFolders.parentFolderId, db.requestFolders.id));

  $$RequestFoldersTableProcessedTableManager? get parentFolderId {
    final $_column = $_itemColumn<String>('parent_folder_id');
    if ($_column == null) return null;
    final manager = $$RequestFoldersTableTableManager($_db, $_db.requestFolders)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_parentFolderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ApiRequestsTable, List<ApiRequest>>
      _apiRequestsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.apiRequests,
              aliasName: $_aliasNameGenerator(
                  db.requestFolders.id, db.apiRequests.folderId));

  $$ApiRequestsTableProcessedTableManager get apiRequestsRefs {
    final manager = $$ApiRequestsTableTableManager($_db, $_db.apiRequests)
        .filter((f) => f.folderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_apiRequestsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RequestFoldersTableFilterComposer
    extends Composer<_$AppDatabase, $RequestFoldersTable> {
  $$RequestFoldersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  $$CollectionsTableFilterComposer get collectionId {
    final $$CollectionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.collectionId,
        referencedTable: $db.collections,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CollectionsTableFilterComposer(
              $db: $db,
              $table: $db.collections,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RequestFoldersTableFilterComposer get parentFolderId {
    final $$RequestFoldersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parentFolderId,
        referencedTable: $db.requestFolders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestFoldersTableFilterComposer(
              $db: $db,
              $table: $db.requestFolders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> apiRequestsRefs(
      Expression<bool> Function($$ApiRequestsTableFilterComposer f) f) {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.folderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableFilterComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RequestFoldersTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestFoldersTable> {
  $$RequestFoldersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  $$CollectionsTableOrderingComposer get collectionId {
    final $$CollectionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.collectionId,
        referencedTable: $db.collections,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CollectionsTableOrderingComposer(
              $db: $db,
              $table: $db.collections,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RequestFoldersTableOrderingComposer get parentFolderId {
    final $$RequestFoldersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parentFolderId,
        referencedTable: $db.requestFolders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestFoldersTableOrderingComposer(
              $db: $db,
              $table: $db.requestFolders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestFoldersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestFoldersTable> {
  $$RequestFoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$CollectionsTableAnnotationComposer get collectionId {
    final $$CollectionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.collectionId,
        referencedTable: $db.collections,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CollectionsTableAnnotationComposer(
              $db: $db,
              $table: $db.collections,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RequestFoldersTableAnnotationComposer get parentFolderId {
    final $$RequestFoldersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parentFolderId,
        referencedTable: $db.requestFolders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestFoldersTableAnnotationComposer(
              $db: $db,
              $table: $db.requestFolders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> apiRequestsRefs<T extends Object>(
      Expression<T> Function($$ApiRequestsTableAnnotationComposer a) f) {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.folderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableAnnotationComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RequestFoldersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RequestFoldersTable,
    RequestFolder,
    $$RequestFoldersTableFilterComposer,
    $$RequestFoldersTableOrderingComposer,
    $$RequestFoldersTableAnnotationComposer,
    $$RequestFoldersTableCreateCompanionBuilder,
    $$RequestFoldersTableUpdateCompanionBuilder,
    (RequestFolder, $$RequestFoldersTableReferences),
    RequestFolder,
    PrefetchHooks Function(
        {bool collectionId, bool parentFolderId, bool apiRequestsRefs})> {
  $$RequestFoldersTableTableManager(
      _$AppDatabase db, $RequestFoldersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RequestFoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RequestFoldersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RequestFoldersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> collectionId = const Value.absent(),
            Value<String?> parentFolderId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RequestFoldersCompanion(
            id: id,
            collectionId: collectionId,
            parentFolderId: parentFolderId,
            name: name,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String collectionId,
            Value<String?> parentFolderId = const Value.absent(),
            required String name,
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RequestFoldersCompanion.insert(
            id: id,
            collectionId: collectionId,
            parentFolderId: parentFolderId,
            name: name,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RequestFoldersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {collectionId = false,
              parentFolderId = false,
              apiRequestsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (apiRequestsRefs) db.apiRequests],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (collectionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.collectionId,
                    referencedTable:
                        $$RequestFoldersTableReferences._collectionIdTable(db),
                    referencedColumn: $$RequestFoldersTableReferences
                        ._collectionIdTable(db)
                        .id,
                  ) as T;
                }
                if (parentFolderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.parentFolderId,
                    referencedTable: $$RequestFoldersTableReferences
                        ._parentFolderIdTable(db),
                    referencedColumn: $$RequestFoldersTableReferences
                        ._parentFolderIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (apiRequestsRefs)
                    await $_getPrefetchedData<RequestFolder,
                            $RequestFoldersTable, ApiRequest>(
                        currentTable: table,
                        referencedTable: $$RequestFoldersTableReferences
                            ._apiRequestsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RequestFoldersTableReferences(db, table, p0)
                                .apiRequestsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.folderId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$RequestFoldersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RequestFoldersTable,
    RequestFolder,
    $$RequestFoldersTableFilterComposer,
    $$RequestFoldersTableOrderingComposer,
    $$RequestFoldersTableAnnotationComposer,
    $$RequestFoldersTableCreateCompanionBuilder,
    $$RequestFoldersTableUpdateCompanionBuilder,
    (RequestFolder, $$RequestFoldersTableReferences),
    RequestFolder,
    PrefetchHooks Function(
        {bool collectionId, bool parentFolderId, bool apiRequestsRefs})>;
typedef $$ApiRequestsTableCreateCompanionBuilder = ApiRequestsCompanion
    Function({
  required String id,
  Value<String?> collectionId,
  Value<String?> folderId,
  required String name,
  required String method,
  required String url,
  required String bodyType,
  Value<String?> bodyContent,
  Value<String?> authConfig,
  Value<String?> preRequestScript,
  Value<String?> testScript,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$ApiRequestsTableUpdateCompanionBuilder = ApiRequestsCompanion
    Function({
  Value<String> id,
  Value<String?> collectionId,
  Value<String?> folderId,
  Value<String> name,
  Value<String> method,
  Value<String> url,
  Value<String> bodyType,
  Value<String?> bodyContent,
  Value<String?> authConfig,
  Value<String?> preRequestScript,
  Value<String?> testScript,
  Value<int> sortOrder,
  Value<int> rowid,
});

final class $$ApiRequestsTableReferences
    extends BaseReferences<_$AppDatabase, $ApiRequestsTable, ApiRequest> {
  $$ApiRequestsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CollectionsTable _collectionIdTable(_$AppDatabase db) =>
      db.collections.createAlias(
          $_aliasNameGenerator(db.apiRequests.collectionId, db.collections.id));

  $$CollectionsTableProcessedTableManager? get collectionId {
    final $_column = $_itemColumn<String>('collection_id');
    if ($_column == null) return null;
    final manager = $$CollectionsTableTableManager($_db, $_db.collections)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_collectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $RequestFoldersTable _folderIdTable(_$AppDatabase db) =>
      db.requestFolders.createAlias(
          $_aliasNameGenerator(db.apiRequests.folderId, db.requestFolders.id));

  $$RequestFoldersTableProcessedTableManager? get folderId {
    final $_column = $_itemColumn<String>('folder_id');
    if ($_column == null) return null;
    final manager = $$RequestFoldersTableTableManager($_db, $_db.requestFolders)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$RequestHeadersTable, List<RequestHeader>>
      _requestHeadersRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.requestHeaders,
              aliasName: $_aliasNameGenerator(
                  db.apiRequests.id, db.requestHeaders.requestId));

  $$RequestHeadersTableProcessedTableManager get requestHeadersRefs {
    final manager = $$RequestHeadersTableTableManager($_db, $_db.requestHeaders)
        .filter((f) => f.requestId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_requestHeadersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$RequestParamsTable, List<RequestParam>>
      _requestParamsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.requestParams,
              aliasName: $_aliasNameGenerator(
                  db.apiRequests.id, db.requestParams.requestId));

  $$RequestParamsTableProcessedTableManager get requestParamsRefs {
    final manager = $$RequestParamsTableTableManager($_db, $_db.requestParams)
        .filter((f) => f.requestId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_requestParamsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$RequestBodyFieldsTable, List<RequestBodyField>>
      _requestBodyFieldsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.requestBodyFields,
              aliasName: $_aliasNameGenerator(
                  db.apiRequests.id, db.requestBodyFields.requestId));

  $$RequestBodyFieldsTableProcessedTableManager get requestBodyFieldsRefs {
    final manager = $$RequestBodyFieldsTableTableManager(
            $_db, $_db.requestBodyFields)
        .filter((f) => f.requestId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_requestBodyFieldsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ApiRequestsTableFilterComposer
    extends Composer<_$AppDatabase, $ApiRequestsTable> {
  $$ApiRequestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get method => $composableBuilder(
      column: $table.method, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get url => $composableBuilder(
      column: $table.url, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bodyType => $composableBuilder(
      column: $table.bodyType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bodyContent => $composableBuilder(
      column: $table.bodyContent, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get authConfig => $composableBuilder(
      column: $table.authConfig, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get preRequestScript => $composableBuilder(
      column: $table.preRequestScript,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get testScript => $composableBuilder(
      column: $table.testScript, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  $$CollectionsTableFilterComposer get collectionId {
    final $$CollectionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.collectionId,
        referencedTable: $db.collections,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CollectionsTableFilterComposer(
              $db: $db,
              $table: $db.collections,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RequestFoldersTableFilterComposer get folderId {
    final $$RequestFoldersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.folderId,
        referencedTable: $db.requestFolders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestFoldersTableFilterComposer(
              $db: $db,
              $table: $db.requestFolders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> requestHeadersRefs(
      Expression<bool> Function($$RequestHeadersTableFilterComposer f) f) {
    final $$RequestHeadersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.requestHeaders,
        getReferencedColumn: (t) => t.requestId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestHeadersTableFilterComposer(
              $db: $db,
              $table: $db.requestHeaders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> requestParamsRefs(
      Expression<bool> Function($$RequestParamsTableFilterComposer f) f) {
    final $$RequestParamsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.requestParams,
        getReferencedColumn: (t) => t.requestId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestParamsTableFilterComposer(
              $db: $db,
              $table: $db.requestParams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> requestBodyFieldsRefs(
      Expression<bool> Function($$RequestBodyFieldsTableFilterComposer f) f) {
    final $$RequestBodyFieldsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.requestBodyFields,
        getReferencedColumn: (t) => t.requestId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestBodyFieldsTableFilterComposer(
              $db: $db,
              $table: $db.requestBodyFields,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ApiRequestsTableOrderingComposer
    extends Composer<_$AppDatabase, $ApiRequestsTable> {
  $$ApiRequestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get method => $composableBuilder(
      column: $table.method, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get url => $composableBuilder(
      column: $table.url, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bodyType => $composableBuilder(
      column: $table.bodyType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bodyContent => $composableBuilder(
      column: $table.bodyContent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get authConfig => $composableBuilder(
      column: $table.authConfig, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get preRequestScript => $composableBuilder(
      column: $table.preRequestScript,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get testScript => $composableBuilder(
      column: $table.testScript, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  $$CollectionsTableOrderingComposer get collectionId {
    final $$CollectionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.collectionId,
        referencedTable: $db.collections,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CollectionsTableOrderingComposer(
              $db: $db,
              $table: $db.collections,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RequestFoldersTableOrderingComposer get folderId {
    final $$RequestFoldersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.folderId,
        referencedTable: $db.requestFolders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestFoldersTableOrderingComposer(
              $db: $db,
              $table: $db.requestFolders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ApiRequestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ApiRequestsTable> {
  $$ApiRequestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get bodyType =>
      $composableBuilder(column: $table.bodyType, builder: (column) => column);

  GeneratedColumn<String> get bodyContent => $composableBuilder(
      column: $table.bodyContent, builder: (column) => column);

  GeneratedColumn<String> get authConfig => $composableBuilder(
      column: $table.authConfig, builder: (column) => column);

  GeneratedColumn<String> get preRequestScript => $composableBuilder(
      column: $table.preRequestScript, builder: (column) => column);

  GeneratedColumn<String> get testScript => $composableBuilder(
      column: $table.testScript, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$CollectionsTableAnnotationComposer get collectionId {
    final $$CollectionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.collectionId,
        referencedTable: $db.collections,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CollectionsTableAnnotationComposer(
              $db: $db,
              $table: $db.collections,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RequestFoldersTableAnnotationComposer get folderId {
    final $$RequestFoldersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.folderId,
        referencedTable: $db.requestFolders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestFoldersTableAnnotationComposer(
              $db: $db,
              $table: $db.requestFolders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> requestHeadersRefs<T extends Object>(
      Expression<T> Function($$RequestHeadersTableAnnotationComposer a) f) {
    final $$RequestHeadersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.requestHeaders,
        getReferencedColumn: (t) => t.requestId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestHeadersTableAnnotationComposer(
              $db: $db,
              $table: $db.requestHeaders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> requestParamsRefs<T extends Object>(
      Expression<T> Function($$RequestParamsTableAnnotationComposer a) f) {
    final $$RequestParamsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.requestParams,
        getReferencedColumn: (t) => t.requestId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RequestParamsTableAnnotationComposer(
              $db: $db,
              $table: $db.requestParams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> requestBodyFieldsRefs<T extends Object>(
      Expression<T> Function($$RequestBodyFieldsTableAnnotationComposer a) f) {
    final $$RequestBodyFieldsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.requestBodyFields,
            getReferencedColumn: (t) => t.requestId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$RequestBodyFieldsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.requestBodyFields,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$ApiRequestsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ApiRequestsTable,
    ApiRequest,
    $$ApiRequestsTableFilterComposer,
    $$ApiRequestsTableOrderingComposer,
    $$ApiRequestsTableAnnotationComposer,
    $$ApiRequestsTableCreateCompanionBuilder,
    $$ApiRequestsTableUpdateCompanionBuilder,
    (ApiRequest, $$ApiRequestsTableReferences),
    ApiRequest,
    PrefetchHooks Function(
        {bool collectionId,
        bool folderId,
        bool requestHeadersRefs,
        bool requestParamsRefs,
        bool requestBodyFieldsRefs})> {
  $$ApiRequestsTableTableManager(_$AppDatabase db, $ApiRequestsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ApiRequestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ApiRequestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ApiRequestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> collectionId = const Value.absent(),
            Value<String?> folderId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> method = const Value.absent(),
            Value<String> url = const Value.absent(),
            Value<String> bodyType = const Value.absent(),
            Value<String?> bodyContent = const Value.absent(),
            Value<String?> authConfig = const Value.absent(),
            Value<String?> preRequestScript = const Value.absent(),
            Value<String?> testScript = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ApiRequestsCompanion(
            id: id,
            collectionId: collectionId,
            folderId: folderId,
            name: name,
            method: method,
            url: url,
            bodyType: bodyType,
            bodyContent: bodyContent,
            authConfig: authConfig,
            preRequestScript: preRequestScript,
            testScript: testScript,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> collectionId = const Value.absent(),
            Value<String?> folderId = const Value.absent(),
            required String name,
            required String method,
            required String url,
            required String bodyType,
            Value<String?> bodyContent = const Value.absent(),
            Value<String?> authConfig = const Value.absent(),
            Value<String?> preRequestScript = const Value.absent(),
            Value<String?> testScript = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ApiRequestsCompanion.insert(
            id: id,
            collectionId: collectionId,
            folderId: folderId,
            name: name,
            method: method,
            url: url,
            bodyType: bodyType,
            bodyContent: bodyContent,
            authConfig: authConfig,
            preRequestScript: preRequestScript,
            testScript: testScript,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ApiRequestsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {collectionId = false,
              folderId = false,
              requestHeadersRefs = false,
              requestParamsRefs = false,
              requestBodyFieldsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (requestHeadersRefs) db.requestHeaders,
                if (requestParamsRefs) db.requestParams,
                if (requestBodyFieldsRefs) db.requestBodyFields
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (collectionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.collectionId,
                    referencedTable:
                        $$ApiRequestsTableReferences._collectionIdTable(db),
                    referencedColumn:
                        $$ApiRequestsTableReferences._collectionIdTable(db).id,
                  ) as T;
                }
                if (folderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.folderId,
                    referencedTable:
                        $$ApiRequestsTableReferences._folderIdTable(db),
                    referencedColumn:
                        $$ApiRequestsTableReferences._folderIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (requestHeadersRefs)
                    await $_getPrefetchedData<ApiRequest, $ApiRequestsTable,
                            RequestHeader>(
                        currentTable: table,
                        referencedTable: $$ApiRequestsTableReferences
                            ._requestHeadersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ApiRequestsTableReferences(db, table, p0)
                                .requestHeadersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.requestId == item.id),
                        typedResults: items),
                  if (requestParamsRefs)
                    await $_getPrefetchedData<ApiRequest, $ApiRequestsTable,
                            RequestParam>(
                        currentTable: table,
                        referencedTable: $$ApiRequestsTableReferences
                            ._requestParamsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ApiRequestsTableReferences(db, table, p0)
                                .requestParamsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.requestId == item.id),
                        typedResults: items),
                  if (requestBodyFieldsRefs)
                    await $_getPrefetchedData<ApiRequest, $ApiRequestsTable,
                            RequestBodyField>(
                        currentTable: table,
                        referencedTable: $$ApiRequestsTableReferences
                            ._requestBodyFieldsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ApiRequestsTableReferences(db, table, p0)
                                .requestBodyFieldsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.requestId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ApiRequestsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ApiRequestsTable,
    ApiRequest,
    $$ApiRequestsTableFilterComposer,
    $$ApiRequestsTableOrderingComposer,
    $$ApiRequestsTableAnnotationComposer,
    $$ApiRequestsTableCreateCompanionBuilder,
    $$ApiRequestsTableUpdateCompanionBuilder,
    (ApiRequest, $$ApiRequestsTableReferences),
    ApiRequest,
    PrefetchHooks Function(
        {bool collectionId,
        bool folderId,
        bool requestHeadersRefs,
        bool requestParamsRefs,
        bool requestBodyFieldsRefs})>;
typedef $$RequestHeadersTableCreateCompanionBuilder = RequestHeadersCompanion
    Function({
  required String id,
  required String requestId,
  Value<bool> isEnabled,
  required String key,
  required String value,
  Value<String?> description,
  Value<int> rowid,
});
typedef $$RequestHeadersTableUpdateCompanionBuilder = RequestHeadersCompanion
    Function({
  Value<String> id,
  Value<String> requestId,
  Value<bool> isEnabled,
  Value<String> key,
  Value<String> value,
  Value<String?> description,
  Value<int> rowid,
});

final class $$RequestHeadersTableReferences
    extends BaseReferences<_$AppDatabase, $RequestHeadersTable, RequestHeader> {
  $$RequestHeadersTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ApiRequestsTable _requestIdTable(_$AppDatabase db) =>
      db.apiRequests.createAlias(
          $_aliasNameGenerator(db.requestHeaders.requestId, db.apiRequests.id));

  $$ApiRequestsTableProcessedTableManager get requestId {
    final $_column = $_itemColumn<String>('request_id')!;

    final manager = $$ApiRequestsTableTableManager($_db, $_db.apiRequests)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_requestIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RequestHeadersTableFilterComposer
    extends Composer<_$AppDatabase, $RequestHeadersTable> {
  $$RequestHeadersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  $$ApiRequestsTableFilterComposer get requestId {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.requestId,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableFilterComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestHeadersTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestHeadersTable> {
  $$RequestHeadersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  $$ApiRequestsTableOrderingComposer get requestId {
    final $$ApiRequestsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.requestId,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableOrderingComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestHeadersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestHeadersTable> {
  $$RequestHeadersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  $$ApiRequestsTableAnnotationComposer get requestId {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.requestId,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableAnnotationComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestHeadersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RequestHeadersTable,
    RequestHeader,
    $$RequestHeadersTableFilterComposer,
    $$RequestHeadersTableOrderingComposer,
    $$RequestHeadersTableAnnotationComposer,
    $$RequestHeadersTableCreateCompanionBuilder,
    $$RequestHeadersTableUpdateCompanionBuilder,
    (RequestHeader, $$RequestHeadersTableReferences),
    RequestHeader,
    PrefetchHooks Function({bool requestId})> {
  $$RequestHeadersTableTableManager(
      _$AppDatabase db, $RequestHeadersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RequestHeadersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RequestHeadersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RequestHeadersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> requestId = const Value.absent(),
            Value<bool> isEnabled = const Value.absent(),
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RequestHeadersCompanion(
            id: id,
            requestId: requestId,
            isEnabled: isEnabled,
            key: key,
            value: value,
            description: description,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String requestId,
            Value<bool> isEnabled = const Value.absent(),
            required String key,
            required String value,
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RequestHeadersCompanion.insert(
            id: id,
            requestId: requestId,
            isEnabled: isEnabled,
            key: key,
            value: value,
            description: description,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RequestHeadersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({requestId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (requestId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.requestId,
                    referencedTable:
                        $$RequestHeadersTableReferences._requestIdTable(db),
                    referencedColumn:
                        $$RequestHeadersTableReferences._requestIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$RequestHeadersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RequestHeadersTable,
    RequestHeader,
    $$RequestHeadersTableFilterComposer,
    $$RequestHeadersTableOrderingComposer,
    $$RequestHeadersTableAnnotationComposer,
    $$RequestHeadersTableCreateCompanionBuilder,
    $$RequestHeadersTableUpdateCompanionBuilder,
    (RequestHeader, $$RequestHeadersTableReferences),
    RequestHeader,
    PrefetchHooks Function({bool requestId})>;
typedef $$RequestParamsTableCreateCompanionBuilder = RequestParamsCompanion
    Function({
  required String id,
  required String requestId,
  Value<bool> isEnabled,
  required String key,
  required String value,
  Value<String?> description,
  Value<int> rowid,
});
typedef $$RequestParamsTableUpdateCompanionBuilder = RequestParamsCompanion
    Function({
  Value<String> id,
  Value<String> requestId,
  Value<bool> isEnabled,
  Value<String> key,
  Value<String> value,
  Value<String?> description,
  Value<int> rowid,
});

final class $$RequestParamsTableReferences
    extends BaseReferences<_$AppDatabase, $RequestParamsTable, RequestParam> {
  $$RequestParamsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ApiRequestsTable _requestIdTable(_$AppDatabase db) =>
      db.apiRequests.createAlias(
          $_aliasNameGenerator(db.requestParams.requestId, db.apiRequests.id));

  $$ApiRequestsTableProcessedTableManager get requestId {
    final $_column = $_itemColumn<String>('request_id')!;

    final manager = $$ApiRequestsTableTableManager($_db, $_db.apiRequests)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_requestIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RequestParamsTableFilterComposer
    extends Composer<_$AppDatabase, $RequestParamsTable> {
  $$RequestParamsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  $$ApiRequestsTableFilterComposer get requestId {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.requestId,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableFilterComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestParamsTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestParamsTable> {
  $$RequestParamsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  $$ApiRequestsTableOrderingComposer get requestId {
    final $$ApiRequestsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.requestId,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableOrderingComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestParamsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestParamsTable> {
  $$RequestParamsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  $$ApiRequestsTableAnnotationComposer get requestId {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.requestId,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableAnnotationComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestParamsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RequestParamsTable,
    RequestParam,
    $$RequestParamsTableFilterComposer,
    $$RequestParamsTableOrderingComposer,
    $$RequestParamsTableAnnotationComposer,
    $$RequestParamsTableCreateCompanionBuilder,
    $$RequestParamsTableUpdateCompanionBuilder,
    (RequestParam, $$RequestParamsTableReferences),
    RequestParam,
    PrefetchHooks Function({bool requestId})> {
  $$RequestParamsTableTableManager(_$AppDatabase db, $RequestParamsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RequestParamsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RequestParamsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RequestParamsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> requestId = const Value.absent(),
            Value<bool> isEnabled = const Value.absent(),
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RequestParamsCompanion(
            id: id,
            requestId: requestId,
            isEnabled: isEnabled,
            key: key,
            value: value,
            description: description,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String requestId,
            Value<bool> isEnabled = const Value.absent(),
            required String key,
            required String value,
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RequestParamsCompanion.insert(
            id: id,
            requestId: requestId,
            isEnabled: isEnabled,
            key: key,
            value: value,
            description: description,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RequestParamsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({requestId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (requestId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.requestId,
                    referencedTable:
                        $$RequestParamsTableReferences._requestIdTable(db),
                    referencedColumn:
                        $$RequestParamsTableReferences._requestIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$RequestParamsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RequestParamsTable,
    RequestParam,
    $$RequestParamsTableFilterComposer,
    $$RequestParamsTableOrderingComposer,
    $$RequestParamsTableAnnotationComposer,
    $$RequestParamsTableCreateCompanionBuilder,
    $$RequestParamsTableUpdateCompanionBuilder,
    (RequestParam, $$RequestParamsTableReferences),
    RequestParam,
    PrefetchHooks Function({bool requestId})>;
typedef $$RequestBodyFieldsTableCreateCompanionBuilder
    = RequestBodyFieldsCompanion Function({
  required String id,
  required String requestId,
  Value<bool> isEnabled,
  required String key,
  required String value,
  required String type,
  Value<String?> description,
  Value<int> rowid,
});
typedef $$RequestBodyFieldsTableUpdateCompanionBuilder
    = RequestBodyFieldsCompanion Function({
  Value<String> id,
  Value<String> requestId,
  Value<bool> isEnabled,
  Value<String> key,
  Value<String> value,
  Value<String> type,
  Value<String?> description,
  Value<int> rowid,
});

final class $$RequestBodyFieldsTableReferences extends BaseReferences<
    _$AppDatabase, $RequestBodyFieldsTable, RequestBodyField> {
  $$RequestBodyFieldsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ApiRequestsTable _requestIdTable(_$AppDatabase db) =>
      db.apiRequests.createAlias($_aliasNameGenerator(
          db.requestBodyFields.requestId, db.apiRequests.id));

  $$ApiRequestsTableProcessedTableManager get requestId {
    final $_column = $_itemColumn<String>('request_id')!;

    final manager = $$ApiRequestsTableTableManager($_db, $_db.apiRequests)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_requestIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RequestBodyFieldsTableFilterComposer
    extends Composer<_$AppDatabase, $RequestBodyFieldsTable> {
  $$RequestBodyFieldsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  $$ApiRequestsTableFilterComposer get requestId {
    final $$ApiRequestsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.requestId,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableFilterComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestBodyFieldsTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestBodyFieldsTable> {
  $$RequestBodyFieldsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  $$ApiRequestsTableOrderingComposer get requestId {
    final $$ApiRequestsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.requestId,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableOrderingComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestBodyFieldsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestBodyFieldsTable> {
  $$RequestBodyFieldsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  $$ApiRequestsTableAnnotationComposer get requestId {
    final $$ApiRequestsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.requestId,
        referencedTable: $db.apiRequests,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ApiRequestsTableAnnotationComposer(
              $db: $db,
              $table: $db.apiRequests,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RequestBodyFieldsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RequestBodyFieldsTable,
    RequestBodyField,
    $$RequestBodyFieldsTableFilterComposer,
    $$RequestBodyFieldsTableOrderingComposer,
    $$RequestBodyFieldsTableAnnotationComposer,
    $$RequestBodyFieldsTableCreateCompanionBuilder,
    $$RequestBodyFieldsTableUpdateCompanionBuilder,
    (RequestBodyField, $$RequestBodyFieldsTableReferences),
    RequestBodyField,
    PrefetchHooks Function({bool requestId})> {
  $$RequestBodyFieldsTableTableManager(
      _$AppDatabase db, $RequestBodyFieldsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RequestBodyFieldsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RequestBodyFieldsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RequestBodyFieldsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> requestId = const Value.absent(),
            Value<bool> isEnabled = const Value.absent(),
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RequestBodyFieldsCompanion(
            id: id,
            requestId: requestId,
            isEnabled: isEnabled,
            key: key,
            value: value,
            type: type,
            description: description,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String requestId,
            Value<bool> isEnabled = const Value.absent(),
            required String key,
            required String value,
            required String type,
            Value<String?> description = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RequestBodyFieldsCompanion.insert(
            id: id,
            requestId: requestId,
            isEnabled: isEnabled,
            key: key,
            value: value,
            type: type,
            description: description,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RequestBodyFieldsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({requestId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (requestId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.requestId,
                    referencedTable:
                        $$RequestBodyFieldsTableReferences._requestIdTable(db),
                    referencedColumn: $$RequestBodyFieldsTableReferences
                        ._requestIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$RequestBodyFieldsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RequestBodyFieldsTable,
    RequestBodyField,
    $$RequestBodyFieldsTableFilterComposer,
    $$RequestBodyFieldsTableOrderingComposer,
    $$RequestBodyFieldsTableAnnotationComposer,
    $$RequestBodyFieldsTableCreateCompanionBuilder,
    $$RequestBodyFieldsTableUpdateCompanionBuilder,
    (RequestBodyField, $$RequestBodyFieldsTableReferences),
    RequestBodyField,
    PrefetchHooks Function({bool requestId})>;
typedef $$EnvironmentsTableCreateCompanionBuilder = EnvironmentsCompanion
    Function({
  required String id,
  required String workspaceId,
  required String name,
  Value<int> rowid,
});
typedef $$EnvironmentsTableUpdateCompanionBuilder = EnvironmentsCompanion
    Function({
  Value<String> id,
  Value<String> workspaceId,
  Value<String> name,
  Value<int> rowid,
});

final class $$EnvironmentsTableReferences
    extends BaseReferences<_$AppDatabase, $EnvironmentsTable, Environment> {
  $$EnvironmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias(
          $_aliasNameGenerator(db.environments.workspaceId, db.workspaces.id));

  $$WorkspacesTableProcessedTableManager get workspaceId {
    final $_column = $_itemColumn<String>('workspace_id')!;

    final manager = $$WorkspacesTableTableManager($_db, $_db.workspaces)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$EnvironmentVariablesTable,
      List<EnvironmentVariable>> _environmentVariablesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.environmentVariables,
          aliasName: $_aliasNameGenerator(
              db.environments.id, db.environmentVariables.environmentId));

  $$EnvironmentVariablesTableProcessedTableManager
      get environmentVariablesRefs {
    final manager = $$EnvironmentVariablesTableTableManager(
            $_db, $_db.environmentVariables)
        .filter(
            (f) => f.environmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_environmentVariablesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$HistoryEntriesTable, List<HistoryEntry>>
      _historyEntriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.historyEntries,
              aliasName: $_aliasNameGenerator(
                  db.environments.id, db.historyEntries.environmentId));

  $$HistoryEntriesTableProcessedTableManager get historyEntriesRefs {
    final manager = $$HistoryEntriesTableTableManager($_db, $_db.historyEntries)
        .filter(
            (f) => f.environmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_historyEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$EnvironmentsTableFilterComposer
    extends Composer<_$AppDatabase, $EnvironmentsTable> {
  $$EnvironmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workspaceId,
        referencedTable: $db.workspaces,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkspacesTableFilterComposer(
              $db: $db,
              $table: $db.workspaces,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> environmentVariablesRefs(
      Expression<bool> Function($$EnvironmentVariablesTableFilterComposer f)
          f) {
    final $$EnvironmentVariablesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.environmentVariables,
        getReferencedColumn: (t) => t.environmentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EnvironmentVariablesTableFilterComposer(
              $db: $db,
              $table: $db.environmentVariables,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> historyEntriesRefs(
      Expression<bool> Function($$HistoryEntriesTableFilterComposer f) f) {
    final $$HistoryEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.historyEntries,
        getReferencedColumn: (t) => t.environmentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$HistoryEntriesTableFilterComposer(
              $db: $db,
              $table: $db.historyEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EnvironmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $EnvironmentsTable> {
  $$EnvironmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workspaceId,
        referencedTable: $db.workspaces,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkspacesTableOrderingComposer(
              $db: $db,
              $table: $db.workspaces,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$EnvironmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EnvironmentsTable> {
  $$EnvironmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  $$WorkspacesTableAnnotationComposer get workspaceId {
    final $$WorkspacesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workspaceId,
        referencedTable: $db.workspaces,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkspacesTableAnnotationComposer(
              $db: $db,
              $table: $db.workspaces,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> environmentVariablesRefs<T extends Object>(
      Expression<T> Function($$EnvironmentVariablesTableAnnotationComposer a)
          f) {
    final $$EnvironmentVariablesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.environmentVariables,
            getReferencedColumn: (t) => t.environmentId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$EnvironmentVariablesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.environmentVariables,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> historyEntriesRefs<T extends Object>(
      Expression<T> Function($$HistoryEntriesTableAnnotationComposer a) f) {
    final $$HistoryEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.historyEntries,
        getReferencedColumn: (t) => t.environmentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$HistoryEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.historyEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EnvironmentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EnvironmentsTable,
    Environment,
    $$EnvironmentsTableFilterComposer,
    $$EnvironmentsTableOrderingComposer,
    $$EnvironmentsTableAnnotationComposer,
    $$EnvironmentsTableCreateCompanionBuilder,
    $$EnvironmentsTableUpdateCompanionBuilder,
    (Environment, $$EnvironmentsTableReferences),
    Environment,
    PrefetchHooks Function(
        {bool workspaceId,
        bool environmentVariablesRefs,
        bool historyEntriesRefs})> {
  $$EnvironmentsTableTableManager(_$AppDatabase db, $EnvironmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EnvironmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EnvironmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EnvironmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> workspaceId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EnvironmentsCompanion(
            id: id,
            workspaceId: workspaceId,
            name: name,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String workspaceId,
            required String name,
            Value<int> rowid = const Value.absent(),
          }) =>
              EnvironmentsCompanion.insert(
            id: id,
            workspaceId: workspaceId,
            name: name,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$EnvironmentsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workspaceId = false,
              environmentVariablesRefs = false,
              historyEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (environmentVariablesRefs) db.environmentVariables,
                if (historyEntriesRefs) db.historyEntries
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workspaceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workspaceId,
                    referencedTable:
                        $$EnvironmentsTableReferences._workspaceIdTable(db),
                    referencedColumn:
                        $$EnvironmentsTableReferences._workspaceIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (environmentVariablesRefs)
                    await $_getPrefetchedData<Environment, $EnvironmentsTable,
                            EnvironmentVariable>(
                        currentTable: table,
                        referencedTable: $$EnvironmentsTableReferences
                            ._environmentVariablesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EnvironmentsTableReferences(db, table, p0)
                                .environmentVariablesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.environmentId == item.id),
                        typedResults: items),
                  if (historyEntriesRefs)
                    await $_getPrefetchedData<Environment, $EnvironmentsTable,
                            HistoryEntry>(
                        currentTable: table,
                        referencedTable: $$EnvironmentsTableReferences
                            ._historyEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EnvironmentsTableReferences(db, table, p0)
                                .historyEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.environmentId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$EnvironmentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $EnvironmentsTable,
    Environment,
    $$EnvironmentsTableFilterComposer,
    $$EnvironmentsTableOrderingComposer,
    $$EnvironmentsTableAnnotationComposer,
    $$EnvironmentsTableCreateCompanionBuilder,
    $$EnvironmentsTableUpdateCompanionBuilder,
    (Environment, $$EnvironmentsTableReferences),
    Environment,
    PrefetchHooks Function(
        {bool workspaceId,
        bool environmentVariablesRefs,
        bool historyEntriesRefs})>;
typedef $$EnvironmentVariablesTableCreateCompanionBuilder
    = EnvironmentVariablesCompanion Function({
  required String id,
  required String environmentId,
  required String key,
  required String value,
  Value<bool> isEnabled,
  Value<int> rowid,
});
typedef $$EnvironmentVariablesTableUpdateCompanionBuilder
    = EnvironmentVariablesCompanion Function({
  Value<String> id,
  Value<String> environmentId,
  Value<String> key,
  Value<String> value,
  Value<bool> isEnabled,
  Value<int> rowid,
});

final class $$EnvironmentVariablesTableReferences extends BaseReferences<
    _$AppDatabase, $EnvironmentVariablesTable, EnvironmentVariable> {
  $$EnvironmentVariablesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $EnvironmentsTable _environmentIdTable(_$AppDatabase db) =>
      db.environments.createAlias($_aliasNameGenerator(
          db.environmentVariables.environmentId, db.environments.id));

  $$EnvironmentsTableProcessedTableManager get environmentId {
    final $_column = $_itemColumn<String>('environment_id')!;

    final manager = $$EnvironmentsTableTableManager($_db, $_db.environments)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_environmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$EnvironmentVariablesTableFilterComposer
    extends Composer<_$AppDatabase, $EnvironmentVariablesTable> {
  $$EnvironmentVariablesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnFilters(column));

  $$EnvironmentsTableFilterComposer get environmentId {
    final $$EnvironmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.environmentId,
        referencedTable: $db.environments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EnvironmentsTableFilterComposer(
              $db: $db,
              $table: $db.environments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$EnvironmentVariablesTableOrderingComposer
    extends Composer<_$AppDatabase, $EnvironmentVariablesTable> {
  $$EnvironmentVariablesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnOrderings(column));

  $$EnvironmentsTableOrderingComposer get environmentId {
    final $$EnvironmentsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.environmentId,
        referencedTable: $db.environments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EnvironmentsTableOrderingComposer(
              $db: $db,
              $table: $db.environments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$EnvironmentVariablesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EnvironmentVariablesTable> {
  $$EnvironmentVariablesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  $$EnvironmentsTableAnnotationComposer get environmentId {
    final $$EnvironmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.environmentId,
        referencedTable: $db.environments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EnvironmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.environments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$EnvironmentVariablesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EnvironmentVariablesTable,
    EnvironmentVariable,
    $$EnvironmentVariablesTableFilterComposer,
    $$EnvironmentVariablesTableOrderingComposer,
    $$EnvironmentVariablesTableAnnotationComposer,
    $$EnvironmentVariablesTableCreateCompanionBuilder,
    $$EnvironmentVariablesTableUpdateCompanionBuilder,
    (EnvironmentVariable, $$EnvironmentVariablesTableReferences),
    EnvironmentVariable,
    PrefetchHooks Function({bool environmentId})> {
  $$EnvironmentVariablesTableTableManager(
      _$AppDatabase db, $EnvironmentVariablesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EnvironmentVariablesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EnvironmentVariablesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EnvironmentVariablesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> environmentId = const Value.absent(),
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<bool> isEnabled = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EnvironmentVariablesCompanion(
            id: id,
            environmentId: environmentId,
            key: key,
            value: value,
            isEnabled: isEnabled,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String environmentId,
            required String key,
            required String value,
            Value<bool> isEnabled = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EnvironmentVariablesCompanion.insert(
            id: id,
            environmentId: environmentId,
            key: key,
            value: value,
            isEnabled: isEnabled,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$EnvironmentVariablesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({environmentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (environmentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.environmentId,
                    referencedTable: $$EnvironmentVariablesTableReferences
                        ._environmentIdTable(db),
                    referencedColumn: $$EnvironmentVariablesTableReferences
                        ._environmentIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$EnvironmentVariablesTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $EnvironmentVariablesTable,
        EnvironmentVariable,
        $$EnvironmentVariablesTableFilterComposer,
        $$EnvironmentVariablesTableOrderingComposer,
        $$EnvironmentVariablesTableAnnotationComposer,
        $$EnvironmentVariablesTableCreateCompanionBuilder,
        $$EnvironmentVariablesTableUpdateCompanionBuilder,
        (EnvironmentVariable, $$EnvironmentVariablesTableReferences),
        EnvironmentVariable,
        PrefetchHooks Function({bool environmentId})>;
typedef $$HistoryEntriesTableCreateCompanionBuilder = HistoryEntriesCompanion
    Function({
  required String id,
  required String workspaceId,
  Value<String?> environmentId,
  required String method,
  required String url,
  required int statusCode,
  required DateTime timestamp,
  required int durationMs,
  Value<int> rowid,
});
typedef $$HistoryEntriesTableUpdateCompanionBuilder = HistoryEntriesCompanion
    Function({
  Value<String> id,
  Value<String> workspaceId,
  Value<String?> environmentId,
  Value<String> method,
  Value<String> url,
  Value<int> statusCode,
  Value<DateTime> timestamp,
  Value<int> durationMs,
  Value<int> rowid,
});

final class $$HistoryEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $HistoryEntriesTable, HistoryEntry> {
  $$HistoryEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias($_aliasNameGenerator(
          db.historyEntries.workspaceId, db.workspaces.id));

  $$WorkspacesTableProcessedTableManager get workspaceId {
    final $_column = $_itemColumn<String>('workspace_id')!;

    final manager = $$WorkspacesTableTableManager($_db, $_db.workspaces)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $EnvironmentsTable _environmentIdTable(_$AppDatabase db) =>
      db.environments.createAlias($_aliasNameGenerator(
          db.historyEntries.environmentId, db.environments.id));

  $$EnvironmentsTableProcessedTableManager? get environmentId {
    final $_column = $_itemColumn<String>('environment_id');
    if ($_column == null) return null;
    final manager = $$EnvironmentsTableTableManager($_db, $_db.environments)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_environmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$HistoryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $HistoryEntriesTable> {
  $$HistoryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get method => $composableBuilder(
      column: $table.method, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get url => $composableBuilder(
      column: $table.url, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get statusCode => $composableBuilder(
      column: $table.statusCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnFilters(column));

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workspaceId,
        referencedTable: $db.workspaces,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkspacesTableFilterComposer(
              $db: $db,
              $table: $db.workspaces,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EnvironmentsTableFilterComposer get environmentId {
    final $$EnvironmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.environmentId,
        referencedTable: $db.environments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EnvironmentsTableFilterComposer(
              $db: $db,
              $table: $db.environments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HistoryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $HistoryEntriesTable> {
  $$HistoryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get method => $composableBuilder(
      column: $table.method, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get url => $composableBuilder(
      column: $table.url, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get statusCode => $composableBuilder(
      column: $table.statusCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnOrderings(column));

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workspaceId,
        referencedTable: $db.workspaces,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkspacesTableOrderingComposer(
              $db: $db,
              $table: $db.workspaces,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EnvironmentsTableOrderingComposer get environmentId {
    final $$EnvironmentsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.environmentId,
        referencedTable: $db.environments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EnvironmentsTableOrderingComposer(
              $db: $db,
              $table: $db.environments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HistoryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HistoryEntriesTable> {
  $$HistoryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<int> get statusCode => $composableBuilder(
      column: $table.statusCode, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => column);

  $$WorkspacesTableAnnotationComposer get workspaceId {
    final $$WorkspacesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workspaceId,
        referencedTable: $db.workspaces,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkspacesTableAnnotationComposer(
              $db: $db,
              $table: $db.workspaces,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EnvironmentsTableAnnotationComposer get environmentId {
    final $$EnvironmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.environmentId,
        referencedTable: $db.environments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EnvironmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.environments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HistoryEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HistoryEntriesTable,
    HistoryEntry,
    $$HistoryEntriesTableFilterComposer,
    $$HistoryEntriesTableOrderingComposer,
    $$HistoryEntriesTableAnnotationComposer,
    $$HistoryEntriesTableCreateCompanionBuilder,
    $$HistoryEntriesTableUpdateCompanionBuilder,
    (HistoryEntry, $$HistoryEntriesTableReferences),
    HistoryEntry,
    PrefetchHooks Function({bool workspaceId, bool environmentId})> {
  $$HistoryEntriesTableTableManager(
      _$AppDatabase db, $HistoryEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HistoryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HistoryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HistoryEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> workspaceId = const Value.absent(),
            Value<String?> environmentId = const Value.absent(),
            Value<String> method = const Value.absent(),
            Value<String> url = const Value.absent(),
            Value<int> statusCode = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<int> durationMs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              HistoryEntriesCompanion(
            id: id,
            workspaceId: workspaceId,
            environmentId: environmentId,
            method: method,
            url: url,
            statusCode: statusCode,
            timestamp: timestamp,
            durationMs: durationMs,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String workspaceId,
            Value<String?> environmentId = const Value.absent(),
            required String method,
            required String url,
            required int statusCode,
            required DateTime timestamp,
            required int durationMs,
            Value<int> rowid = const Value.absent(),
          }) =>
              HistoryEntriesCompanion.insert(
            id: id,
            workspaceId: workspaceId,
            environmentId: environmentId,
            method: method,
            url: url,
            statusCode: statusCode,
            timestamp: timestamp,
            durationMs: durationMs,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$HistoryEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workspaceId = false, environmentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workspaceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workspaceId,
                    referencedTable:
                        $$HistoryEntriesTableReferences._workspaceIdTable(db),
                    referencedColumn: $$HistoryEntriesTableReferences
                        ._workspaceIdTable(db)
                        .id,
                  ) as T;
                }
                if (environmentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.environmentId,
                    referencedTable:
                        $$HistoryEntriesTableReferences._environmentIdTable(db),
                    referencedColumn: $$HistoryEntriesTableReferences
                        ._environmentIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$HistoryEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $HistoryEntriesTable,
    HistoryEntry,
    $$HistoryEntriesTableFilterComposer,
    $$HistoryEntriesTableOrderingComposer,
    $$HistoryEntriesTableAnnotationComposer,
    $$HistoryEntriesTableCreateCompanionBuilder,
    $$HistoryEntriesTableUpdateCompanionBuilder,
    (HistoryEntry, $$HistoryEntriesTableReferences),
    HistoryEntry,
    PrefetchHooks Function({bool workspaceId, bool environmentId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WorkspacesTableTableManager get workspaces =>
      $$WorkspacesTableTableManager(_db, _db.workspaces);
  $$CollectionsTableTableManager get collections =>
      $$CollectionsTableTableManager(_db, _db.collections);
  $$RequestFoldersTableTableManager get requestFolders =>
      $$RequestFoldersTableTableManager(_db, _db.requestFolders);
  $$ApiRequestsTableTableManager get apiRequests =>
      $$ApiRequestsTableTableManager(_db, _db.apiRequests);
  $$RequestHeadersTableTableManager get requestHeaders =>
      $$RequestHeadersTableTableManager(_db, _db.requestHeaders);
  $$RequestParamsTableTableManager get requestParams =>
      $$RequestParamsTableTableManager(_db, _db.requestParams);
  $$RequestBodyFieldsTableTableManager get requestBodyFields =>
      $$RequestBodyFieldsTableTableManager(_db, _db.requestBodyFields);
  $$EnvironmentsTableTableManager get environments =>
      $$EnvironmentsTableTableManager(_db, _db.environments);
  $$EnvironmentVariablesTableTableManager get environmentVariables =>
      $$EnvironmentVariablesTableTableManager(_db, _db.environmentVariables);
  $$HistoryEntriesTableTableManager get historyEntries =>
      $$HistoryEntriesTableTableManager(_db, _db.historyEntries);
}
