// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CachedPlanningsTable extends CachedPlannings
    with TableInfo<$CachedPlanningsTable, CachedPlanning> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPlanningsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonPayloadMeta = const VerificationMeta(
    'jsonPayload',
  );
  @override
  late final GeneratedColumn<String> jsonPayload = GeneratedColumn<String>(
    'json_payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, jsonPayload, savedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_plannings';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedPlanning> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('json_payload')) {
      context.handle(
        _jsonPayloadMeta,
        jsonPayload.isAcceptableOrUnknown(
          data['json_payload']!,
          _jsonPayloadMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_jsonPayloadMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedPlanning map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPlanning(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      jsonPayload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json_payload'],
      )!,
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
    );
  }

  @override
  $CachedPlanningsTable createAlias(String alias) {
    return $CachedPlanningsTable(attachedDatabase, alias);
  }
}

class CachedPlanning extends DataClass implements Insertable<CachedPlanning> {
  final String id;
  final String jsonPayload;
  final DateTime savedAt;
  const CachedPlanning({
    required this.id,
    required this.jsonPayload,
    required this.savedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['json_payload'] = Variable<String>(jsonPayload);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  CachedPlanningsCompanion toCompanion(bool nullToAbsent) {
    return CachedPlanningsCompanion(
      id: Value(id),
      jsonPayload: Value(jsonPayload),
      savedAt: Value(savedAt),
    );
  }

  factory CachedPlanning.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPlanning(
      id: serializer.fromJson<String>(json['id']),
      jsonPayload: serializer.fromJson<String>(json['jsonPayload']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'jsonPayload': serializer.toJson<String>(jsonPayload),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  CachedPlanning copyWith({
    String? id,
    String? jsonPayload,
    DateTime? savedAt,
  }) => CachedPlanning(
    id: id ?? this.id,
    jsonPayload: jsonPayload ?? this.jsonPayload,
    savedAt: savedAt ?? this.savedAt,
  );
  CachedPlanning copyWithCompanion(CachedPlanningsCompanion data) {
    return CachedPlanning(
      id: data.id.present ? data.id.value : this.id,
      jsonPayload: data.jsonPayload.present
          ? data.jsonPayload.value
          : this.jsonPayload,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPlanning(')
          ..write('id: $id, ')
          ..write('jsonPayload: $jsonPayload, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, jsonPayload, savedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPlanning &&
          other.id == this.id &&
          other.jsonPayload == this.jsonPayload &&
          other.savedAt == this.savedAt);
}

class CachedPlanningsCompanion extends UpdateCompanion<CachedPlanning> {
  final Value<String> id;
  final Value<String> jsonPayload;
  final Value<DateTime> savedAt;
  final Value<int> rowid;
  const CachedPlanningsCompanion({
    this.id = const Value.absent(),
    this.jsonPayload = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedPlanningsCompanion.insert({
    required String id,
    required String jsonPayload,
    required DateTime savedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       jsonPayload = Value(jsonPayload),
       savedAt = Value(savedAt);
  static Insertable<CachedPlanning> custom({
    Expression<String>? id,
    Expression<String>? jsonPayload,
    Expression<DateTime>? savedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (jsonPayload != null) 'json_payload': jsonPayload,
      if (savedAt != null) 'saved_at': savedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedPlanningsCompanion copyWith({
    Value<String>? id,
    Value<String>? jsonPayload,
    Value<DateTime>? savedAt,
    Value<int>? rowid,
  }) {
    return CachedPlanningsCompanion(
      id: id ?? this.id,
      jsonPayload: jsonPayload ?? this.jsonPayload,
      savedAt: savedAt ?? this.savedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (jsonPayload.present) {
      map['json_payload'] = Variable<String>(jsonPayload.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedPlanningsCompanion(')
          ..write('id: $id, ')
          ..write('jsonPayload: $jsonPayload, ')
          ..write('savedAt: $savedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CachedPlanningsTable cachedPlannings = $CachedPlanningsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cachedPlannings];
}

typedef $$CachedPlanningsTableCreateCompanionBuilder =
    CachedPlanningsCompanion Function({
      required String id,
      required String jsonPayload,
      required DateTime savedAt,
      Value<int> rowid,
    });
typedef $$CachedPlanningsTableUpdateCompanionBuilder =
    CachedPlanningsCompanion Function({
      Value<String> id,
      Value<String> jsonPayload,
      Value<DateTime> savedAt,
      Value<int> rowid,
    });

class $$CachedPlanningsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedPlanningsTable> {
  $$CachedPlanningsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jsonPayload => $composableBuilder(
    column: $table.jsonPayload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedPlanningsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedPlanningsTable> {
  $$CachedPlanningsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jsonPayload => $composableBuilder(
    column: $table.jsonPayload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedPlanningsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedPlanningsTable> {
  $$CachedPlanningsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get jsonPayload => $composableBuilder(
    column: $table.jsonPayload,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$CachedPlanningsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedPlanningsTable,
          CachedPlanning,
          $$CachedPlanningsTableFilterComposer,
          $$CachedPlanningsTableOrderingComposer,
          $$CachedPlanningsTableAnnotationComposer,
          $$CachedPlanningsTableCreateCompanionBuilder,
          $$CachedPlanningsTableUpdateCompanionBuilder,
          (
            CachedPlanning,
            BaseReferences<
              _$AppDatabase,
              $CachedPlanningsTable,
              CachedPlanning
            >,
          ),
          CachedPlanning,
          PrefetchHooks Function()
        > {
  $$CachedPlanningsTableTableManager(
    _$AppDatabase db,
    $CachedPlanningsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedPlanningsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedPlanningsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedPlanningsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> jsonPayload = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedPlanningsCompanion(
                id: id,
                jsonPayload: jsonPayload,
                savedAt: savedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String jsonPayload,
                required DateTime savedAt,
                Value<int> rowid = const Value.absent(),
              }) => CachedPlanningsCompanion.insert(
                id: id,
                jsonPayload: jsonPayload,
                savedAt: savedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedPlanningsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedPlanningsTable,
      CachedPlanning,
      $$CachedPlanningsTableFilterComposer,
      $$CachedPlanningsTableOrderingComposer,
      $$CachedPlanningsTableAnnotationComposer,
      $$CachedPlanningsTableCreateCompanionBuilder,
      $$CachedPlanningsTableUpdateCompanionBuilder,
      (
        CachedPlanning,
        BaseReferences<_$AppDatabase, $CachedPlanningsTable, CachedPlanning>,
      ),
      CachedPlanning,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CachedPlanningsTableTableManager get cachedPlannings =>
      $$CachedPlanningsTableTableManager(_db, _db.cachedPlannings);
}
