import 'package:buffd_server/src/features/profile/domain/initial_visibility.dart';
import 'package:buffd_server/src/features/profile/domain/username.dart';
import 'package:buffd_server/src/generated/protocol.dart';
import 'package:clock/clock.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

const _uniqueViolation = '23505';

class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<UsernameAvailability> checkUsername(
    Session session,
    String username,
  ) async {
    _checkFormat(username);
    final taken = await _takenKeys(session, username);
    return UsernameAvailability(
      available: !taken.contains(usernameKey(username)),
      suggestions: suggestUsernames(username, takenKeys: taken),
    );
  }

  Future<ProfileView> create(
    Session session,
    String username,
    List<Platform> platforms,
  ) async {
    _checkFormat(username);
    final authUserId = session.authenticated!.authUserId;
    final existing = await _findProfile(session, authUserId);
    if (existing != null) {
      throw ProfileAlreadyExistsException(username: existing.username);
    }
    final visibility = await _initialVisibility(session, authUserId);
    try {
      return await session.db.transaction((transaction) async {
        final profile = await Profile.db.insertRow(
          session,
          Profile(
            authUserId: authUserId,
            username: username,
            usernameLower: usernameKey(username),
            visibility: visibility,
          ),
          transaction: transaction,
        );
        await ProfilePlatform.db.insert(
          session,
          [
            for (final platform in platforms.toSet())
              ProfilePlatform(profileId: profile.id!, platform: platform),
          ],
          transaction: transaction,
        );
        return _ownView(profile, platforms.toSet().toList());
      });
    } on DatabaseQueryException catch (error) {
      if (error.code != _uniqueViolation) rethrow;
      throw await _takenError(session, username);
    }
  }

  Future<ProfileView?> mine(Session session) async {
    final profile = await _findProfile(
      session,
      session.authenticated!.authUserId,
    );
    if (profile == null) return null;
    final platforms = await ProfilePlatform.db.find(
      session,
      where: (t) => t.profileId.equals(profile.id),
    );
    return _ownView(profile, [for (final row in platforms) row.platform]);
  }

  void _checkFormat(String username) {
    if (!isValidUsername(username)) {
      throw InvalidUsernameException(username: username);
    }
  }

  Future<Profile?> _findProfile(Session session, UuidValue authUserId) {
    return Profile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
  }

  Future<ProfileVisibility> _initialVisibility(
    Session session,
    UuidValue authUserId,
  ) async {
    final account = await Account.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (account == null) return ProfileVisibility.private;
    return initialVisibility(
      birthDate: account.birthDate,
      today: clock.now().toUtc(),
    );
  }

  Future<Set<String>> _takenKeys(Session session, String username) async {
    final keys = {
      usernameKey(username),
      for (final candidate in usernameCandidates(username))
        usernameKey(candidate),
    };
    final rows = await Profile.db.find(
      session,
      where: (t) => t.usernameLower.inSet(keys),
    );
    return {for (final row in rows) row.usernameLower};
  }

  Future<UsernameTakenException> _takenError(
    Session session,
    String username,
  ) async {
    final taken = await _takenKeys(session, username);
    return UsernameTakenException(
      suggestions: suggestUsernames(username, takenKeys: taken),
    );
  }

  ProfileView _ownView(Profile profile, List<Platform> platforms) {
    return ProfileView(
      username: profile.username,
      bio: profile.bio,
      platforms: platforms,
      visibility: profile.visibility,
      isOwn: true,
      isBlockedByMe: false,
    );
  }
}
