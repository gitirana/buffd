import 'package:buffd_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import '../../test_tools/email_auth_tools.dart';
import '../../test_tools/serverpod_test_tools.dart';

Future<TestSessionBuilder> signedInUser(
  TestSessionBuilder sessionBuilder, {
  int age = 20,
}) async {
  final session = sessionBuilder.build();
  final authUser = await AuthServices.instance.authUsers.create(session);
  await Account.db.insertRow(
    session,
    Account(authUserId: authUser.id, birthDate: yearsAgo(age)),
  );
  return sessionBuilder.copyWith(
    authentication: AuthenticationOverride.authenticationInfo(
      authUser.id.uuid,
      {},
    ),
  );
}

void main() {
  withServerpod('Given the initial setup', (sessionBuilder, endpoints) {
    late TestSessionBuilder player;

    setUp(() async {
      setUpEmailAuth();
      player = await signedInUser(sessionBuilder);
    });

    test('when signed out then the profile endpoints are refused', () async {
      await expectLater(
        endpoints.profile.mine(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('when there is no profile yet then mine is null', () async {
      expect(await endpoints.profile.mine(player), isNull);
    });

    test('when the name is free then it is available', () async {
      final result = await endpoints.profile.checkUsername(player, 'Gamer');

      expect(result.available, isTrue);
    });

    test('when the format is invalid then the name is refused', () async {
      await expectLater(
        endpoints.profile.checkUsername(player, 'jo'),
        throwsA(isA<InvalidUsernameException>()),
      );
      await expectLater(
        endpoints.profile.create(player, 'joão', []),
        throwsA(isA<InvalidUsernameException>()),
      );
    });

    test(
      'when creating then the profile keeps the name and platforms',
      () async {
        final view = await endpoints.profile.create(player, 'Gamer', [
          Platform.pc,
          Platform.ps5,
        ]);
        final mine = await endpoints.profile.mine(player);

        expect(view.username, 'Gamer');
        expect(view.isOwn, isTrue);
        expect(view.visibility, ProfileVisibility.public);
        expect(mine!.username, 'Gamer');
        expect(mine.platforms, unorderedEquals([Platform.pc, Platform.ps5]));
      },
    );

    test(
      'when the account is 13 to 17 then the profile starts private',
      () async {
        final teen = await signedInUser(sessionBuilder, age: 15);

        final view = await endpoints.profile.create(teen, 'teen_gamer', []);

        expect(view.visibility, ProfileVisibility.private);
      },
    );

    test(
      'when a profile already exists then a second one is refused',
      () async {
        await endpoints.profile.create(player, 'Gamer', []);

        await expectLater(
          endpoints.profile.create(player, 'Other', []),
          throwsA(isA<ProfileAlreadyExistsException>()),
        );
      },
    );

    test(
      'when the name is taken in any case then free names are suggested',
      () async {
        final other = await signedInUser(sessionBuilder);
        await endpoints.profile.create(other, 'Gamer', []);
        await endpoints.profile.create(
          await signedInUser(sessionBuilder),
          'gamer1',
          [],
        );

        final result = await endpoints.profile.checkUsername(player, 'GAMER');

        expect(result.available, isFalse);
        expect(result.suggestions, isNotEmpty);
        expect(
          result.suggestions.map((name) => name.toLowerCase()),
          isNot(contains('gamer1')),
        );
        await expectLater(
          endpoints.profile.create(player, 'GAMER', []),
          throwsA(
            isA<UsernameTakenException>().having(
              (e) => e.suggestions,
              'suggestions',
              isNotEmpty,
            ),
          ),
        );
      },
    );
  });

  withServerpod(
    'Given two people choosing the same name at the same time',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      final created = <UuidValue>[];

      setUp(setUpEmailAuth);

      tearDown(() async {
        final session = sessionBuilder.build();
        for (final id in created) {
          await AuthServices.instance.authUsers.delete(session, authUserId: id);
        }
        created.clear();
      });

      Future<TestSessionBuilder> person() async {
        final builder = await signedInUser(sessionBuilder);
        created.add(builder.build().authenticated!.authUserId);
        return builder;
      }

      test('then only one gets it and the other gets suggestions', () async {
        Future<Object> attempt(TestSessionBuilder who) => endpoints.profile
            .create(who, 'race_winner', [])
            .then<Object>((view) => view, onError: (Object error) => error);

        final results = await Future.wait([
          attempt(await person()),
          attempt(await person()),
        ]);

        expect(results.whereType<ProfileView>(), hasLength(1));
        expect(results.whereType<UsernameTakenException>(), hasLength(1));
      });
    },
  );
}
