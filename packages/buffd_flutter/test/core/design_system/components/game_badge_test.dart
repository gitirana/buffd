import 'package:buffd_flutter/core/design_system/components/game_badge.dart';
import 'package:flutter_test/flutter_test.dart';

import 'component_harness.dart';

void main() {
  testWidgets('formats the value with the Brazilian separator', (
    tester,
  ) async {
    await pumpComponentInPortuguese(
      tester,
      const GameBadge(type: GameBadgeType.xp, value: 1240),
    );

    expect(find.text('1.240'), findsOneWidget);
  });

  testWidgets('announces the semantic label in place of the number', (
    tester,
  ) async {
    await pumpComponent(
      tester,
      const GameBadge(
        type: GameBadgeType.streak,
        value: 3,
        semanticLabel: 'Ofensiva de 3 semanas',
      ),
    );

    expect(
      tester.getSemantics(find.byType(GameBadge)),
      matchesSemantics(label: 'Ofensiva de 3 semanas'),
    );
  });
}
