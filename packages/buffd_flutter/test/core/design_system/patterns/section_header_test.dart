import 'package:buffd_flutter/core/design_system/patterns/section_header.dart';
import 'package:flutter_test/flutter_test.dart';

import '../components/component_harness.dart';

void main() {
  testWidgets('hides the action without a label', (tester) async {
    await pumpComponent(tester, const SectionHeader(title: 'Amigos'));

    expect(find.text('Amigos'), findsOneWidget);
    expect(find.text('Ver tudo'), findsNothing);
  });

  testWidgets('calls onAction', (tester) async {
    var taps = 0;
    await pumpComponent(
      tester,
      SectionHeader(
        title: 'Amigos',
        actionLabel: 'Ver tudo',
        onAction: () => taps++,
      ),
    );

    await tester.tap(find.text('Ver tudo'));

    expect(taps, 1);
  });
}
