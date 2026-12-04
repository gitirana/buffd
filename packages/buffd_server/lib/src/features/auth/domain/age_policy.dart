enum AgeGroup { refused, minor, adult }

const minimumAge = 13;
const adultAge = 18;

AgeGroup ageGroupOn({required DateTime birthDate, required DateTime today}) {
  final age = ageOn(birthDate: birthDate, today: today);
  if (age < minimumAge) return AgeGroup.refused;
  if (age < adultAge) return AgeGroup.minor;
  return AgeGroup.adult;
}

int ageOn({required DateTime birthDate, required DateTime today}) {
  final hadBirthdayThisYear =
      today.month > birthDate.month ||
      (today.month == birthDate.month && today.day >= birthDate.day);
  return today.year - birthDate.year - (hadBirthdayThisYear ? 0 : 1);
}
