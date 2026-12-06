import 'dart:async';

import 'package:buffd_flutter/core/design_system/components/top_bar.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/empty_state.dart';
import 'package:buffd_flutter/core/design_system/theme/theme_preference.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          AppTopBar.main(
            title: l10n.homeTitle,
            showNotifications: false,
            showAvatar: false,
            themeToggleLabel: l10n.themeToggleLabel,
            onThemeToggle: () => _toggleTheme(context, ref),
          ),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.emptyStateMaxWidth,
                  ),
                  child: EmptyState(
                    title: l10n.homeEmptyTitle,
                    description: l10n.homeEmptyDescription,
                    actionLabel: l10n.homeEmptyAction,
                    actionIcon: AppIcons.search,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleTheme(BuildContext context, WidgetRef ref) => unawaited(
    ref
        .read(themePreferenceControllerProvider.notifier)
        .toggle(MediaQuery.platformBrightnessOf(context)),
  );
}
