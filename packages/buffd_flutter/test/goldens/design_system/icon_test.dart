import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  test('exposes the 27 icons of the Figma library', () {
    expect(AppIcons.all, hasLength(27));
  });

  themedGoldenTest(
    'Icon',
    fileName: 'icon',
    builder: () => GoldenTestGroup(
      columns: 9,
      children: [
        for (final MapEntry(key: name, value: icon) in AppIcons.all.entries)
          GoldenTestScenario(
            name: name,
            child: Builder(
              builder: (context) => Icon(
                icon,
                size: AppSizes.iconMd,
                color: context.tokens.colorTextPrimary,
              ),
            ),
          ),
      ],
    ),
  );
}
