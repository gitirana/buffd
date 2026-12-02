import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/achievement_badge.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'AchievementBadge',
    fileName: 'achievement_badge',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        GoldenTestScenario(
          name: 'icon',
          child: const AchievementBadge.icon(),
        ),
        GoldenTestScenario(
          name: 'count',
          child: const AchievementBadge.count('+12'),
        ),
        GoldenTestScenario(
          name: 'total',
          child: const AchievementBadge.total('+12'),
        ),
      ],
    ),
  );
}
