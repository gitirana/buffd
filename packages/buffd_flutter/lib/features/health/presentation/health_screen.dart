import 'dart:async';

import 'package:buffd_flutter/core/design_system/components/top_bar.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/empty_state.dart';
import 'package:buffd_flutter/core/design_system/patterns/skeleton.dart';
import 'package:buffd_flutter/core/design_system/theme/theme_preference.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:buffd_flutter/features/health/domain/server_health.dart';
import 'package:buffd_flutter/features/health/presentation/health_providers.dart';
import 'package:buffd_flutter/features/health/presentation/page_reload.dart';
import 'package:buffd_flutter/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HealthScreen extends ConsumerWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final health = ref.watch(serverHealthControllerProvider);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar.main(
              title: l10n.healthTitle,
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
                    child: _HealthContent(health: health),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleTheme(BuildContext context, WidgetRef ref) => unawaited(
    ref
        .read(themePreferenceControllerProvider.notifier)
        .toggle(MediaQuery.platformBrightnessOf(context)),
  );
}

class _HealthContent extends ConsumerWidget {
  const _HealthContent({required this.health});

  final ServerHealth health;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(serverHealthControllerProvider.notifier);
    return switch (health) {
      ServerHealthChecking() => const _CheckingView(),
      ServerHealthAvailable(:final serverVersion) => EmptyState(
        icon: AppIcons.check,
        title: l10n.healthAvailableTitle,
        description: l10n.healthAvailableDescription(serverVersion),
      ),
      ServerHealthUnavailable() => EmptyState(
        icon: AppIcons.x,
        title: l10n.healthUnavailableTitle,
        description: l10n.healthUnavailableDescription,
        actionLabel: l10n.healthRetry,
        onAction: () => unawaited(controller.retry()),
      ),
      ServerHealthIncompatible() => EmptyState(
        icon: AppIcons.link,
        title: l10n.healthIncompatibleTitle,
        description: l10n.healthIncompatibleDescription,
        actionLabel: l10n.healthReload,
        onAction: () {
          if (!reloadPage()) {
            unawaited(controller.retry());
          }
        },
      ),
    };
  }
}

class _CheckingView extends StatelessWidget {
  const _CheckingView();

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.spacingMd,
      children: [
        const Skeleton(shape: SkeletonShape.circle),
        const Skeleton(),
        const Skeleton(width: AppSizes.skeletonLineWideWidth),
        Semantics(
          liveRegion: true,
          child: Text(
            AppLocalizations.of(context).healthChecking,
            textAlign: TextAlign.center,
            style: AppTypography.typographyCaption(
              tokens,
            ).copyWith(color: tokens.colorTextSecondary),
          ),
        ),
      ],
    );
  }
}
