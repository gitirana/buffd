/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import '../../../features/health/models/health_state.dart' as _iqsgkfy6;

abstract class HealthCheckResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HealthCheckResult._({
    required this.status,
    required this.serverVersion,
    required this.apiVersion,
    required this.checkedAt,
  });

  factory HealthCheckResult({
    required _iqsgkfy6.HealthState status,
    required String serverVersion,
    required int apiVersion,
    required DateTime checkedAt,
  }) = _HealthCheckResultImpl;

  factory HealthCheckResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return HealthCheckResult(
      status: _iqsgkfy6.HealthState.fromJson(
        (jsonSerialization['status'] as String),
      ),
      serverVersion: jsonSerialization['serverVersion'] as String,
      apiVersion: jsonSerialization['apiVersion'] as int,
      checkedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['checkedAt'],
      ),
    );
  }

  _iqsgkfy6.HealthState status;

  String serverVersion;

  int apiVersion;

  DateTime checkedAt;

  /// Returns a shallow copy of this [HealthCheckResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HealthCheckResult copyWith({
    _iqsgkfy6.HealthState? status,
    String? serverVersion,
    int? apiVersion,
    DateTime? checkedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HealthCheckResult',
      'status': status.toJson(),
      'serverVersion': serverVersion,
      'apiVersion': apiVersion,
      'checkedAt': checkedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HealthCheckResult',
      'status': status.toJson(),
      'serverVersion': serverVersion,
      'apiVersion': apiVersion,
      'checkedAt': checkedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HealthCheckResultImpl extends HealthCheckResult {
  _HealthCheckResultImpl({
    required _iqsgkfy6.HealthState status,
    required String serverVersion,
    required int apiVersion,
    required DateTime checkedAt,
  }) : super._(
         status: status,
         serverVersion: serverVersion,
         apiVersion: apiVersion,
         checkedAt: checkedAt,
       );

  /// Returns a shallow copy of this [HealthCheckResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HealthCheckResult copyWith({
    _iqsgkfy6.HealthState? status,
    String? serverVersion,
    int? apiVersion,
    DateTime? checkedAt,
  }) {
    return HealthCheckResult(
      status: status ?? this.status,
      serverVersion: serverVersion ?? this.serverVersion,
      apiVersion: apiVersion ?? this.apiVersion,
      checkedAt: checkedAt ?? this.checkedAt,
    );
  }
}
