import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/empty_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../components/component_harness.dart';

void main() {
  testWidgets('hides the action without a label', (tester) async {
    await pumpComponent(
      tester,
      const EmptyState(title: 'Tudo certo', description: 'Servidor no ar'),
    );

    expect(find.byType(AppButton), findsNothing);
    expect(find.byIcon(AppIcons.gamepad), findsOneWidget);
  });

  testWidgets('uses the given icon and calls the action', (tester) async {
    var taps = 0;
    await pumpComponent(
      tester,
      EmptyState(
        title: 'Sem conexão',
        description: 'Tente de novo',
        icon: AppIcons.x,
        actionLabel: 'Tentar de novo',
        onAction: () => taps++,
      ),
    );

    await tester.tap(find.text('Tentar de novo'));

    expect(find.byIcon(AppIcons.x), findsOneWidget);
    expect(taps, 1);
  });
}
