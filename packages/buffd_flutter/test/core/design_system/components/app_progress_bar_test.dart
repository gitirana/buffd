import 'package:buffd_flutter/core/design_system/components/app_progress_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'component_harness.dart';

void main() {
  testWidgets('announces the progress as a percentage', (tester) async {
    await pumpComponentInPortuguese(
      tester,
      const SizedBox(
        width: 200,
        child: AppProgressBar(value: 0.62, semanticLabel: 'Meta semanal'),
      ),
    );

    expect(
      tester.getSemantics(find.byType(AppProgressBar)),
      matchesSemantics(label: 'Meta semanal', value: '62%'),
    );
  });

  testWidgets('fills the bar in proportion to the value', (tester) async {
    await pumpComponent(
      tester,
      const SizedBox(width: 200, child: AppProgressBar(value: 0.25)),
    );

    final fill = find.descendant(
      of: find.byType(FractionallySizedBox),
      matching: find.byType(DecoratedBox),
    );
    expect(tester.getSize(fill).width, 50);
  });

  testWidgets('clamps values outside zero to one', (tester) async {
    await pumpComponent(
      tester,
      const SizedBox(width: 200, child: AppProgressBar(value: 1.4)),
    );

    expect(
      tester
          .widget<FractionallySizedBox>(find.byType(FractionallySizedBox))
          .widthFactor,
      1,
    );
  });
}
