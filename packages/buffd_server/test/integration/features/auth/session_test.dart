import 'package:buffd_server/src/features/auth/auth.dart';
import 'package:clock/clock.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import '../../test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given server side sessions', (sessionBuilder, endpoints) {
    final start = DateTime.utc(2026, 12, 1, 12);
    late Session session;
    late UuidValue authUserId;

    setUp(() async {
      AuthServices.set(
        tokenManagerBuilders: [
          buffdSessionsConfig(sessionKeyHashPepper: 'test-session-pepper'),
        ],
      );
      session = sessionBuilder.build();
      authUserId = (await AuthServices.instance.authUsers.create(session)).id;
    });

    T on<T>(int days, T Function() body) =>
        withClock(Clock.fixed(start.add(Duration(days: days))), body);

    Future<String> signInOn(int days) => on(days, () async {
      final success = await AuthServices.instance.tokenManager.createToken(
        session,
        authUserId: authUserId,
        method: 'email',
      );
      return success.token;
    });

    Future<AuthenticationInfo?> useOn(int days, String token) => on(
      days,
      () => AuthServices.instance.authenticationHandler(session, token),
    );

    TestSessionBuilder signedInWith(AuthenticationInfo? info) =>
        sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            info!.userIdentifier,
            info.scopes,
            authId: info.authId,
          ),
        );

    test('when unused for 29 days then the session is still valid', () async {
      final token = await signInOn(0);

      expect(await useOn(29, token), isNotNull);
    });

    test(
      'when unused for 31 days then the session is no longer valid',
      () async {
        final token = await signInOn(0);

        expect(await useOn(31, token), isNull);
      },
    );

    test('when used then the 30 days start again', () async {
      final token = await signInOn(0);

      await useOn(20, token);

      expect(await useOn(45, token), isNotNull);
      expect(await useOn(76, token), isNull);
    });

    test('when signing out then only the current session ends', () async {
      final current = await signInOn(0);
      final other = await signInOn(0);
      final info = await useOn(0, current);

      await endpoints.session.signOut(signedInWith(info));

      expect(await useOn(1, current), isNull);
      expect(await useOn(1, other), isNotNull);
    });

    test('when signing out everywhere then every session ends', () async {
      final current = await signInOn(0);
      final other = await signInOn(0);
      final info = await useOn(0, current);

      await endpoints.session.signOutEverywhere(signedInWith(info));

      expect(await useOn(1, current), isNull);
      expect(await useOn(1, other), isNull);
    });

    test('when signed out then sign out is refused', () async {
      expect(
        endpoints.session.signOut(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });
  });
}
