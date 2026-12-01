import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/now_playing_card.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

Widget _card({String? achievements}) => SizedBox(
  width: 345,
  child: NowPlayingCard(
    label: 'Jogando agora',
    title: 'Ecos de Vidro',
    meta: 'PC · 18 h jogadas',
    progress: 0.62,
    progressLabel: '62% da campanha',
    logLabel: 'Registrar sessão',
    onLog: () {},
    beatenLabel: 'Zerei',
    onBeaten: () {},
    achievements: achievements,
  ),
);

void main() {
  themedGoldenTest(
    'NowPlayingCard',
    fileName: 'now_playing_card',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'with achievements',
          child: _card(achievements: '+12'),
        ),
        GoldenTestScenario(name: 'without achievements', child: _card()),
      ],
    ),
  );
}
