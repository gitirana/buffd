import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/game_badge.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'GameBadge',
    fileName: 'game_badge',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final type in GameBadgeType.values)
          GoldenTestScenario(
            name: type.name,
            child: GameBadge(type: type, value: 1240),
          ),
      ],
    ),
  );
}
