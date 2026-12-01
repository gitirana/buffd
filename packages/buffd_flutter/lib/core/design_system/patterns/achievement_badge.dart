import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum AchievementBadgeKind { icon, count, total }

class AchievementBadge extends StatelessWidget {
  const AchievementBadge.icon({this.semanticLabel, super.key})
    : kind = AchievementBadgeKind.icon,
      label = null;

  const AchievementBadge.count(
    String this.label, {
    this.semanticLabel,
    super.key,
  }) : kind = AchievementBadgeKind.count;

  const AchievementBadge.total(
    String this.label, {
    this.semanticLabel,
    super.key,
  }) : kind = AchievementBadgeKind.total;

  final AchievementBadgeKind kind;
  final String? label;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    excludeSemantics: semanticLabel != null,
    child: switch (kind) {
      AchievementBadgeKind.icon => const _MedalIcon(),
      AchievementBadgeKind.count => _Count(label!),
      AchievementBadgeKind.total => _Total(label!),
    },
  );
}

class _MedalIcon extends StatelessWidget {
  const _MedalIcon();

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      width: AppSizes.achievementIcon,
      height: AppSizes.achievementIcon,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tokens.colorTintXpBg,
        shape: BoxShape.circle,
        border: Border.all(color: tokens.colorGameXp),
      ),
      child: Icon(
        AppIcons.medal,
        size: AppSizes.iconXxs,
        color: tokens.colorTintXpText,
      ),
    );
  }
}

class _Count extends StatelessWidget {
  const _Count(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      constraints: const BoxConstraints(
        minWidth: AppSizes.achievementCount,
        minHeight: AppSizes.achievementCount,
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spacingXs),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tokens.colorBgSurfaceAlt,
        borderRadius: BorderRadius.circular(tokens.radiusFull),
      ),
      child: Text(
        label,
        maxLines: 1,
        style: AppTypography.typographyCaption(
          tokens,
        ).copyWith(color: tokens.colorTextSecondary),
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spacing2xs,
        AppSpacing.spacing2xs,
        AppSpacing.spacingMd,
        AppSpacing.spacing2xs,
      ),
      decoration: BoxDecoration(
        color: tokens.colorGameXp,
        borderRadius: BorderRadius.circular(tokens.radiusFull),
        border: Border.all(color: tokens.colorGameXp),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.spacingXs,
        children: [
          const _MedalIcon(),
          Text(
            label,
            maxLines: 1,
            style: AppTypography.typographyLabel(
              tokens,
            ).copyWith(color: tokens.colorGameOn),
          ),
        ],
      ),
    );
  }
}
