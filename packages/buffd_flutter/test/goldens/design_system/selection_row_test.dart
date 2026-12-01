import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/selection_row.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'SelectionRow',
    fileName: 'selection_row',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final selected in [false, true])
          GoldenTestScenario(
            name: selected ? 'selected' : 'default',
            child: SizedBox(
              width: 345,
              child: SelectionRow(
                label: 'Jogando',
                description:
                    'Aparece no Início e conta para o status automático',
                selected: selected,
                onTap: () {},
              ),
            ),
          ),
        GoldenTestScenario(
          name: 'without description',
          child: SizedBox(
            width: 345,
            child: SelectionRow(
              label: 'Zerado',
              selected: false,
              onTap: () {},
            ),
          ),
        ),
      ],
    ),
  );
}
