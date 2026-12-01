import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_tooltip.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'Tooltip',
    fileName: 'app_tooltip',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'with title',
          child: const AppTooltipView(
            title: 'XP',
            message:
                'Pontos que você ganha ao registrar, avaliar e zerar jogos. '
                'Contam para as ligas da semana.',
          ),
        ),
        GoldenTestScenario(
          name: 'text only',
          child: const AppTooltipView(message: 'Ofensiva de dias seguidos'),
        ),
      ],
    ),
  );
}
