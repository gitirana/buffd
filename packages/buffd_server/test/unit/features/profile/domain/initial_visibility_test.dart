import 'package:buffd_server/src/features/profile/domain/initial_visibility.dart';
import 'package:buffd_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  final today = DateTime.utc(2026, 12, 4);

  ProfileVisibility visibilityFor(DateTime birthDate) =>
      initialVisibility(birthDate: birthDate, today: today);

  test('starts private for who turns 13 today', () {
    expect(visibilityFor(DateTime.utc(2013, 12, 4)), ProfileVisibility.private);
  });

  test('starts private for who is 17', () {
    expect(visibilityFor(DateTime.utc(2008, 12, 5)), ProfileVisibility.private);
  });

  test('starts public for who turns 18 today', () {
    expect(visibilityFor(DateTime.utc(2008, 12, 4)), ProfileVisibility.public);
  });

  test('starts public for an older adult', () {
    expect(visibilityFor(DateTime.utc(1990)), ProfileVisibility.public);
  });
}
