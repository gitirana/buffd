import 'dart:async';

import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/theme/app_theme.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:material_ui/material_ui.dart';

void themedGoldenTest(
  String description, {
  required String fileName,
  required Widget Function() builder,
}) {
  for (final tokens in AppTokens.values) {
    unawaited(
      goldenTest(
        '$description in ${tokens.name}',
        fileName: '${fileName}_${tokens.name.toLowerCase()}',
        builder: () => Theme(
          data: buildAppTheme(tokens),
          child: ColoredBox(color: tokens.colorBgCanvas, child: builder()),
        ),
      ),
    );
  }
}
