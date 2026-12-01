import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/game_cover.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'GameCover',
    fileName: 'game_cover',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final size in GameCoverSize.values)
          GoldenTestScenario(
            name: size.name,
            child: GameCover(size: size),
          ),
      ],
    ),
  );
}
