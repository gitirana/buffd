import 'package:buffd_flutter/core/design_system/patterns/app_filter_chip.dart';
import 'package:flutter_test/flutter_test.dart';

import '../components/component_harness.dart';

void main() {
  testWidgets('reports the opposite selection', (tester) async {
    bool? selected;
    await pumpComponent(
      tester,
      AppFilterChip(
        label: 'PC',
        selected: true,
        onSelected: (value) => selected = value,
      ),
    );

    await tester.tap(find.text('PC'));

    expect(selected, isFalse);
  });

  testWidgets('exposes the selected state', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpComponent(
      tester,
      AppFilterChip(label: 'PC', selected: true, onSelected: (_) {}),
    );

    expect(
      tester.getSemantics(find.byType(AppFilterChip)),
      matchesSemantics(
        label: 'PC',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    semantics.dispose();
  });
}
