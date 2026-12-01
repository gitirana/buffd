import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/game_card.dart';
import 'package:buffd_flutter/core/design_system/components/status_chip.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

const _cardWidth = 343.0;

void main() {
  themedGoldenTest(
    'GameCard',
    fileName: 'game_card',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'horizontal',
          child: const SizedBox(
            width: _cardWidth,
            child: GameCard(
              title: 'Ecos de Vidro',
              meta: 'PC · 18 h jogadas',
              status: StatusChip(status: GameStatus.playing, label: 'Jogando'),
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'vertical',
          child: const GameCard(
            layout: GameCardLayout.vertical,
            title: 'Ecos de Vidro',
            meta: 'PC · 18 h jogadas',
            status: StatusChip(status: GameStatus.playing, label: 'Jogando'),
          ),
        ),
        GoldenTestScenario(
          name: 'horizontal beaten with platform',
          child: const SizedBox(
            width: _cardWidth,
            child: GameCard(
              title: 'Ecos de Vidro',
              meta: 'PC · 18 h jogadas',
              status: StatusChip(status: GameStatus.beaten, label: 'Zerado'),
              platform: 'PC',
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'horizontal without status',
          child: const SizedBox(
            width: _cardWidth,
            child: GameCard(title: 'Ecos de Vidro', meta: 'PC · 18 h jogadas'),
          ),
        ),
      ],
    ),
  );
}
