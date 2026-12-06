import 'package:buffd_server/src/features/auth/auth.dart';
import 'package:buffd_server/src/generated/protocol.dart';

ProfileVisibility initialVisibility({
  required DateTime birthDate,
  required DateTime today,
}) => switch (ageGroupOn(birthDate: birthDate, today: today)) {
  AgeGroup.adult => ProfileVisibility.public,
  AgeGroup.minor || AgeGroup.refused => ProfileVisibility.private,
};
