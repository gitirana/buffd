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

abstract class UsernameAvailability
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UsernameAvailability._({
    required this.available,
    required this.suggestions,
  });

  factory UsernameAvailability({
    required bool available,
    required List<String> suggestions,
  }) = _UsernameAvailabilityImpl;

  factory UsernameAvailability.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return UsernameAvailability(
      available: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['available'],
      ),
      suggestions: _ik58q31v.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestions'],
      ),
    );
  }

  bool available;

  List<String> suggestions;

  /// Returns a shallow copy of this [UsernameAvailability]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UsernameAvailability copyWith({
    bool? available,
    List<String>? suggestions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UsernameAvailability',
      'available': available,
      'suggestions': suggestions.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UsernameAvailability',
      'available': available,
      'suggestions': suggestions.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UsernameAvailabilityImpl extends UsernameAvailability {
  _UsernameAvailabilityImpl({
    required bool available,
    required List<String> suggestions,
  }) : super._(
         available: available,
         suggestions: suggestions,
       );

  /// Returns a shallow copy of this [UsernameAvailability]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UsernameAvailability copyWith({
    bool? available,
    List<String>? suggestions,
  }) {
    return UsernameAvailability(
      available: available ?? this.available,
      suggestions: suggestions ?? this.suggestions.map((e0) => e0).toList(),
    );
  }
}
