import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/app_progress_bar.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

const _barWidth = 240.0;

void main() {
  themedGoldenTest(
    'ProgressBar',
    fileName: 'app_progress_bar',
    builder: () => GoldenTestGroup(
      columns: 1,
      children: [
        for (final value in [0.0, 0.25, 0.5, 0.75, 1.0])
          GoldenTestScenario(
            name: 'value ${(value * 100).round()}',
            child: SizedBox(
              width: _barWidth,
              child: AppProgressBar(value: value),
            ),
          ),
      ],
    ),
  );
}
