import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/callout.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'Callout',
    fileName: 'callout',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'info',
          child: const SizedBox(
            width: 345,
            child: Callout(
              message: 'Mantenha pelo menos uma forma de entrar ligada.',
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'danger',
          child: const SizedBox(
            width: 345,
            child: Callout(
              message:
                  'A exclusão é definitiva. Seus dados são apagados em até '
                  '24 horas.',
              tone: CalloutTone.danger,
            ),
          ),
        ),
      ],
    ),
  );
}
