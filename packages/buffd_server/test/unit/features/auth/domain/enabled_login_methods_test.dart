import 'package:buffd_server/src/features/auth/domain/enabled_login_methods.dart';
import 'package:buffd_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  List<LoginMethod> methodsWith(Map<String, String> passwords) =>
      enabledLoginMethods((key) => passwords[key]);

  const apple = {
    'appleServiceIdentifier': 'id',
    'appleBundleIdentifier': 'bundle',
    'appleRedirectUri': 'https://buffd.test/apple',
    'appleTeamId': 'team',
    'appleKeyId': 'key-id',
    'appleKey': 'key',
  };

  test('offers only email when no provider is configured', () {
    expect(methodsWith({}), [LoginMethod.email]);
  });

  test('ignores providers configured with empty values', () {
    expect(methodsWith({'googleClientSecret': ''}), [LoginMethod.email]);
  });

  test('offers every provider when all of them are configured', () {
    final methods = methodsWith({
      'googleClientSecret': '{}',
      ...apple,
      'discordClientId': 'discord-id',
      'discordClientSecret': 'discord-secret',
      'steamWebApiKey': 'steam-key',
    });

    expect(methods, LoginMethod.values);
  });

  test('hides Apple while part of its configuration is missing', () {
    final methods = methodsWith({...apple}..remove('appleKey'));

    expect(methods, isNot(contains(LoginMethod.apple)));
  });

  test('hides Discord without its client secret', () {
    expect(
      methodsWith({'discordClientId': 'discord-id'}),
      [LoginMethod.email],
    );
  });
}
