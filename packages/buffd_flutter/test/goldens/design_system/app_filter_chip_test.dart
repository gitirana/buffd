import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_filter_chip.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'FilterChip',
    fileName: 'app_filter_chip',
    builder: () => GoldenTestGroup(
      children: [
        for (final selected in [false, true])
          GoldenTestScenario(
            name: selected ? 'on' : 'off',
            child: AppFilterChip(
              label: 'PC',
              selected: selected,
              onSelected: (_) {},
            ),
          ),
      ],
    ),
  );
}
