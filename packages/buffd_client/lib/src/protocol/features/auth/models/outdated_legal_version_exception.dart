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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import '../../../features/auth/models/legal_document.dart' as _iqq2ay22;

abstract class OutdatedLegalVersionException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  OutdatedLegalVersionException._({required this.pending});

  factory OutdatedLegalVersionException({
    required List<_iqq2ay22.LegalDocument> pending,
  }) = _OutdatedLegalVersionExceptionImpl;

  factory OutdatedLegalVersionException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OutdatedLegalVersionException(
      pending: _ik58q31v.Protocol().deserialize<List<_iqq2ay22.LegalDocument>>(
        jsonSerialization['pending'],
      ),
    );
  }

  List<_iqq2ay22.LegalDocument> pending;

  /// Returns a shallow copy of this [OutdatedLegalVersionException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OutdatedLegalVersionException copyWith({
    List<_iqq2ay22.LegalDocument>? pending,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OutdatedLegalVersionException',
      'pending': pending.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OutdatedLegalVersionException',
      'pending': pending.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  String toString() {
    return 'OutdatedLegalVersionException(pending: $pending)';
  }
}

class _OutdatedLegalVersionExceptionImpl extends OutdatedLegalVersionException {
  _OutdatedLegalVersionExceptionImpl({
    required List<_iqq2ay22.LegalDocument> pending,
  }) : super._(pending: pending);

  /// Returns a shallow copy of this [OutdatedLegalVersionException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OutdatedLegalVersionException copyWith({
    List<_iqq2ay22.LegalDocument>? pending,
  }) {
    return OutdatedLegalVersionException(
      pending: pending ?? this.pending.map((e0) => e0).toList(),
    );
  }
}
