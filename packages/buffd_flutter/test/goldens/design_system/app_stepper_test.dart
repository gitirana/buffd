import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_stepper.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'Stepper',
    fileName: 'app_stepper',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'enabled',
          child: SizedBox(
            width: 345,
            child: AppStepper(
              value: '2 h',
              decrementLabel: 'Menos',
              incrementLabel: 'Mais',
              onDecrement: () {},
              onIncrement: () {},
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'at the minimum',
          child: SizedBox(
            width: 345,
            child: AppStepper(
              value: '0 h',
              decrementLabel: 'Menos',
              incrementLabel: 'Mais',
              onDecrement: null,
              onIncrement: () {},
            ),
          ),
        ),
      ],
    ),
  );
}
