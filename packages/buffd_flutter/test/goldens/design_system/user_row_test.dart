import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/patterns/user_row.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'UserRow',
    fileName: 'user_row',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'follow',
          child: SizedBox(
            width: 345,
            child: UserRow(
              initials: 'RZ',
              username: 'rafa.zera',
              meta: '312 seguidores',
              action: AppButton(
                label: 'Seguir',
                variant: AppButtonVariant.secondary,
                size: AppButtonSize.small,
                onPressed: () {},
              ),
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'without action',
          child: const SizedBox(
            width: 345,
            child: UserRow(
              initials: 'JC',
              username: 'ju.coop',
              meta: 'Perfil privado',
            ),
          ),
        ),
      ],
    ),
  );
}
