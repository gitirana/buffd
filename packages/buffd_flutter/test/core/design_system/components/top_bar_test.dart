import 'package:buffd_flutter/core/design_system/components/app_avatar.dart';
import 'package:buffd_flutter/core/design_system/components/top_bar.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:flutter_test/flutter_test.dart';

import 'component_harness.dart';

void main() {
  testWidgets('shows the moon in Gamer and the sun in Cozy', (tester) async {
    await pumpComponent(tester, const AppTopBar.main(title: 'Buffd'));
    expect(find.byIcon(AppIcons.moon), findsOneWidget);
    expect(find.byIcon(AppIcons.sun), findsNothing);

    await pumpComponent(
      tester,
      const AppTopBar.main(title: 'Buffd'),
      tokens: AppTokens.cozy,
    );
    expect(find.byIcon(AppIcons.sun), findsOneWidget);
    expect(find.byIcon(AppIcons.moon), findsNothing);
  });

  testWidgets('calls onThemeToggle from the theme button', (tester) async {
    var toggles = 0;
    await pumpComponent(
      tester,
      AppTopBar.main(
        title: 'Buffd',
        onThemeToggle: () => toggles++,
        themeToggleLabel: 'Trocar tema',
      ),
    );

    await tester.tap(find.bySemanticsLabel('Trocar tema'));

    expect(toggles, 1);
  });

  testWidgets('shows notifications and avatar by default', (tester) async {
    await pumpComponent(tester, const AppTopBar.main(title: 'Buffd'));

    expect(find.byIcon(AppIcons.bell), findsOneWidget);
    expect(find.byType(AppAvatar), findsOneWidget);
  });

  testWidgets('hides each action with its flag', (tester) async {
    await pumpComponent(
      tester,
      const AppTopBar.main(
        title: 'Buffd',
        showThemeToggle: false,
        showNotifications: false,
        showAvatar: false,
      ),
    );

    expect(find.byIcon(AppIcons.moon), findsNothing);
    expect(find.byIcon(AppIcons.bell), findsNothing);
    expect(find.byType(AppAvatar), findsNothing);
  });

  testWidgets('back kind shows back and more options', (tester) async {
    var backs = 0;
    await pumpComponent(
      tester,
      AppTopBar.back(
        title: 'Hades',
        onBack: () => backs++,
        backLabel: 'Voltar',
      ),
    );

    await tester.tap(find.bySemanticsLabel('Voltar'));

    expect(backs, 1);
    expect(find.byIcon(AppIcons.dots), findsOneWidget);
    expect(
      const AppTopBar.back(title: 'Hades').preferredSize.height,
      lessThan(const AppTopBar.main(title: 'Buffd').preferredSize.height),
    );
  });
}
