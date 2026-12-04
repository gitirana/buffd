import 'package:buffd_server/src/features/auth/domain/age_policy.dart';
import 'package:test/test.dart';

void main() {
  final today = DateTime.utc(2026, 12, 4);

  AgeGroup groupFor(DateTime birthDate) =>
      ageGroupOn(birthDate: birthDate, today: today);

  test('refuses who turns 13 tomorrow', () {
    expect(groupFor(DateTime.utc(2013, 12, 5)), AgeGroup.refused);
  });

  test('treats who turns 13 today as a minor', () {
    expect(groupFor(DateTime.utc(2013, 12, 4)), AgeGroup.minor);
  });

  test('treats who is 17 as a minor', () {
    expect(groupFor(DateTime.utc(2008, 12, 5)), AgeGroup.minor);
  });

  test('treats who turns 18 today as an adult', () {
    expect(groupFor(DateTime.utc(2008, 12, 4)), AgeGroup.adult);
  });

  test('treats who is older than 18 as an adult', () {
    expect(groupFor(DateTime.utc(1990)), AgeGroup.adult);
  });

  test('refuses a birth date in the future', () {
    expect(groupFor(DateTime.utc(2027)), AgeGroup.refused);
  });

  test('counts a leap day birth as a year older on the first of March', () {
    expect(
      ageGroupOn(
        birthDate: DateTime.utc(2008, 2, 29),
        today: DateTime.utc(2026, 3),
      ),
      AgeGroup.adult,
    );
  });
}
