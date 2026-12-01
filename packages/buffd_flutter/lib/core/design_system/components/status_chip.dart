import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum GameStatus { wantToPlay, playing, beaten, completed, paused, abandoned }

class StatusChip extends StatelessWidget {
  const StatusChip({required this.status, required this.label, super.key});

  final GameStatus status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final (background, foreground) = _tint(tokens);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spacingMd,
        vertical: AppSpacing.spacingXs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(tokens.radiusFull),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTypography.typographyLabel(
          tokens,
        ).copyWith(color: foreground),
      ),
    );
  }

  (Color, Color) _tint(AppTokens tokens) => switch (status) {
    GameStatus.wantToPlay => (
      tokens.colorTintPrimaryBg,
      tokens.colorTintPrimaryText,
    ),
    GameStatus.playing => (
      tokens.colorTintSecondaryBg,
      tokens.colorTintSecondaryText,
    ),
    GameStatus.beaten => (
      tokens.colorTintSuccessBg,
      tokens.colorTintSuccessText,
    ),
    GameStatus.completed => (tokens.colorTintXpBg, tokens.colorTintXpText),
    GameStatus.paused => (
      tokens.colorTintWarningBg,
      tokens.colorTintWarningText,
    ),
    GameStatus.abandoned => (
      tokens.colorTintDangerBg,
      tokens.colorTintDangerText,
    ),
  };
}
