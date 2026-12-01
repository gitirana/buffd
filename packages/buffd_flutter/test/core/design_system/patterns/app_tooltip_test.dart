import 'package:buffd_flutter/core/design_system/patterns/app_tooltip.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../components/component_harness.dart';

const _target = SizedBox(width: 48, height: 48);

void main() {
  testWidgets('shows the title and the text on long press', (tester) async {
    await pumpComponent(
      tester,
      const AppTooltip(
        title: 'XP',
        message: 'Pontos de experiência',
        child: _target,
      ),
    );

    await tester.longPress(find.byType(AppTooltip));
    await tester.pump();

    expect(
      find.textContaining('Pontos de experiência', findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('waits 300 ms on hover', (tester) async {
    await pumpComponent(
      tester,
      const AppTooltip(message: 'Pontos de experiência', child: _target),
    );

    expect(
      tester.widget<Tooltip>(find.byType(Tooltip)).waitDuration,
      const Duration(milliseconds: 300),
    );
  });
}
