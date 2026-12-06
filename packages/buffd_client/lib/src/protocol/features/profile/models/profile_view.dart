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

import '../../../features/profile/models/platform.dart' as _i2jaeagd;
import '../../../features/profile/models/profile_stats.dart' as _i6zuq8nc;
import '../../../features/profile/models/profile_visibility.dart' as _ig1qjrhk;

abstract class ProfileView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileView._({
    required this.username,
    this.avatarUrl,
    this.bio,
    required this.platforms,
    required this.visibility,
    this.stats,
    required this.isOwn,
    required this.isBlockedByMe,
  });

  factory ProfileView({
    required String username,
    String? avatarUrl,
    String? bio,
    required List<_i2jaeagd.Platform> platforms,
    required _ig1qjrhk.ProfileVisibility visibility,
    _i6zuq8nc.ProfileStats? stats,
    required bool isOwn,
    required bool isBlockedByMe,
  }) = _ProfileViewImpl;

  factory ProfileView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileView(
      username: jsonSerialization['username'] as String,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      bio: jsonSerialization['bio'] as String?,
      platforms: _ik58q31v.Protocol().deserialize<List<_i2jaeagd.Platform>>(
        jsonSerialization['platforms'],
      ),
      visibility: _ig1qjrhk.ProfileVisibility.fromJson(
        (jsonSerialization['visibility'] as String),
      ),
      stats: jsonSerialization['stats'] == null
          ? null
          : _ik58q31v.Protocol().deserialize<_i6zuq8nc.ProfileStats>(
              jsonSerialization['stats'],
            ),
      isOwn: _isc.BoolJsonExtension.fromJson(jsonSerialization['isOwn']),
      isBlockedByMe: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isBlockedByMe'],
      ),
    );
  }

  String username;

  String? avatarUrl;

  String? bio;

  List<_i2jaeagd.Platform> platforms;

  _ig1qjrhk.ProfileVisibility visibility;

  _i6zuq8nc.ProfileStats? stats;

  bool isOwn;

  bool isBlockedByMe;

  /// Returns a shallow copy of this [ProfileView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileView copyWith({
    String? username,
    String? avatarUrl,
    String? bio,
    List<_i2jaeagd.Platform>? platforms,
    _ig1qjrhk.ProfileVisibility? visibility,
    _i6zuq8nc.ProfileStats? stats = const _UndefinedProfileView$stats(),
    bool? isOwn,
    bool? isBlockedByMe,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileView',
      'username': username,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (bio != null) 'bio': bio,
      'platforms': platforms.toJson(valueToJson: (v) => v.toJson()),
      'visibility': visibility.toJson(),
      if (stats != null) 'stats': stats?.toJson(),
      'isOwn': isOwn,
      'isBlockedByMe': isBlockedByMe,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileView',
      'username': username,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (bio != null) 'bio': bio,
      'platforms': platforms.toJson(valueToJson: (v) => v.toJson()),
      'visibility': visibility.toJson(),
      if (stats != null) 'stats': stats?.toJsonForProtocol(),
      'isOwn': isOwn,
      'isBlockedByMe': isBlockedByMe,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedProfileView$stats extends _isc.UndefinedSentinel
    implements _i6zuq8nc.ProfileStats {
  const _UndefinedProfileView$stats();
}

class _ProfileViewImpl extends ProfileView {
  _ProfileViewImpl({
    required String username,
    String? avatarUrl,
    String? bio,
    required List<_i2jaeagd.Platform> platforms,
    required _ig1qjrhk.ProfileVisibility visibility,
    _i6zuq8nc.ProfileStats? stats,
    required bool isOwn,
    required bool isBlockedByMe,
  }) : super._(
         username: username,
         avatarUrl: avatarUrl,
         bio: bio,
         platforms: platforms,
         visibility: visibility,
         stats: stats,
         isOwn: isOwn,
         isBlockedByMe: isBlockedByMe,
       );

  /// Returns a shallow copy of this [ProfileView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileView copyWith({
    String? username,
    Object? avatarUrl = _Undefined,
    Object? bio = _Undefined,
    List<_i2jaeagd.Platform>? platforms,
    _ig1qjrhk.ProfileVisibility? visibility,
    _i6zuq8nc.ProfileStats? stats = const _UndefinedProfileView$stats(),
    bool? isOwn,
    bool? isBlockedByMe,
  }) {
    return ProfileView(
      username: username ?? this.username,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      bio: bio is String? ? bio : this.bio,
      platforms: platforms ?? this.platforms.map((e0) => e0).toList(),
      visibility: visibility ?? this.visibility,
      stats: stats is _isc.UndefinedSentinel ? this.stats?.copyWith() : stats,
      isOwn: isOwn ?? this.isOwn,
      isBlockedByMe: isBlockedByMe ?? this.isBlockedByMe,
    );
  }
}
