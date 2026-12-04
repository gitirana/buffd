import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_checkbox.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

const _label = 'Li e aceito os termos de uso e a política de privacidade';

void main() {
  themedGoldenTest(
    'AppCheckbox',
    fileName: 'app_checkbox',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final value in [false, true])
          GoldenTestScenario(
            name: value ? 'on' : 'off',
            child: SizedBox(
              width: 345,
              child: AppCheckbox(
                label: _label,
                value: value,
                onChanged: (_) {},
              ),
            ),
          ),
        GoldenTestScenario(
          name: 'error',
          child: SizedBox(
            width: 345,
            child: AppCheckbox(
              label: _label,
              value: false,
              error: 'Aceite para criar a conta',
              onChanged: (_) {},
            ),
          ),
        ),
      ],
    ),
  );
}
