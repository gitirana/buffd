import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

enum GameBadgeType { xp, streak, coins }

class GameBadge extends StatelessWidget {
  const GameBadge({
    required this.type,
    required this.value,
    this.semanticLabel,
    super.key,
  });

  final GameBadgeType type;
  final int value;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final (background, foreground) = _colors(tokens);
    final locale = Localizations.maybeLocaleOf(context)?.toLanguageTag();
    return Semantics(
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spacingSm,
          vertical: AppSpacing.spacing2xs,
        ),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(tokens.radiusFull),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.spacingXs,
          children: [
            Icon(_icon, size: AppSizes.iconXs, color: foreground),
            Text(
              NumberFormat.decimalPattern(locale).format(value),
              maxLines: 1,
              style: AppTypography.typographyLabel(
                tokens,
              ).copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }

  IconData get _icon => switch (type) {
    GameBadgeType.xp => AppIcons.bolt,
    GameBadgeType.streak => AppIcons.flame,
    GameBadgeType.coins => AppIcons.coin,
  };

  (Color, Color) _colors(AppTokens tokens) => switch (type) {
    GameBadgeType.xp => (tokens.colorGameXp, tokens.colorGameOn),
    GameBadgeType.streak => (tokens.colorGameStreak, tokens.colorGameOn),
    GameBadgeType.coins => (
      tokens.colorSecondaryDefault,
      tokens.colorSecondaryOn,
    ),
  };
}
