import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/app_text_field.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'TextField',
    fileName: 'app_text_field',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        for (final kind in AppTextFieldKind.values)
          for (final state in AppTextFieldState.values)
            GoldenTestScenario(
              name: '${kind.name} ${state.name}',
              child: AppTextFieldView(
                kind: kind,
                state: state,
                label: 'Nome de usuário',
                helper: 'Aparece no seu perfil público.',
                child: const Text('seu_nome'),
              ),
            ),
        GoldenTestScenario(
          name: 'text without label and helper',
          child: const AppTextFieldView(child: Text('seu_nome')),
        ),
      ],
    ),
  );
}
