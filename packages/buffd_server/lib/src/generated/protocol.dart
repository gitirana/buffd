/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:buffd_server/src/generated/features/auth/models/login_method.dart'
    as _iicirbvk;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;

import 'features/auth/models/account.dart' as _ig4twvct;
import 'features/auth/models/legal_document.dart' as _ireoi2sn;
import 'features/auth/models/login_method.dart' as _i7mccmwg;
import 'features/auth/models/terms_acceptance.dart' as _ih3vz85u;
import 'features/health/models/health_check_result.dart' as _im07xg1i;
import 'features/health/models/health_state.dart' as _i7era96d;
import 'features/profile/models/platform.dart' as _ihfle6wn;
import 'features/profile/models/profile_visibility.dart' as _i9d3wh11;
import 'features/safety/models/report_reason.dart' as _ipkczb64;
import 'features/safety/models/report_status.dart' as _ikkfng4h;
export 'features/auth/models/account.dart';
export 'features/auth/models/legal_document.dart';
export 'features/auth/models/login_method.dart';
export 'features/auth/models/terms_acceptance.dart';
export 'features/health/models/health_check_result.dart';
export 'features/health/models/health_state.dart';
export 'features/profile/models/platform.dart';
export 'features/profile/models/profile_visibility.dart';
export 'features/safety/models/report_reason.dart';
export 'features/safety/models/report_status.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ig4twvct.Account>,
          _is.getType<_ireoi2sn.LegalDocument>,
          _is.getType<_i7mccmwg.LoginMethod>,
          _is.getType<_ih3vz85u.TermsAcceptance>,
          _is.getType<_im07xg1i.HealthCheckResult>,
          _is.getType<_i7era96d.HealthState>,
          _is.getType<_ihfle6wn.Platform>,
          _is.getType<_i9d3wh11.ProfileVisibility>,
          _is.getType<_ipkczb64.ReportReason>,
          _is.getType<_ikkfng4h.ReportStatus>,
          _is.getType<_ig4twvct.Account?>,
          _is.getType<_ireoi2sn.LegalDocument?>,
          _is.getType<_i7mccmwg.LoginMethod?>,
          _is.getType<_ih3vz85u.TermsAcceptance?>,
          _is.getType<_im07xg1i.HealthCheckResult?>,
          _is.getType<_i7era96d.HealthState?>,
          _is.getType<_ihfle6wn.Platform?>,
          _is.getType<_i9d3wh11.ProfileVisibility?>,
          _is.getType<_ipkczb64.ReportReason?>,
          _is.getType<_ikkfng4h.ReportStatus?>,
          _is.getType<List<_iicirbvk.LoginMethod>>,
        ],
        modules: const [
          _iacs.Protocol.new,
          _iais.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Account',
          'LegalDocument',
          'LoginMethod',
          'TermsAcceptance',
          'HealthCheckResult',
          'HealthState',
          'Platform',
          'ProfileVisibility',
          'ReportReason',
          'ReportStatus',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'account',
      dartName: 'Account',
      schema: 'public',
      module: 'buffd',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'birthDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'account_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'account_auth_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'terms_acceptance',
      dartName: 'TermsAcceptance',
      schema: 'public',
      module: 'buffd',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'document',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LegalDocument',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'terms_acceptance_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'terms_acceptance_user_document_version_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'document',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'version',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ig4twvct.Account) {
      return _ig4twvct.Account.fromJson(data) as T;
    }
    if (t == _ireoi2sn.LegalDocument) {
      return _ireoi2sn.LegalDocument.fromJson(data) as T;
    }
    if (t == _i7mccmwg.LoginMethod) {
      return _i7mccmwg.LoginMethod.fromJson(data) as T;
    }
    if (t == _ih3vz85u.TermsAcceptance) {
      return _ih3vz85u.TermsAcceptance.fromJson(data) as T;
    }
    if (t == _im07xg1i.HealthCheckResult) {
      return _im07xg1i.HealthCheckResult.fromJson(data) as T;
    }
    if (t == _i7era96d.HealthState) {
      return _i7era96d.HealthState.fromJson(data) as T;
    }
    if (t == _ihfle6wn.Platform) {
      return _ihfle6wn.Platform.fromJson(data) as T;
    }
    if (t == _i9d3wh11.ProfileVisibility) {
      return _i9d3wh11.ProfileVisibility.fromJson(data) as T;
    }
    if (t == _ipkczb64.ReportReason) {
      return _ipkczb64.ReportReason.fromJson(data) as T;
    }
    if (t == _ikkfng4h.ReportStatus) {
      return _ikkfng4h.ReportStatus.fromJson(data) as T;
    }
    if (t == _is.getType<_ig4twvct.Account?>()) {
      return (data != null ? _ig4twvct.Account.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ireoi2sn.LegalDocument?>()) {
      return (data != null ? _ireoi2sn.LegalDocument.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7mccmwg.LoginMethod?>()) {
      return (data != null ? _i7mccmwg.LoginMethod.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ih3vz85u.TermsAcceptance?>()) {
      return (data != null ? _ih3vz85u.TermsAcceptance.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_im07xg1i.HealthCheckResult?>()) {
      return (data != null ? _im07xg1i.HealthCheckResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7era96d.HealthState?>()) {
      return (data != null ? _i7era96d.HealthState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihfle6wn.Platform?>()) {
      return (data != null ? _ihfle6wn.Platform.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9d3wh11.ProfileVisibility?>()) {
      return (data != null ? _i9d3wh11.ProfileVisibility.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ipkczb64.ReportReason?>()) {
      return (data != null ? _ipkczb64.ReportReason.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikkfng4h.ReportStatus?>()) {
      return (data != null ? _ikkfng4h.ReportStatus.fromJson(data) : null) as T;
    }
    if (t == List<_iicirbvk.LoginMethod>) {
      return (data as List)
              .map((e) => deserialize<_iicirbvk.LoginMethod>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ig4twvct.Account => 'Account',
      _ireoi2sn.LegalDocument => 'LegalDocument',
      _i7mccmwg.LoginMethod => 'LoginMethod',
      _ih3vz85u.TermsAcceptance => 'TermsAcceptance',
      _im07xg1i.HealthCheckResult => 'HealthCheckResult',
      _i7era96d.HealthState => 'HealthState',
      _ihfle6wn.Platform => 'Platform',
      _i9d3wh11.ProfileVisibility => 'ProfileVisibility',
      _ipkczb64.ReportReason => 'ReportReason',
      _ikkfng4h.ReportStatus => 'ReportStatus',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('buffd.', '');
    }

    switch (data) {
      case _ig4twvct.Account():
        return 'Account';
      case _ireoi2sn.LegalDocument():
        return 'LegalDocument';
      case _i7mccmwg.LoginMethod():
        return 'LoginMethod';
      case _ih3vz85u.TermsAcceptance():
        return 'TermsAcceptance';
      case _im07xg1i.HealthCheckResult():
        return 'HealthCheckResult';
      case _i7era96d.HealthState():
        return 'HealthState';
      case _ihfle6wn.Platform():
        return 'Platform';
      case _i9d3wh11.ProfileVisibility():
        return 'ProfileVisibility';
      case _ipkczb64.ReportReason():
        return 'ReportReason';
      case _ikkfng4h.ReportStatus():
        return 'ReportStatus';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Account') {
      return deserialize<_ig4twvct.Account>(data['data']);
    }
    if (dataClassName == 'LegalDocument') {
      return deserialize<_ireoi2sn.LegalDocument>(data['data']);
    }
    if (dataClassName == 'LoginMethod') {
      return deserialize<_i7mccmwg.LoginMethod>(data['data']);
    }
    if (dataClassName == 'TermsAcceptance') {
      return deserialize<_ih3vz85u.TermsAcceptance>(data['data']);
    }
    if (dataClassName == 'HealthCheckResult') {
      return deserialize<_im07xg1i.HealthCheckResult>(data['data']);
    }
    if (dataClassName == 'HealthState') {
      return deserialize<_i7era96d.HealthState>(data['data']);
    }
    if (dataClassName == 'Platform') {
      return deserialize<_ihfle6wn.Platform>(data['data']);
    }
    if (dataClassName == 'ProfileVisibility') {
      return deserialize<_i9d3wh11.ProfileVisibility>(data['data']);
    }
    if (dataClassName == 'ReportReason') {
      return deserialize<_ipkczb64.ReportReason>(data['data']);
    }
    if (dataClassName == 'ReportStatus') {
      return deserialize<_ikkfng4h.ReportStatus>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iacs.Protocol().registerHostProtocol('buffd', this);
    _iais.Protocol().registerHostProtocol('buffd', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ig4twvct.Account:
        return _ig4twvct.Account.t;
      case _ih3vz85u.TermsAcceptance:
        return _ih3vz85u.TermsAcceptance.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'buffd';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
