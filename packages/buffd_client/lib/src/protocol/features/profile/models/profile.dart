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

import '../../../features/profile/models/profile_visibility.dart' as _ig1qjrhk;

abstract class Profile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Profile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.username,
    required this.usernameLower,
    this.bio,
    this.avatarPath,
    required this.visibility,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Profile({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String username,
    required String usernameLower,
    String? bio,
    String? avatarPath,
    required _ig1qjrhk.ProfileVisibility visibility,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProfileImpl;

  factory Profile.fromJson(Map<String, dynamic> jsonSerialization) {
    return Profile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _ik58q31v.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      username: jsonSerialization['username'] as String,
      usernameLower: jsonSerialization['usernameLower'] as String,
      bio: jsonSerialization['bio'] as String?,
      avatarPath: jsonSerialization['avatarPath'] as String?,
      visibility: _ig1qjrhk.ProfileVisibility.fromJson(
        (jsonSerialization['visibility'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  String username;

  String usernameLower;

  String? bio;

  String? avatarPath;

  _ig1qjrhk.ProfileVisibility visibility;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Profile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Profile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedProfile$authUser(),
    String? username,
    String? usernameLower,
    String? bio,
    String? avatarPath,
    _ig1qjrhk.ProfileVisibility? visibility,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Profile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'username': username,
      'usernameLower': usernameLower,
      if (bio != null) 'bio': bio,
      if (avatarPath != null) 'avatarPath': avatarPath,
      'visibility': visibility.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Profile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'username': username,
      'usernameLower': usernameLower,
      if (bio != null) 'bio': bio,
      if (avatarPath != null) 'avatarPath': avatarPath,
      'visibility': visibility.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedProfile$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedProfile$authUser();
}

class _ProfileImpl extends Profile {
  _ProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String username,
    required String usernameLower,
    String? bio,
    String? avatarPath,
    required _ig1qjrhk.ProfileVisibility visibility,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         username: username,
         usernameLower: usernameLower,
         bio: bio,
         avatarPath: avatarPath,
         visibility: visibility,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Profile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Profile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedProfile$authUser(),
    String? username,
    String? usernameLower,
    Object? bio = _Undefined,
    Object? avatarPath = _Undefined,
    _ig1qjrhk.ProfileVisibility? visibility,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Profile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      username: username ?? this.username,
      usernameLower: usernameLower ?? this.usernameLower,
      bio: bio is String? ? bio : this.bio,
      avatarPath: avatarPath is String? ? avatarPath : this.avatarPath,
      visibility: visibility ?? this.visibility,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
