import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/page_indicator.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'PageIndicator',
    fileName: 'page_indicator',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (var step = 0; step < 3; step++)
          GoldenTestScenario(
            name: 'step ${step + 1}',
            child: PageIndicator(
              count: 3,
              current: step,
              semanticLabel: 'Passo ${step + 1} de 3',
            ),
          ),
      ],
    ),
  );
}
