import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'component_harness.dart';

AppButtonState _state(WidgetTester tester) =>
    tester.widget<AppButtonView>(find.byType(AppButtonView)).state;

double _scale(WidgetTester tester) =>
    tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale;

void main() {
  testWidgets('calls onPressed when tapped', (tester) async {
    var taps = 0;
    await pumpComponent(
      tester,
      AppButton(label: 'Registrar jogo', onPressed: () => taps++),
    );

    await tester.tap(find.byType(AppButton));

    expect(taps, 1);
  });

  testWidgets('is a disabled button without onPressed', (tester) async {
    await pumpComponent(
      tester,
      const AppButton(label: 'Registrar jogo', onPressed: null),
    );

    expect(_state(tester), AppButtonState.disabled);
    expect(
      tester.getSemantics(find.byType(AppButton)),
      matchesSemantics(
        isButton: true,
        hasEnabledState: true,
        label: 'Registrar jogo',
      ),
    );
  });

  testWidgets('shows the pressed state and scales down while pressed', (
    tester,
  ) async {
    await pumpComponent(
      tester,
      AppButton(label: 'Registrar jogo', onPressed: () {}),
    );

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(AppButton)),
    );
    await tester.pump();

    expect(_state(tester), AppButtonState.pressed);
    expect(_scale(tester), 0.96);

    await gesture.up();
    await tester.pumpAndSettle();

    expect(_state(tester), AppButtonState.normal);
    expect(_scale(tester), 1);
  });

  testWidgets('keeps the scale when animations are disabled', (tester) async {
    await pumpComponent(
      tester,
      AppButton(label: 'Registrar jogo', onPressed: () {}),
      disableAnimations: true,
    );

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(AppButton)),
    );
    await tester.pump();

    expect(_state(tester), AppButtonState.pressed);
    expect(_scale(tester), 1);

    await gesture.up();
  });
}
