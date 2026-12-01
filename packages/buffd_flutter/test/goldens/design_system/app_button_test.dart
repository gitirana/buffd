import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'Button',
    fileName: 'app_button',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final variant in AppButtonVariant.values)
          for (final size in AppButtonSize.values)
            for (final state in AppButtonState.values)
              GoldenTestScenario(
                name: '${variant.name} ${size.name} ${state.name}',
                child: AppButtonView(
                  label: 'Registrar jogo',
                  icon: AppIcons.plus,
                  variant: variant,
                  size: size,
                  state: state,
                ),
              ),
        GoldenTestScenario(
          name: 'primary medium without icon',
          child: const AppButtonView(label: 'Registrar jogo'),
        ),
      ],
    ),
  );
}
