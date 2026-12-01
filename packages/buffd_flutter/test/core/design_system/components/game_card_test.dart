import 'package:buffd_flutter/core/design_system/components/game_card.dart';
import 'package:buffd_flutter/core/design_system/components/game_cover.dart';
import 'package:buffd_flutter/core/design_system/components/status_chip.dart';
import 'package:flutter_test/flutter_test.dart';

import 'component_harness.dart';

GameCoverSize _coverSize(WidgetTester tester) =>
    tester.widget<GameCover>(find.byType(GameCover)).size;

void main() {
  testWidgets('uses the small cover in horizontal and the large in vertical', (
    tester,
  ) async {
    await pumpComponent(tester, const GameCard(title: 'Ecos', meta: 'PC'));
    expect(_coverSize(tester), GameCoverSize.small);

    await pumpComponent(
      tester,
      const GameCard(
        title: 'Ecos',
        meta: 'PC',
        layout: GameCardLayout.vertical,
      ),
    );
    expect(_coverSize(tester), GameCoverSize.large);
  });

  testWidgets('shows the platform only for beaten or completed games', (
    tester,
  ) async {
    await pumpComponent(
      tester,
      const GameCard(
        title: 'Ecos',
        meta: 'PC',
        status: StatusChip(status: GameStatus.playing, label: 'Jogando'),
        platform: 'Switch',
      ),
    );
    expect(find.text('Switch'), findsNothing);

    await pumpComponent(
      tester,
      const GameCard(
        title: 'Ecos',
        meta: 'PC',
        status: StatusChip(status: GameStatus.completed, label: '100%'),
        platform: 'Switch',
      ),
    );
    expect(find.text('Switch'), findsOneWidget);
  });

  testWidgets('calls onTap', (tester) async {
    var taps = 0;
    await pumpComponent(
      tester,
      GameCard(title: 'Ecos', meta: 'PC', onTap: () => taps++),
    );

    await tester.tap(find.byType(GameCard));

    expect(taps, 1);
  });
}
