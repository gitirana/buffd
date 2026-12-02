import 'package:buffd_flutter/core/design_system/patterns/app_stepper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../components/component_harness.dart';

Widget _stepper({VoidCallback? onDecrement, VoidCallback? onIncrement}) =>
    SizedBox(
      width: 345,
      child: AppStepper(
        value: '2 h',
        decrementLabel: 'Menos',
        incrementLabel: 'Mais',
        onDecrement: onDecrement,
        onIncrement: onIncrement,
      ),
    );

void main() {
  testWidgets('calls decrement and increment by their labels', (tester) async {
    var value = 2;
    await pumpComponent(
      tester,
      _stepper(onDecrement: () => value--, onIncrement: () => value += 2),
    );

    await tester.tap(find.bySemanticsLabel('Menos'));
    await tester.tap(find.bySemanticsLabel('Mais'));

    expect(value, 3);
  });

  testWidgets('disables a step without callback', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpComponent(tester, _stepper());

    expect(
      tester.getSemantics(find.bySemanticsLabel('Menos')),
      matchesSemantics(label: 'Menos', isButton: true, hasEnabledState: true),
    );
    semantics.dispose();
  });
}
