import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/stat_item.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'StatItem',
    fileName: 'stat_item',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final (value, label) in [
          ('42', 'Zerados'),
          ('318 h', 'Jogadas'),
          ('4,1', 'Nota média'),
        ])
          GoldenTestScenario(
            name: label,
            child: StatItem(value: value, label: label),
          ),
      ],
    ),
  );
}
