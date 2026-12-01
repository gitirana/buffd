import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/achievement_badge.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../components/component_harness.dart';

void main() {
  testWidgets('shows only the medal in the icon kind', (tester) async {
    await pumpComponent(tester, const AchievementBadge.icon());

    expect(find.byIcon(AppIcons.medal), findsOneWidget);
    expect(find.byType(Text), findsNothing);
  });

  testWidgets('shows the counter without the medal in the count kind', (
    tester,
  ) async {
    await pumpComponent(tester, const AchievementBadge.count('+12'));

    expect(find.text('+12'), findsOneWidget);
    expect(find.byIcon(AppIcons.medal), findsNothing);
  });

  testWidgets('shows the medal and the amount in the total kind', (
    tester,
  ) async {
    await pumpComponent(tester, const AchievementBadge.total('+12'));

    expect(find.text('+12'), findsOneWidget);
    expect(find.byIcon(AppIcons.medal), findsOneWidget);
  });
}
