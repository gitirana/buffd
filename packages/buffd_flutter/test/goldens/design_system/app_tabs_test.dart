import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_tabs.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'AppTabs',
    fileName: 'app_tabs',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        for (final index in [0, 1])
          GoldenTestScenario(
            name: 'selected $index',
            child: SizedBox(
              width: 345,
              child: AppTabs(
                labels: const ['Seguidores · 128', 'Seguindo · 96'],
                selectedIndex: index,
                onChanged: (_) {},
              ),
            ),
          ),
      ],
    ),
  );
}
