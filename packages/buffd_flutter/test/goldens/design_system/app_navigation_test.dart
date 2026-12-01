import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/app_navigation.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

const _inlineWidth = 208.0;
const _bottomWidth = 393.0;
const _sideHeight = 480.0;

const _destinations = [
  NavDestination(icon: AppIcons.home, label: 'Início'),
  NavDestination(icon: AppIcons.search, label: 'Buscar'),
  NavDestination(icon: AppIcons.library, label: 'Biblioteca'),
  NavDestination(icon: AppIcons.trophy, label: 'Progresso'),
  NavDestination(icon: AppIcons.user, label: 'Perfil'),
];

void main() {
  themedGoldenTest(
    'NavItem',
    fileName: 'nav_item',
    builder: () => GoldenTestGroup(
      columns: 4,
      children: [
        for (final layout in NavItemLayout.values)
          for (final state in NavItemState.values)
            GoldenTestScenario(
              name: '${layout.name} ${state.name}',
              child: SizedBox(
                width: layout == NavItemLayout.inline ? _inlineWidth : null,
                child: NavItem(
                  icon: AppIcons.home,
                  label: 'Início',
                  layout: layout,
                  state: state,
                ),
              ),
            ),
      ],
    ),
  );

  themedGoldenTest(
    'Navigation bars',
    fileName: 'app_navigation',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'side navigation',
          child: SizedBox(
            height: _sideHeight,
            child: AppSideNavigation(
              destinations: _destinations,
              currentIndex: 0,
              header: const Icon(AppIcons.gamepad),
              footer: const NavItem(
                icon: AppIcons.settings,
                label: 'Configurações',
                layout: NavItemLayout.inline,
              ),
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'bottom navigation',
          child: const SizedBox(
            width: _bottomWidth,
            child: AppBottomNavigation(
              destinations: _destinations,
              currentIndex: 0,
            ),
          ),
        ),
      ],
    ),
  );
}
