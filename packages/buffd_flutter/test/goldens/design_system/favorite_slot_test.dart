import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/favorite_slot.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'FavoriteSlot',
    fileName: 'favorite_slot',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        for (final filled in [false, true])
          GoldenTestScenario(
            name: filled ? 'filled' : 'empty',
            child: FavoriteSlot(
              semanticLabel: filled ? 'Ecos de Vidro' : 'Escolher favorito',
              filled: filled,
            ),
          ),
      ],
    ),
  );
}
