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

import '../../../features/profile/models/platform.dart' as _i2jaeagd;
import '../../../features/profile/models/profile.dart' as _iake1n7d;

abstract class ProfilePlatform
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProfilePlatform._({
    this.id,
    required this.profileId,
    this.profile,
    required this.platform,
  });

  factory ProfilePlatform({
    int? id,
    required int profileId,
    _iake1n7d.Profile? profile,
    required _i2jaeagd.Platform platform,
  }) = _ProfilePlatformImpl;

  factory ProfilePlatform.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfilePlatform(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int,
      profile: jsonSerialization['profile'] == null
          ? null
          : _i7o6t1ct.Protocol().deserialize<_iake1n7d.Profile>(
              jsonSerialization['profile'],
            ),
      platform: _i2jaeagd.Platform.fromJson(
        (jsonSerialization['platform'] as String),
      ),
    );
  }

  static final t = ProfilePlatformTable();

  static const db = ProfilePlatformRepository._();

  @override
  int? id;

  int profileId;

  _iake1n7d.Profile? profile;

  _i2jaeagd.Platform platform;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProfilePlatform]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProfilePlatform copyWith({
    int? id,
    int? profileId,
    _iake1n7d.Profile? profile = const _UndefinedProfilePlatform$profile(),
    _i2jaeagd.Platform? platform,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfilePlatform',
      if (id != null) 'id': id,
      'profileId': profileId,
      if (profile != null) 'profile': profile?.toJson(),
      'platform': platform.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfilePlatform',
      if (id != null) 'id': id,
      'profileId': profileId,
      if (profile != null) 'profile': profile?.toJsonForProtocol(),
      'platform': platform.toJson(),
    };
  }

  static ProfilePlatformInclude include({_iake1n7d.ProfileInclude? profile}) {
    return ProfilePlatformInclude._(profile: profile);
  }

  static ProfilePlatformIncludeList includeList({
    _is.WhereExpressionBuilder<ProfilePlatformTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProfilePlatformTable>? orderBy,
    _is.OrderByListBuilder<ProfilePlatformTable>? orderByList,
    ProfilePlatformInclude? include,
  }) {
    return ProfilePlatformIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProfilePlatform.t),
      orderByList: orderByList?.call(ProfilePlatform.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedProfilePlatform$profile extends _is.UndefinedSentinel
    implements _iake1n7d.Profile {
  const _UndefinedProfilePlatform$profile();
}

class _ProfilePlatformImpl extends ProfilePlatform {
  _ProfilePlatformImpl({
    int? id,
    required int profileId,
    _iake1n7d.Profile? profile,
    required _i2jaeagd.Platform platform,
  }) : super._(
         id: id,
         profileId: profileId,
         profile: profile,
         platform: platform,
       );

  /// Returns a shallow copy of this [ProfilePlatform]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProfilePlatform copyWith({
    Object? id = _Undefined,
    int? profileId,
    _iake1n7d.Profile? profile = const _UndefinedProfilePlatform$profile(),
    _i2jaeagd.Platform? platform,
  }) {
    return ProfilePlatform(
      id: id is int? ? id : this.id,
      profileId: profileId ?? this.profileId,
      profile: profile is _is.UndefinedSentinel
          ? this.profile?.copyWith()
          : profile,
      platform: platform ?? this.platform,
    );
  }
}

class ProfilePlatformUpdateTable extends _is.UpdateTable<ProfilePlatformTable> {
  ProfilePlatformUpdateTable(super.table);

  _is.ColumnValue<int, int> profileId(int value) => _is.ColumnValue(
    table.profileId,
    value,
  );

  _is.ColumnValue<_i2jaeagd.Platform, _i2jaeagd.Platform> platform(
    _i2jaeagd.Platform value,
  ) => _is.ColumnValue(
    table.platform,
    value,
  );
}

class ProfilePlatformTable extends _is.Table<int?> {
  ProfilePlatformTable({super.tableRelation})
    : super(tableName: 'profile_platform') {
    updateTable = ProfilePlatformUpdateTable(this);
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
    platform = _is.ColumnEnum(
      'platform',
      this,
      _is.EnumSerialization.byName,
    );
  }

  late final ProfilePlatformUpdateTable updateTable;

