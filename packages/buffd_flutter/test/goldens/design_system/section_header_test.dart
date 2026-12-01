import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/section_header.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'SectionHeader',
    fileName: 'section_header',
    builder: () => GoldenTestGroup(
      children: [
        GoldenTestScenario(
          name: 'with action',
          child: SizedBox(
            width: 345,
            child: SectionHeader(
              title: 'Reviews dos amigos',
              actionLabel: 'Ver tudo',
              onAction: () {},
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'without action',
          child: const SizedBox(
            width: 345,
            child: SectionHeader(title: 'Reviews dos amigos'),
          ),
        ),
      ],
    ),
  );
}
