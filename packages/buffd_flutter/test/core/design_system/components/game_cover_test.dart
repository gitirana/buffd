import 'package:buffd_flutter/core/design_system/components/game_cover.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'component_harness.dart';

void main() {
  testWidgets('keeps the 3:4 size of each variant', (tester) async {
    const sizes = {
      GameCoverSize.small: Size(48, 64),
      GameCoverSize.medium: Size(96, 128),
      GameCoverSize.large: Size(160, 213),
    };
    for (final entry in sizes.entries) {
      await pumpComponent(tester, GameCover(size: entry.key));
      expect(tester.getSize(find.byType(GameCover)), entry.value);
    }
  });

  testWidgets('shows the gamepad placeholder without a url', (tester) async {
    await pumpComponent(
      tester,
      const GameCover(semanticLabel: 'Capa de Ecos de Vidro'),
    );

    expect(find.byIcon(AppIcons.gamepad), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(GameCover)),
      matchesSemantics(isImage: true, label: 'Capa de Ecos de Vidro'),
    );
  });
}
