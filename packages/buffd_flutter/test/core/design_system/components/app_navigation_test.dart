import 'package:buffd_flutter/core/design_system/components/app_navigation.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'component_harness.dart';

const _destinations = [
  NavDestination(icon: AppIcons.home, label: 'Início'),
  NavDestination(icon: AppIcons.search, label: 'Buscar'),
];

NavItemState _stateOf(WidgetTester tester, String label) =>
    tester.widget<NavItem>(find.widgetWithText(NavItem, label)).state;

void main() {
  testWidgets('marks only the current destination as active', (tester) async {
    await pumpComponent(
      tester,
      const AppBottomNavigation(destinations: _destinations, currentIndex: 1),
    );

    expect(_stateOf(tester, 'Início'), NavItemState.inactive);
    expect(_stateOf(tester, 'Buscar'), NavItemState.active);
  });

  testWidgets('reports the tapped destination index', (tester) async {
    final selected = <int>[];
    await pumpComponent(
      tester,
      SizedBox(
        height: 400,
        child: AppSideNavigation(
          destinations: _destinations,
          currentIndex: 0,
          onSelected: selected.add,
        ),
      ),
    );

    await tester.tap(find.text('Buscar'));

    expect(selected, [1]);
  });

  testWidgets('announces the active item as selected', (tester) async {
    await pumpComponent(
      tester,
      const NavItem(
        icon: AppIcons.home,
        label: 'Início',
        state: NavItemState.active,
      ),
    );

    expect(
      tester.getSemantics(find.byType(NavItem)),
      matchesSemantics(
        label: 'Início',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
      ),
    );
  });

  testWidgets('keeps the minimum touch area', (tester) async {
    await pumpComponent(
      tester,
      const NavItem(icon: AppIcons.home, label: 'Início'),
    );

    final size = tester.getSize(find.byType(NavItem));
    expect(size.height, greaterThanOrEqualTo(48));
    expect(size.width, greaterThanOrEqualTo(48));
  });
}
