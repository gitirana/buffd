/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;

import 'package:buffd_server/src/generated/protocol.dart' as _i7o6t1ct;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;

import '../../../features/auth/models/legal_document.dart' as _iqq2ay22;

abstract class TermsAcceptance
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TermsAcceptance._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.document,
    required this.version,
    DateTime? acceptedAt,
  }) : acceptedAt = acceptedAt ?? DateTime.now();

  factory TermsAcceptance({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _iqq2ay22.LegalDocument document,
    required String version,
    DateTime? acceptedAt,
  }) = _TermsAcceptanceImpl;

  factory TermsAcceptance.fromJson(Map<String, dynamic> jsonSerialization) {
    return TermsAcceptance(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i7o6t1ct.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      document: _iqq2ay22.LegalDocument.fromJson(
        (jsonSerialization['document'] as String),
      ),
      version: jsonSerialization['version'] as String,
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['acceptedAt']),
    );
  }

  static final t = TermsAcceptanceTable();

  static const db = TermsAcceptanceRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  _iqq2ay22.LegalDocument document;

  String version;

  DateTime acceptedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TermsAcceptance]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TermsAcceptance copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedTermsAcceptance$authUser(),
    _iqq2ay22.LegalDocument? document,
    String? version,
    DateTime? acceptedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TermsAcceptance',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'document': document.toJson(),
      'version': version,
      'acceptedAt': acceptedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TermsAcceptance',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'document': document.toJson(),
      'version': version,
      'acceptedAt': acceptedAt.toJson(),
    };
  }

  static TermsAcceptanceInclude include({_iacs.AuthUserInclude? authUser}) {
    return TermsAcceptanceInclude._(authUser: authUser);
  }

  static TermsAcceptanceIncludeList includeList({
    _is.WhereExpressionBuilder<TermsAcceptanceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TermsAcceptanceTable>? orderBy,
    _is.OrderByListBuilder<TermsAcceptanceTable>? orderByList,
    TermsAcceptanceInclude? include,
  }) {
    return TermsAcceptanceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TermsAcceptance.t),
      orderByList: orderByList?.call(TermsAcceptance.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTermsAcceptance$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedTermsAcceptance$authUser();
}

class _TermsAcceptanceImpl extends TermsAcceptance {
  _TermsAcceptanceImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _iqq2ay22.LegalDocument document,
    required String version,
    DateTime? acceptedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         document: document,
         version: version,
         acceptedAt: acceptedAt,
       );

  /// Returns a shallow copy of this [TermsAcceptance]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TermsAcceptance copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedTermsAcceptance$authUser(),
    _iqq2ay22.LegalDocument? document,
    String? version,
    DateTime? acceptedAt,
  }) {
    return TermsAcceptance(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      document: document ?? this.document,
      version: version ?? this.version,
      acceptedAt: acceptedAt ?? this.acceptedAt,
    );
  }
}

class TermsAcceptanceUpdateTable extends _is.UpdateTable<TermsAcceptanceTable> {
  TermsAcceptanceUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<_iqq2ay22.LegalDocument, _iqq2ay22.LegalDocument> document(
    _iqq2ay22.LegalDocument value,
  ) => _is.ColumnValue(
    table.document,
    value,
  );

  _is.ColumnValue<String, String> version(String value) => _is.ColumnValue(
    table.version,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> acceptedAt(DateTime value) =>
      _is.ColumnValue(
        table.acceptedAt,
        value,
      );
}

class TermsAcceptanceTable extends _is.Table<int?> {
  TermsAcceptanceTable({super.tableRelation})
    : super(tableName: 'terms_acceptance') {
    updateTable = TermsAcceptanceUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    document = _is.ColumnEnum(
      'document',
      this,
      _is.EnumSerialization.byName,
    );
    version = _is.ColumnString(
      'version',
      this,
    );
    acceptedAt = _is.ColumnDateTime(
      'acceptedAt',
      this,
    );
  }

  late final TermsAcceptanceUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnEnum<_iqq2ay22.LegalDocument> document;

  late final _is.ColumnString version;

