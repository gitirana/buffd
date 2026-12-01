import 'package:buffd_flutter/core/design_system/components/status_chip.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'component_harness.dart';

void main() {
  testWidgets('uses the tint of the status for background and text', (
    tester,
  ) async {
    await pumpComponent(
      tester,
      const StatusChip(status: GameStatus.beaten, label: 'Zerado'),
    );

    final box = tester.widget<Container>(find.byType(Container));
    final text = tester.widget<Text>(find.text('Zerado'));
    expect(
      (box.decoration! as BoxDecoration).color,
      AppTokens.gamer.colorTintSuccessBg,
    );
    expect(text.style!.color, AppTokens.gamer.colorTintSuccessText);
  });
}