  late final _is.ColumnInt profileId;

  _iake1n7d.ProfileTable? _profile;

  late final _is.ColumnEnum<_i2jaeagd.Platform> platform;

  _iake1n7d.ProfileTable get profile {
    if (_profile != null) return _profile!;
    _profile = _is.createRelationTable(
      relationFieldName: 'profile',
      field: ProfilePlatform.t.profileId,
      foreignField: _iake1n7d.Profile.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iake1n7d.ProfileTable(tableRelation: foreignTableRelation),
    );
    return _profile!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    profileId,
    platform,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'profile') {
      return profile;
    }
    return null;
  }
}

class ProfilePlatformInclude extends _is.IncludeObject {
  ProfilePlatformInclude._({_iake1n7d.ProfileInclude? profile}) {
    _profile = profile;
  }

  _iake1n7d.ProfileInclude? _profile;

  @override
  Map<String, _is.Include?> get includes => {'profile': _profile};

  @override
  _is.Table<int?> get table => ProfilePlatform.t;
}

class ProfilePlatformIncludeList extends _is.IncludeList {
  ProfilePlatformIncludeList._({
    _is.WhereExpressionBuilder<ProfilePlatformTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProfilePlatform.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProfilePlatform.t;
}

class ProfilePlatformRepository {
  const ProfilePlatformRepository._();

  final attachRow = const ProfilePlatformAttachRowRepository._();

  /// Returns a list of [ProfilePlatform]s matching the given query parameters.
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
  Future<List<ProfilePlatform>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProfilePlatformTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProfilePlatformTable>? orderBy,
    _is.OrderByListBuilder<ProfilePlatformTable>? orderByList,
    _is.Transaction? transaction,
    ProfilePlatformInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProfilePlatform>(
      where: where?.call(ProfilePlatform.t),
      orderBy: orderBy?.call(ProfilePlatform.t),
      orderByList: orderByList?.call(ProfilePlatform.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProfilePlatform]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProfilePlatform.t`.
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
  _ida.Stream<List<ProfilePlatform>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProfilePlatformTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProfilePlatformTable>? orderBy,
    _is.OrderByListBuilder<ProfilePlatformTable>? orderByList,
    ProfilePlatformInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProfilePlatform>(
      where: where?.call(ProfilePlatform.t),
      orderBy: orderBy?.call(ProfilePlatform.t),
      orderByList: orderByList?.call(ProfilePlatform.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProfilePlatform] matching the given query parameters.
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
  Future<ProfilePlatform?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProfilePlatformTable>? where,
    int? offset,
    _is.OrderByBuilder<ProfilePlatformTable>? orderBy,
    _is.OrderByListBuilder<ProfilePlatformTable>? orderByList,
    _is.Transaction? transaction,
    ProfilePlatformInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProfilePlatform>(
      where: where?.call(ProfilePlatform.t),
      orderBy: orderBy?.call(ProfilePlatform.t),
      orderByList: orderByList?.call(ProfilePlatform.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProfilePlatform] by its [id] or null if no such row exists.
  Future<ProfilePlatform?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ProfilePlatformInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProfilePlatform>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProfilePlatform]s in the list and returns the inserted rows.
  ///
  /// The returned [ProfilePlatform]s will have their `id` fields set.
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
  Future<List<ProfilePlatform>> insert(
    _is.DatabaseSession session,
    List<ProfilePlatform> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProfilePlatform>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProfilePlatform] and returns the inserted row.
  ///
  /// The returned [ProfilePlatform] will have its `id` field set.
  Future<ProfilePlatform> insertRow(
    _is.DatabaseSession session,
    ProfilePlatform row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProfilePlatform>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProfilePlatform]s in the list and returns the resulting rows.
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
  /// The returned [ProfilePlatform]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProfilePlatform>> upsert(
    _is.DatabaseSession session,
    List<ProfilePlatform> rows, {
    required _is.ColumnSelections<ProfilePlatformTable> conflictColumns,
    _is.ColumnSelections<ProfilePlatformTable>? updateColumns,
    _is.WhereExpressionBuilder<ProfilePlatformTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProfilePlatform>(
      rows,
      conflictColumns: conflictColumns(ProfilePlatform.t),
      updateColumns: updateColumns?.call(ProfilePlatform.t),
      updateWhere: updateWhere?.call(ProfilePlatform.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProfilePlatform] and returns the resulting row.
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
  /// The returned [ProfilePlatform] will have its `id` field set.
  Future<ProfilePlatform?> upsertRow(
    _is.DatabaseSession session,
    ProfilePlatform row, {
    required _is.ColumnSelections<ProfilePlatformTable> conflictColumns,
    _is.ColumnSelections<ProfilePlatformTable>? updateColumns,
    _is.WhereExpressionBuilder<ProfilePlatformTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProfilePlatform>(
      row,
      conflictColumns: conflictColumns(ProfilePlatform.t),
      updateColumns: updateColumns?.call(ProfilePlatform.t),
      updateWhere: updateWhere?.call(ProfilePlatform.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProfilePlatform]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProfilePlatform>> update(
    _is.DatabaseSession session,
    List<ProfilePlatform> rows, {
    _is.ColumnSelections<ProfilePlatformTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProfilePlatform>(
      rows,
      columns: columns?.call(ProfilePlatform.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProfilePlatform]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProfilePlatform> updateRow(
    _is.DatabaseSession session,
    ProfilePlatform row, {
    _is.ColumnSelections<ProfilePlatformTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProfilePlatform>(
      row,
      columns: columns?.call(ProfilePlatform.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProfilePlatform] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProfilePlatform?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProfilePlatformUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProfilePlatform>(
      id,
      columnValues: columnValues(ProfilePlatform.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProfilePlatform]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProfilePlatform>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProfilePlatformUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ProfilePlatformTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProfilePlatformTable>? orderBy,
    _is.OrderByListBuilder<ProfilePlatformTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProfilePlatform>(
      columnValues: columnValues(ProfilePlatform.t.updateTable),
      where: where(ProfilePlatform.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProfilePlatform.t),
      orderByList: orderByList?.call(ProfilePlatform.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProfilePlatform]s in the list and returns the deleted rows.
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
  Future<List<ProfilePlatform>> delete(
    _is.DatabaseSession session,
    List<ProfilePlatform> rows, {
    _is.OrderByBuilder<ProfilePlatformTable>? orderBy,
    _is.OrderByListBuilder<ProfilePlatformTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProfilePlatform>(
      rows,
      orderBy: orderBy?.call(ProfilePlatform.t),
      orderByList: orderByList?.call(ProfilePlatform.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProfilePlatform].
  Future<ProfilePlatform> deleteRow(
    _is.DatabaseSession session,
    ProfilePlatform row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProfilePlatform>(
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
  Future<List<ProfilePlatform>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProfilePlatformTable> where,
    _is.OrderByBuilder<ProfilePlatformTable>? orderBy,
    _is.OrderByListBuilder<ProfilePlatformTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProfilePlatform>(
      where: where(ProfilePlatform.t),
      orderBy: orderBy?.call(ProfilePlatform.t),
      orderByList: orderByList?.call(ProfilePlatform.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProfilePlatformTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProfilePlatform>(
      where: where?.call(ProfilePlatform.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProfilePlatform] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProfilePlatformTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProfilePlatform>(
      where: where(ProfilePlatform.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ProfilePlatformAttachRowRepository {
  const ProfilePlatformAttachRowRepository._();

  /// Creates a relation between the given [ProfilePlatform] and [Profile]
  /// by setting the [ProfilePlatform]'s foreign key `profileId` to refer to the [Profile].
  Future<void> profile(
    _is.DatabaseSession session,
    ProfilePlatform profilePlatform,
    _iake1n7d.Profile profile, {
    _is.Transaction? transaction,
  }) async {
    if (profilePlatform.id == null) {
      throw ArgumentError.notNull('profilePlatform.id');
    }
    if (profile.id == null) {
      throw ArgumentError.notNull('profile.id');
    }

    var $profilePlatform = profilePlatform.copyWith(profileId: profile.id);
    await session.db.updateRow<ProfilePlatform>(
      $profilePlatform,
      columns: [ProfilePlatform.t.profileId],
      transaction: transaction,
    );
  }
}
