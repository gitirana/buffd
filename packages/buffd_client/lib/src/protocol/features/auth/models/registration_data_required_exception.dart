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

abstract class RegistrationDataRequiredException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  RegistrationDataRequiredException._({required this.missing});

  factory RegistrationDataRequiredException({required List<String> missing}) =
      _RegistrationDataRequiredExceptionImpl;

  factory RegistrationDataRequiredException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RegistrationDataRequiredException(
      missing: _ik58q31v.Protocol().deserialize<List<String>>(
        jsonSerialization['missing'],
      ),
    );
  }

  List<String> missing;

  /// Returns a shallow copy of this [RegistrationDataRequiredException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RegistrationDataRequiredException copyWith({List<String>? missing});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RegistrationDataRequiredException',
      'missing': missing.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RegistrationDataRequiredException',
      'missing': missing.toJson(),
    };
  }

  @override
  String toString() {
    return 'RegistrationDataRequiredException(missing: $missing)';
  }
}

class _RegistrationDataRequiredExceptionImpl
    extends RegistrationDataRequiredException {
  _RegistrationDataRequiredExceptionImpl({required List<String> missing})
    : super._(missing: missing);

  /// Returns a shallow copy of this [RegistrationDataRequiredException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RegistrationDataRequiredException copyWith({List<String>? missing}) {
    return RegistrationDataRequiredException(
      missing: missing ?? this.missing.map((e0) => e0).toList(),
    );
  }
}
