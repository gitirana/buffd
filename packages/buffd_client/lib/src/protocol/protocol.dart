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
import 'package:buffd_client/src/protocol/features/auth/models/login_method.dart'
    as _im62resq;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ig4twvct.Account>,
          _isc.getType<_ireoi2sn.LegalDocument>,
          _isc.getType<_i7mccmwg.LoginMethod>,
          _isc.getType<_ih3vz85u.TermsAcceptance>,
          _isc.getType<_im07xg1i.HealthCheckResult>,
          _isc.getType<_i7era96d.HealthState>,
          _isc.getType<_ihfle6wn.Platform>,
          _isc.getType<_i9d3wh11.ProfileVisibility>,
          _isc.getType<_ipkczb64.ReportReason>,
          _isc.getType<_ikkfng4h.ReportStatus>,
          _isc.getType<_ig4twvct.Account?>,
          _isc.getType<_ireoi2sn.LegalDocument?>,
          _isc.getType<_i7mccmwg.LoginMethod?>,
          _isc.getType<_ih3vz85u.TermsAcceptance?>,
          _isc.getType<_im07xg1i.HealthCheckResult?>,
          _isc.getType<_i7era96d.HealthState?>,
          _isc.getType<_ihfle6wn.Platform?>,
          _isc.getType<_i9d3wh11.ProfileVisibility?>,
          _isc.getType<_ipkczb64.ReportReason?>,
          _isc.getType<_ikkfng4h.ReportStatus?>,
          _isc.getType<List<_im62resq.LoginMethod>>,
        ],
        modules: const [
          _iacc.Protocol.new,
          _iaic.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_ig4twvct.Account?>()) {
      return (data != null ? _ig4twvct.Account.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ireoi2sn.LegalDocument?>()) {
      return (data != null ? _ireoi2sn.LegalDocument.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7mccmwg.LoginMethod?>()) {
      return (data != null ? _i7mccmwg.LoginMethod.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih3vz85u.TermsAcceptance?>()) {
      return (data != null ? _ih3vz85u.TermsAcceptance.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_im07xg1i.HealthCheckResult?>()) {
      return (data != null ? _im07xg1i.HealthCheckResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7era96d.HealthState?>()) {
      return (data != null ? _i7era96d.HealthState.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihfle6wn.Platform?>()) {
      return (data != null ? _ihfle6wn.Platform.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9d3wh11.ProfileVisibility?>()) {
      return (data != null ? _i9d3wh11.ProfileVisibility.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipkczb64.ReportReason?>()) {
      return (data != null ? _ipkczb64.ReportReason.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikkfng4h.ReportStatus?>()) {
      return (data != null ? _ikkfng4h.ReportStatus.fromJson(data) : null) as T;
    }
    if (t == List<_im62resq.LoginMethod>) {
      return (data as List)
              .map((e) => deserialize<_im62resq.LoginMethod>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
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
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iacc.Protocol().registerHostProtocol('buffd', this);
    _iaic.Protocol().registerHostProtocol('buffd', this);
  }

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
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
