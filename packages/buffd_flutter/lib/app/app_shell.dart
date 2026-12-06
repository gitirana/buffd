import 'package:buffd_flutter/core/design_system/components/app_navigation.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/features/home/home.dart';
import 'package:buffd_flutter/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppShell extends StatelessWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: child,
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 0,
        onSelected: (index) => _open(context, index),
        destinations: [
          NavDestination(icon: AppIcons.home, label: l10n.navHome),
          NavDestination(icon: AppIcons.search, label: l10n.navSearch),
          NavDestination(icon: AppIcons.library, label: l10n.navLibrary),
          NavDestination(icon: AppIcons.trophy, label: l10n.navProgress),
          NavDestination(icon: AppIcons.user, label: l10n.navProfile),
        ],
      ),
    );
  }

  void _open(BuildContext context, int index) {
    if (index == 0) context.go(homePath);
  }
}
