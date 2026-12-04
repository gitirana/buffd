import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

class SessionEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<void> signOut(Session session) {
    return AuthServices.instance.tokenManager.revokeToken(
      session,
      tokenId: session.authenticated!.authId,
    );
  }

  Future<void> signOutEverywhere(Session session) {
    return AuthServices.instance.tokenManager.revokeAllTokens(
      session,
      authUserId: session.authenticated!.authUserId,
    );
  }
}
