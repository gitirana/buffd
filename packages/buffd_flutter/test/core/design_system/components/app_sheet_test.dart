import 'package:buffd_flutter/core/design_system/components/app_sheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'component_harness.dart';

void main() {
  testWidgets('show opens the sheet and the close button dismisses it', (
    tester,
  ) async {
    await pumpComponent(
      tester,
      Builder(
        builder: (context) => GestureDetector(
          onTap: () => AppSheet.show<void>(
            context,
            title: 'Mudar status',
            closeLabel: 'Fechar',
            child: const Text('Conteúdo da folha'),
          ),
          child: const Text('abrir'),
        ),
      ),
    );

    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    expect(find.text('Mudar status'), findsOneWidget);
    expect(find.text('Conteúdo da folha'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Fechar'));
    await tester.pumpAndSettle();
    expect(find.text('Mudar status'), findsNothing);
  });

  testWidgets('gives the close button the minimum touch area', (tester) async {
    await pumpComponent(
      tester,
      AppSheet(
        title: 'Mudar status',
        closeLabel: 'Fechar',
        onClose: () {},
        child: const SizedBox.shrink(),
      ),
    );

    final close = tester.getSize(find.bySemanticsLabel('Fechar'));
    expect(close.width, greaterThanOrEqualTo(48));
    expect(close.height, greaterThanOrEqualTo(48));
  });
}
