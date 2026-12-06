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

abstract class UsernameTakenException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  UsernameTakenException._({required this.suggestions});

  factory UsernameTakenException({required List<String> suggestions}) =
      _UsernameTakenExceptionImpl;

  factory UsernameTakenException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return UsernameTakenException(
      suggestions: _ik58q31v.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestions'],
      ),
    );
  }

  List<String> suggestions;

  /// Returns a shallow copy of this [UsernameTakenException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UsernameTakenException copyWith({List<String>? suggestions});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UsernameTakenException',
      'suggestions': suggestions.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UsernameTakenException',
      'suggestions': suggestions.toJson(),
    };
  }

  @override
  String toString() {
    return 'UsernameTakenException(suggestions: $suggestions)';
  }
}

class _UsernameTakenExceptionImpl extends UsernameTakenException {
  _UsernameTakenExceptionImpl({required List<String> suggestions})
    : super._(suggestions: suggestions);

  /// Returns a shallow copy of this [UsernameTakenException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UsernameTakenException copyWith({List<String>? suggestions}) {
    return UsernameTakenException(
      suggestions: suggestions ?? this.suggestions.map((e0) => e0).toList(),
    );
  }
}
