import 'package:buffd_flutter/core/design_system/patterns/achievement_badge.dart';
import 'package:buffd_flutter/core/design_system/patterns/now_playing_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../components/component_harness.dart';

Widget _card({
  VoidCallback? onLog,
  VoidCallback? onBeaten,
  String? achievements,
}) => SizedBox(
  width: 345,
  child: NowPlayingCard(
    label: 'Jogando agora',
    title: 'Ecos de Vidro',
    meta: 'PC · 18 h jogadas',
    progress: 0.62,
    progressLabel: '62% da campanha',
    logLabel: 'Registrar sessão',
    onLog: onLog,
    beatenLabel: 'Zerei',
    onBeaten: onBeaten,
    achievements: achievements,
  ),
);

void main() {
  testWidgets('shows the achievements badge only when given', (tester) async {
    await pumpComponent(tester, _card());
    expect(find.byType(AchievementBadge), findsNothing);

    await pumpComponent(tester, _card(achievements: '+12'));
    expect(find.text('+12'), findsOneWidget);
  });

  testWidgets('calls the log and beaten actions', (tester) async {
    var logs = 0;
    var beaten = 0;
    await pumpComponent(
      tester,
      _card(onLog: () => logs++, onBeaten: () => beaten++),
    );

    await tester.tap(find.text('Registrar sessão'));
    await tester.tap(find.text('Zerei'));

    expect((logs, beaten), (1, 1));
  });
}
