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
import 'package:buffd_client/src/protocol/protocol.dart' as _ik58q31v;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import '../../../features/auth/models/legal_document.dart' as _iqq2ay22;

abstract class TermsAcceptance
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required _iqq2ay22.LegalDocument document,
    required String version,
    DateTime? acceptedAt,
  }) = _TermsAcceptanceImpl;

  factory TermsAcceptance.fromJson(Map<String, dynamic> jsonSerialization) {
    return TermsAcceptance(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _ik58q31v.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      document: _iqq2ay22.LegalDocument.fromJson(
        (jsonSerialization['document'] as String),
      ),
      version: jsonSerialization['version'] as String,
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['acceptedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  _iqq2ay22.LegalDocument document;

  String version;

  DateTime acceptedAt;

  /// Returns a shallow copy of this [TermsAcceptance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TermsAcceptance copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedTermsAcceptance$authUser(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTermsAcceptance$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedTermsAcceptance$authUser();
}

class _TermsAcceptanceImpl extends TermsAcceptance {
  _TermsAcceptanceImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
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
  @_isc.useResult
  @override
  TermsAcceptance copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedTermsAcceptance$authUser(),
    _iqq2ay22.LegalDocument? document,
    String? version,
    DateTime? acceptedAt,
  }) {
    return TermsAcceptance(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      document: document ?? this.document,
      version: version ?? this.version,
      acceptedAt: acceptedAt ?? this.acceptedAt,
    );
  }
}
