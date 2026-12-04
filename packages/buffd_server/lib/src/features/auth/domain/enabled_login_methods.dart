import 'package:buffd_server/src/generated/protocol.dart';

typedef PasswordReader = String? Function(String key);

const Map<LoginMethod, List<String>> _requiredPasswords = {
  LoginMethod.email: <String>[],
  LoginMethod.google: ['googleClientSecret'],
  LoginMethod.apple: [
    'appleServiceIdentifier',
    'appleBundleIdentifier',
    'appleRedirectUri',
    'appleTeamId',
    'appleKeyId',
    'appleKey',
  ],
  LoginMethod.discord: ['discordClientId', 'discordClientSecret'],
  LoginMethod.steam: ['steamWebApiKey'],
};

List<LoginMethod> enabledLoginMethods(PasswordReader password) => [
  for (final method in LoginMethod.values)
    if (_isConfigured(method, password)) method,
];

bool _isConfigured(LoginMethod method, PasswordReader password) =>
    _requiredPasswords[method]!.every(
      (key) => password(key)?.isNotEmpty ?? false,
    );
