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
import '../../../features/profile/models/profile.dart' as _iake1n7d;

abstract class ProfilePlatform
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfilePlatform._({
    this.id,
    required this.profileId,
    this.profile,
    required this.platform,
  });

  factory ProfilePlatform({
    int? id,
    required int profileId,
    _iake1n7d.Profile? profile,
    required _i2jaeagd.Platform platform,
  }) = _ProfilePlatformImpl;

  factory ProfilePlatform.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfilePlatform(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int,
      profile: jsonSerialization['profile'] == null
          ? null
          : _ik58q31v.Protocol().deserialize<_iake1n7d.Profile>(
              jsonSerialization['profile'],
            ),
      platform: _i2jaeagd.Platform.fromJson(
        (jsonSerialization['platform'] as String),
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int profileId;

  _iake1n7d.Profile? profile;

  _i2jaeagd.Platform platform;

  /// Returns a shallow copy of this [ProfilePlatform]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfilePlatform copyWith({
    int? id,
    int? profileId,
    _iake1n7d.Profile? profile = const _UndefinedProfilePlatform$profile(),
    _i2jaeagd.Platform? platform,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfilePlatform',
      if (id != null) 'id': id,
      'profileId': profileId,
      if (profile != null) 'profile': profile?.toJson(),
      'platform': platform.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfilePlatform',
      if (id != null) 'id': id,
      'profileId': profileId,
      if (profile != null) 'profile': profile?.toJsonForProtocol(),
      'platform': platform.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedProfilePlatform$profile extends _isc.UndefinedSentinel
    implements _iake1n7d.Profile {
  const _UndefinedProfilePlatform$profile();
}

class _ProfilePlatformImpl extends ProfilePlatform {
  _ProfilePlatformImpl({
    int? id,
    required int profileId,
    _iake1n7d.Profile? profile,
    required _i2jaeagd.Platform platform,
  }) : super._(
         id: id,
         profileId: profileId,
         profile: profile,
         platform: platform,
       );

  /// Returns a shallow copy of this [ProfilePlatform]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfilePlatform copyWith({
    Object? id = _Undefined,
    int? profileId,
    _iake1n7d.Profile? profile = const _UndefinedProfilePlatform$profile(),
    _i2jaeagd.Platform? platform,
  }) {
    return ProfilePlatform(
      id: id is int? ? id : this.id,
      profileId: profileId ?? this.profileId,
      profile: profile is _isc.UndefinedSentinel
          ? this.profile?.copyWith()
          : profile,
      platform: platform ?? this.platform,
    );
  }
}
