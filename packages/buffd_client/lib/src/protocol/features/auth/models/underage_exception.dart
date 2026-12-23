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

abstract class UnderageException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  UnderageException._({required this.minimumAge});

  factory UnderageException({required int minimumAge}) = _UnderageExceptionImpl;

  factory UnderageException.fromJson(Map<String, dynamic> jsonSerialization) {
    return UnderageException(
      minimumAge: jsonSerialization['minimumAge'] as int,
    );
  }

  int minimumAge;

  /// Returns a shallow copy of this [UnderageException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UnderageException copyWith({int? minimumAge});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UnderageException',
      'minimumAge': minimumAge,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UnderageException',
      'minimumAge': minimumAge,
    };
  }

  @override
  String toString() {
    return 'UnderageException(minimumAge: $minimumAge)';
  }
}

class _UnderageExceptionImpl extends UnderageException {
  _UnderageExceptionImpl({required int minimumAge})
    : super._(minimumAge: minimumAge);

  /// Returns a shallow copy of this [UnderageException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UnderageException copyWith({int? minimumAge}) {
    return UnderageException(minimumAge: minimumAge ?? this.minimumAge);
  }
}
