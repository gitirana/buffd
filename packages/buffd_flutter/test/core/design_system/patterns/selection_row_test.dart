import 'package:buffd_flutter/core/design_system/patterns/selection_row.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../components/component_harness.dart';

void main() {
  testWidgets('calls onTap', (tester) async {
    var taps = 0;
    await pumpComponent(
      tester,
      SizedBox(
        width: 345,
        child: SelectionRow(
          label: 'Jogando',
          selected: false,
          onTap: () => taps++,
        ),
      ),
    );

    await tester.tap(find.text('Jogando'));

    expect(taps, 1);
  });

  testWidgets('exposes the checked state in an exclusive group', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpComponent(
      tester,
      SizedBox(
        width: 345,
        child: SelectionRow(
          label: 'Jogando',
          description: 'Aparece no Início',
          selected: true,
          onTap: () {},
        ),
      ),
    );

    expect(
      tester.getSemantics(find.byType(SelectionRow)),
      matchesSemantics(
        label: 'Jogando\nAparece no Início',
        hasCheckedState: true,
        isChecked: true,
        isInMutuallyExclusiveGroup: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    semantics.dispose();
  });
}
