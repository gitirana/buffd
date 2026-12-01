import 'package:buffd_flutter/core/design_system/components/app_navigation.dart';
import 'package:buffd_flutter/core/design_system/components/top_bar.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

const List<NavDestination> _destinations = [
  NavDestination(icon: AppIcons.home, label: 'Início'),
  NavDestination(icon: AppIcons.search, label: 'Buscar'),
  NavDestination(icon: AppIcons.library, label: 'Biblioteca'),
  NavDestination(icon: AppIcons.trophy, label: 'Progresso'),
  NavDestination(icon: AppIcons.user, label: 'Perfil'),
];

class _Navigation extends StatefulWidget {
  const _Navigation({required this.builder});

  final Widget Function(int index, ValueChanged<int> onSelected) builder;

  @override
  State<_Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<_Navigation> {
  int _index = 0;

  @override
  Widget build(BuildContext context) =>
      widget.builder(_index, (index) => setState(() => _index = index));
}

@UseCase(
  name: 'Layouts e estados',
  type: NavItem,
  path: componentsPath,
  designLink: '${figmaNode}2006-30',
)
Widget navItems(BuildContext context) => CatalogFrame(
  child: CatalogColumn(
    children: [
      for (final layout in NavItemLayout.values)
        CatalogRow(
          children: [
            for (final state in NavItemState.values)
              SizedBox(
                width: layout == NavItemLayout.inline ? mobileWidth / 2 : null,
                child: NavItem(
                  icon: AppIcons.home,
                  label: 'Início',
                  layout: layout,
                  state: state,
                ),
              ),
          ],
        ),
    ],
  ),
);

@UseCase(
  name: 'Celular',
  type: AppBottomNavigation,
  path: componentsPath,
  designLink: '${figmaNode}2006-34',
)
Widget bottomNavigation(BuildContext context) => Align(
  alignment: Alignment.bottomCenter,
  child: SizedBox(
    width: mobileWidth,
    child: _Navigation(
      builder: (index, onSelected) => AppBottomNavigation(
        destinations: _destinations,
        currentIndex: index,
        onSelected: onSelected,
      ),
    ),
  ),
);

@UseCase(
  name: 'Web',
  type: AppSideNavigation,
  path: componentsPath,
  designLink: '${figmaNode}2006-84',
)
Widget sideNavigation(BuildContext context) => Align(
  alignment: Alignment.centerLeft,
  child: _Navigation(
    builder: (index, onSelected) => AppSideNavigation(
      destinations: _destinations,
      currentIndex: index,
      onSelected: onSelected,
      header: const Text('Buffd'),
    ),
  ),
);

@UseCase(
  name: 'Main',
  type: AppTopBar,
  path: componentsPath,
  designLink: '${figmaNode}2006-161',
)
Widget mainTopBar(BuildContext context) => CatalogFrame(
  child: SizedBox(
    width: mobileWidth,
    child: AppTopBar.main(
      title: context.knobs.string(
        label: 'Título',
        initialValue: 'Sua jogatina',
      ),
      showThemeToggle: context.knobs.boolean(
        label: 'Mostrar trocar tema',
        initialValue: true,
      ),
      showNotifications: context.knobs.boolean(
        label: 'Mostrar notificações',
        initialValue: true,
      ),
      showAvatar: context.knobs.boolean(
        label: 'Mostrar avatar',
        initialValue: true,
      ),
      avatarInitials: 'LM',
      onThemeToggle: () {},
      onNotifications: () {},
      onAvatar: () {},
    ),
  ),
);

@UseCase(
  name: 'Back',
  type: AppTopBar,
  path: componentsPath,
  designLink: '${figmaNode}2006-161',
)
Widget backTopBar(BuildContext context) => CatalogFrame(
  child: SizedBox(
    width: mobileWidth,
    child: AppTopBar.back(
      title: context.knobs.string(
        label: 'Título',
        initialValue: 'Sua jogatina',
      ),
      onBack: () {},
      onMore: () {},
    ),
  ),
);
