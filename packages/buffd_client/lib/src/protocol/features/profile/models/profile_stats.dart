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

abstract class ProfileStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileStats._({
    required this.completedGames,
    required this.hoursPlayed,
    this.averageRating,
  });

  factory ProfileStats({
    required int completedGames,
    required double hoursPlayed,
    double? averageRating,
  }) = _ProfileStatsImpl;

  factory ProfileStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileStats(
      completedGames: jsonSerialization['completedGames'] as int,
      hoursPlayed: (jsonSerialization['hoursPlayed'] as num).toDouble(),
      averageRating: (jsonSerialization['averageRating'] as num?)?.toDouble(),
    );
  }

  int completedGames;

  double hoursPlayed;

  double? averageRating;

  /// Returns a shallow copy of this [ProfileStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileStats copyWith({
    int? completedGames,
    double? hoursPlayed,
    double? averageRating,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileStats',
      'completedGames': completedGames,
      'hoursPlayed': hoursPlayed,
      if (averageRating != null) 'averageRating': averageRating,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileStats',
      'completedGames': completedGames,
      'hoursPlayed': hoursPlayed,
      if (averageRating != null) 'averageRating': averageRating,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfileStatsImpl extends ProfileStats {
  _ProfileStatsImpl({
    required int completedGames,
    required double hoursPlayed,
    double? averageRating,
  }) : super._(
         completedGames: completedGames,
         hoursPlayed: hoursPlayed,
         averageRating: averageRating,
       );

  /// Returns a shallow copy of this [ProfileStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileStats copyWith({
    int? completedGames,
    double? hoursPlayed,
    Object? averageRating = _Undefined,
  }) {
    return ProfileStats(
      completedGames: completedGames ?? this.completedGames,
      hoursPlayed: hoursPlayed ?? this.hoursPlayed,
      averageRating: averageRating is double?
          ? averageRating
          : this.averageRating,
    );
  }
}
