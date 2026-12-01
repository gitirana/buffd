import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/favorite_toggle.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'FavoriteToggle',
    fileName: 'favorite_toggle',
    builder: () => GoldenTestGroup(
      children: [
        for (final value in [false, true])
          GoldenTestScenario(
            name: value ? 'on' : 'off',
            child: FavoriteToggle(
              value: value,
              onChanged: (_) {},
              label: 'Favoritar',
              selectedLabel: 'Favorito',
            ),
          ),
      ],
    ),
  );
}