  late final _is.ColumnDateTime acceptedAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: TermsAcceptance.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    document,
    version,
    acceptedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class TermsAcceptanceInclude extends _is.IncludeObject {
  TermsAcceptanceInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => TermsAcceptance.t;
}

class TermsAcceptanceIncludeList extends _is.IncludeList {
  TermsAcceptanceIncludeList._({
    _is.WhereExpressionBuilder<TermsAcceptanceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TermsAcceptance.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TermsAcceptance.t;
}

class TermsAcceptanceRepository {
  const TermsAcceptanceRepository._();

  final attachRow = const TermsAcceptanceAttachRowRepository._();

  /// Returns a list of [TermsAcceptance]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<TermsAcceptance>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TermsAcceptanceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TermsAcceptanceTable>? orderBy,
    _is.OrderByListBuilder<TermsAcceptanceTable>? orderByList,
    _is.Transaction? transaction,
    TermsAcceptanceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TermsAcceptance>(
      where: where?.call(TermsAcceptance.t),
      orderBy: orderBy?.call(TermsAcceptance.t),
      orderByList: orderByList?.call(TermsAcceptance.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TermsAcceptance]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `TermsAcceptance.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<TermsAcceptance>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TermsAcceptanceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TermsAcceptanceTable>? orderBy,
    _is.OrderByListBuilder<TermsAcceptanceTable>? orderByList,
    TermsAcceptanceInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TermsAcceptance>(
      where: where?.call(TermsAcceptance.t),
      orderBy: orderBy?.call(TermsAcceptance.t),
      orderByList: orderByList?.call(TermsAcceptance.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TermsAcceptance] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<TermsAcceptance?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TermsAcceptanceTable>? where,
    int? offset,
    _is.OrderByBuilder<TermsAcceptanceTable>? orderBy,
    _is.OrderByListBuilder<TermsAcceptanceTable>? orderByList,
    _is.Transaction? transaction,
    TermsAcceptanceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TermsAcceptance>(
      where: where?.call(TermsAcceptance.t),
      orderBy: orderBy?.call(TermsAcceptance.t),
      orderByList: orderByList?.call(TermsAcceptance.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TermsAcceptance] by its [id] or null if no such row exists.
  Future<TermsAcceptance?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    TermsAcceptanceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TermsAcceptance>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TermsAcceptance]s in the list and returns the inserted rows.
  ///
  /// The returned [TermsAcceptance]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TermsAcceptance>> insert(
    _is.DatabaseSession session,
    List<TermsAcceptance> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TermsAcceptance>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TermsAcceptance] and returns the inserted row.
  ///
  /// The returned [TermsAcceptance] will have its `id` field set.
  Future<TermsAcceptance> insertRow(
    _is.DatabaseSession session,
    TermsAcceptance row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TermsAcceptance>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TermsAcceptance]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [TermsAcceptance]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TermsAcceptance>> upsert(
    _is.DatabaseSession session,
    List<TermsAcceptance> rows, {
    required _is.ColumnSelections<TermsAcceptanceTable> conflictColumns,
    _is.ColumnSelections<TermsAcceptanceTable>? updateColumns,
    _is.WhereExpressionBuilder<TermsAcceptanceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TermsAcceptance>(
      rows,
      conflictColumns: conflictColumns(TermsAcceptance.t),
      updateColumns: updateColumns?.call(TermsAcceptance.t),
      updateWhere: updateWhere?.call(TermsAcceptance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TermsAcceptance] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [TermsAcceptance] will have its `id` field set.
  Future<TermsAcceptance?> upsertRow(
    _is.DatabaseSession session,
    TermsAcceptance row, {
    required _is.ColumnSelections<TermsAcceptanceTable> conflictColumns,
    _is.ColumnSelections<TermsAcceptanceTable>? updateColumns,
    _is.WhereExpressionBuilder<TermsAcceptanceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TermsAcceptance>(
      row,
      conflictColumns: conflictColumns(TermsAcceptance.t),
      updateColumns: updateColumns?.call(TermsAcceptance.t),
      updateWhere: updateWhere?.call(TermsAcceptance.t),
      transaction: transaction,
    );
  }

  /// Updates all [TermsAcceptance]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TermsAcceptance>> update(
    _is.DatabaseSession session,
    List<TermsAcceptance> rows, {
    _is.ColumnSelections<TermsAcceptanceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TermsAcceptance>(
      rows,
      columns: columns?.call(TermsAcceptance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TermsAcceptance]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TermsAcceptance> updateRow(
    _is.DatabaseSession session,
    TermsAcceptance row, {
    _is.ColumnSelections<TermsAcceptanceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TermsAcceptance>(
      row,
      columns: columns?.call(TermsAcceptance.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TermsAcceptance] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TermsAcceptance?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TermsAcceptanceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TermsAcceptance>(
      id,
      columnValues: columnValues(TermsAcceptance.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TermsAcceptance]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TermsAcceptance>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TermsAcceptanceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TermsAcceptanceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TermsAcceptanceTable>? orderBy,
    _is.OrderByListBuilder<TermsAcceptanceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TermsAcceptance>(
      columnValues: columnValues(TermsAcceptance.t.updateTable),
      where: where(TermsAcceptance.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TermsAcceptance.t),
      orderByList: orderByList?.call(TermsAcceptance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TermsAcceptance]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TermsAcceptance>> delete(
    _is.DatabaseSession session,
    List<TermsAcceptance> rows, {
    _is.OrderByBuilder<TermsAcceptanceTable>? orderBy,
    _is.OrderByListBuilder<TermsAcceptanceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TermsAcceptance>(
      rows,
      orderBy: orderBy?.call(TermsAcceptance.t),
      orderByList: orderByList?.call(TermsAcceptance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TermsAcceptance].
  Future<TermsAcceptance> deleteRow(
    _is.DatabaseSession session,
    TermsAcceptance row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TermsAcceptance>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TermsAcceptance>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TermsAcceptanceTable> where,
    _is.OrderByBuilder<TermsAcceptanceTable>? orderBy,
    _is.OrderByListBuilder<TermsAcceptanceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TermsAcceptance>(
      where: where(TermsAcceptance.t),
      orderBy: orderBy?.call(TermsAcceptance.t),
      orderByList: orderByList?.call(TermsAcceptance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TermsAcceptanceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TermsAcceptance>(
      where: where?.call(TermsAcceptance.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TermsAcceptance] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TermsAcceptanceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TermsAcceptance>(
      where: where(TermsAcceptance.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class TermsAcceptanceAttachRowRepository {
  const TermsAcceptanceAttachRowRepository._();

  /// Creates a relation between the given [TermsAcceptance] and [AuthUser]
  /// by setting the [TermsAcceptance]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    TermsAcceptance termsAcceptance,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (termsAcceptance.id == null) {
      throw ArgumentError.notNull('termsAcceptance.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $termsAcceptance = termsAcceptance.copyWith(authUserId: authUser.id);
    await session.db.updateRow<TermsAcceptance>(
      $termsAcceptance,
      columns: [TermsAcceptance.t.authUserId],
      transaction: transaction,
    );
  }
}
