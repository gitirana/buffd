import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/empty_state.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'EmptyState',
    fileName: 'empty_state',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'with action',
          child: SizedBox(
            width: 345,
            child: EmptyState(
              title: 'Registre seu primeiro jogo',
              description:
                  'Busque um jogo que você está jogando e registre a '
                  'primeira sessão. Leva três toques.',
              actionLabel: 'Buscar jogo',
              actionIcon: AppIcons.search,
              onAction: () {},
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'without action',
          child: const SizedBox(
            width: 345,
            child: EmptyState(
              icon: AppIcons.check,
              title: 'Servidor no ar',
              description: 'Tudo pronto para começar.',
            ),
          ),
        ),
      ],
    ),
  );
}
