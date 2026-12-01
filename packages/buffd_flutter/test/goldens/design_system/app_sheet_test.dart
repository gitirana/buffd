import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/app_sheet.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

const _sheetWidth = 393.0;
const _contentHeight = 160.0;

void main() {
  themedGoldenTest(
    'Sheet',
    fileName: 'app_sheet',
    builder: () => GoldenTestGroup(
      columns: 1,
      children: [
        GoldenTestScenario(
          name: 'sheet',
          child: const SizedBox(
            width: _sheetWidth,
            child: AppSheet(
              title: 'Mudar status',
              child: SizedBox(height: _contentHeight),
            ),
          ),
        ),
      ],
    ),
  );
}
