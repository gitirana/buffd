import 'package:buffd_server/src/features/profile/domain/username.dart';
import 'package:test/test.dart';

void main() {
  group('isValidUsername', () {
    test('accepts letters, numbers, underscore and dot', () {
      expect(isValidUsername('Gamer_01.br'), isTrue);
    });

    test('accepts 3 and 20 characters', () {
      expect(isValidUsername('abc'), isTrue);
      expect(isValidUsername('a' * 20), isTrue);
    });

    test('refuses 2 and 21 characters', () {
      expect(isValidUsername('ab'), isFalse);
      expect(isValidUsername('a' * 21), isFalse);
    });

    test('refuses accents, spaces and other symbols', () {
      expect(isValidUsername('joão'), isFalse);
      expect(isValidUsername('john doe'), isFalse);
      expect(isValidUsername('john-doe'), isFalse);
      expect(isValidUsername('john@doe'), isFalse);
    });
  });

  group('usernameKey', () {
    test('compares names without case', () {
      expect(usernameKey('GamerBR'), usernameKey('gamerbr'));
    });
  });

  group('suggestUsernames', () {
    test('suggests three valid names that are not taken', () {
      final suggestions = suggestUsernames(
        'gamer',
        takenKeys: {'gamer', 'gamer1'},
      );

      expect(suggestions, hasLength(3));
      expect(suggestions.every(isValidUsername), isTrue);
      expect(suggestions.map(usernameKey), isNot(contains('gamer')));
      expect(suggestions.map(usernameKey), isNot(contains('gamer1')));
    });

    test('ignores case when checking taken names', () {
      final suggestions = suggestUsernames('Gamer', takenKeys: {'gamer2'});

      expect(suggestions.map(usernameKey), isNot(contains('gamer2')));
    });

    test('keeps suggestions within 20 characters for a long name', () {
      final suggestions = suggestUsernames('a' * 20, takenKeys: {'a' * 20});

      expect(suggestions, hasLength(3));
      expect(suggestions.every(isValidUsername), isTrue);
    });

    test('offers every candidate the server needs to check', () {
      final candidates = usernameCandidates('gamer');

      expect(candidates.every(isValidUsername), isTrue);
      expect(candidates.toSet(), hasLength(candidates.length));
      expect(candidates, isNot(contains('gamer')));
    });
  });
}
