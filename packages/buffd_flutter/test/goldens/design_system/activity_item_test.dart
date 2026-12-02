import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/activity_item.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'ActivityItem',
    fileName: 'activity_item',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'review',
          child: const SizedBox(
            width: 345,
            child: ActivityItem(
              avatarInitials: 'LM',
              action: 'Lia avaliou',
              game: 'Fazendinha Pixel',
              time: '2 h',
              rating: 4.5,
              review:
                  'Joguei a noite inteira. O ciclo de colheita vicia demais '
                  'e a trilha é linda.',
              likes: '24',
              comments: '3',
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'action only',
          child: const SizedBox(
            width: 345,
            child: ActivityItem(
              avatarInitials: 'RS',
              action: 'Rafa começou a seguir você',
              time: '5 min',
              likes: '2',
              comments: '0',
            ),
          ),
        ),
      ],
    ),
  );
}
