import 'package:buffd_flutter/core/design_system/components/app_toast.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'component_harness.dart';

void main() {
  testWidgets('shows the amount only in the XP toast', (tester) async {
    await pumpComponent(
      tester,
      const AppToast(
        type: AppToastType.xp,
        message: 'Sessão registrada',
        amount: '+10 XP',
      ),
    );
    expect(find.text('+10 XP'), findsOneWidget);
    expect(find.byIcon(AppIcons.bolt), findsOneWidget);

    await pumpComponent(
      tester,
      const AppToast(
        type: AppToastType.success,
        message: 'Sessão registrada',
        amount: '+10 XP',
      ),
    );
    expect(find.text('+10 XP'), findsNothing);
    expect(find.byIcon(AppIcons.check), findsOneWidget);
  });

  testWidgets('show displays the toast and runs the action once', (
    tester,
  ) async {
    var undone = 0;
    await pumpComponent(
      tester,
      Builder(
        builder: (context) => GestureDetector(
          onTap: () => AppToast.show(
            context,
            type: AppToastType.info,
            message: 'Jogo removido',
            actionLabel: 'Desfazer',
            onAction: () => undone++,
          ),
          child: const Text('abrir'),
        ),
      ),
    );

    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    expect(find.text('Jogo removido'), findsOneWidget);

    await tester.tap(find.text('Desfazer'));
    await tester.pumpAndSettle();
    expect(undone, 1);
    expect(find.text('Jogo removido'), findsNothing);
  });

  testWidgets('is announced as a live region', (tester) async {
    await pumpComponent(
      tester,
      const AppToast(type: AppToastType.error, message: 'Não deu certo'),
    );

    expect(
      tester.getSemantics(find.byType(AppToast)),
      matchesSemantics(label: 'Não deu certo', isLiveRegion: true),
    );
  });
}
