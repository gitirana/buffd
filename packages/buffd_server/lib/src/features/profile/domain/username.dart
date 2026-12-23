const usernameMinLength = 3;
const usernameMaxLength = 20;
const suggestionCount = 3;

final RegExp _usernamePattern = RegExp(
  '^[A-Za-z0-9_.]{$usernameMinLength,$usernameMaxLength}\$',
);

const List<String> _suffixes = [
  '1',
  '2',
  '3',
  '_',
  '.gg',
  '_gg',
  '7',
  '42',
  '99',
  '123',
];

bool isValidUsername(String username) => _usernamePattern.hasMatch(username);

String usernameKey(String username) => username.toLowerCase();

List<String> usernameCandidates(String requested) {
  final candidates =
      <String>{
        for (final suffix in _suffixes) _withSuffix(requested, suffix),
      }..removeWhere(
        (candidate) => usernameKey(candidate) == usernameKey(requested),
      );
  return candidates.where(isValidUsername).toList();
}

List<String> suggestUsernames(
  String requested, {
  required Set<String> takenKeys,
}) =>
    usernameCandidates(requested)
        .where((candidate) => !takenKeys.contains(usernameKey(candidate)))
        .take(suggestionCount)
        .toList();

String _withSuffix(String requested, String suffix) {
  final room = usernameMaxLength - suffix.length;
  final base = requested.length > room
      ? requested.substring(0, room)
      : requested;
  return '$base$suffix';
}
