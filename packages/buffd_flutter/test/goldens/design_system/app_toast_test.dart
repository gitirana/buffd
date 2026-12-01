import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/app_toast.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

const _toastWidth = 343.0;

void main() {
  themedGoldenTest(
    'Toast',
    fileName: 'app_toast',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        for (final type in AppToastType.values)
          GoldenTestScenario(
            name: type.name,
            child: SizedBox(
              width: _toastWidth,
              child: AppToast(
                type: type,
                message: 'Sessão registrada',
                amount: '+10 XP',
                actionLabel: 'Desfazer',
              ),
            ),
          ),
        GoldenTestScenario(
          name: 'success without action',
          child: const SizedBox(
            width: _toastWidth,
            child: AppToast(
              type: AppToastType.success,
              message: 'Sessão registrada',
            ),
          ),
        ),
      ],
    ),
  );
}
