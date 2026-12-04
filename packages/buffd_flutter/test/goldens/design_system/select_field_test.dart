import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/select_field.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'SelectField',
    fileName: 'select_field',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final open in [false, true])
          GoldenTestScenario(
            name: open ? 'open' : 'closed',
            child: SelectField(
              label: 'Coluna "Status"',
              value: 'Status',
              open: open,
              onTap: () {},
            ),
          ),
        GoldenTestScenario(
          name: 'disabled',
          child: const SelectField(
            label: 'Coluna "Hours"',
            value: 'Horas jogadas',
            onTap: null,
          ),
        ),
      ],
    ),
  );
}
