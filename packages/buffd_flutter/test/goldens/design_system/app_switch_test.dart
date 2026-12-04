import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_switch.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'AppSwitch',
    fileName: 'app_switch',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final value in [false, true])
          GoldenTestScenario(
            name: value ? 'on' : 'off',
            child: AppSwitch(value: value, onChanged: (_) {}),
          ),
        GoldenTestScenario(
          name: 'disabled',
          child: const AppSwitch(value: true, onChanged: null),
        ),
      ],
    ),
  );
}
