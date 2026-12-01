import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/components/app_progress_bar.dart';
import 'package:buffd_flutter/core/design_system/components/game_cover.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/achievement_badge.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class NowPlayingCard extends StatelessWidget {
  const NowPlayingCard({
    required this.label,
    required this.title,
    required this.meta,
    required this.progress,
    required this.progressLabel,
    required this.logLabel,
    required this.onLog,
    required this.beatenLabel,
    required this.onBeaten,
    this.coverUrl,
    this.achievements,
    this.achievementsLabel,
    super.key,
  });

  final String label;
  final String title;
  final String meta;
  final double progress;
  final String progressLabel;
  final String logLabel;
  final VoidCallback? onLog;
  final String beatenLabel;
  final VoidCallback? onBeaten;
  final String? coverUrl;
  final String? achievements;
  final String? achievementsLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final caption = AppTypography.typographyCaption(
      tokens,
    ).copyWith(color: tokens.colorTextSecondary);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.spacingLg),
      decoration: BoxDecoration(
        color: tokens.colorBgSurface,
        borderRadius: BorderRadius.circular(tokens.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.spacingMd,
        children: [
          Text(label, style: caption),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.spacingMd,
            children: [
              GameCover(url: coverUrl, size: GameCoverSize.small),
              Expanded(child: _details(tokens, caption)),
            ],
          ),
          Row(
            spacing: AppSpacing.spacingSm,
            children: [
              Expanded(
                child: AppButton(
                  label: logLabel,
                  icon: AppIcons.plus,
                  size: AppButtonSize.small,
                  onPressed: onLog,
                ),
              ),
              AppButton(
                label: beatenLabel,
                icon: AppIcons.check,
                variant: AppButtonVariant.ghost,
                onPressed: onBeaten,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _details(AppTokens tokens, TextStyle caption) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.spacingXs,
    children: [
      Row(
        spacing: AppSpacing.spacingXs,
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.typographyBodyStrong(
                tokens,
              ).copyWith(color: tokens.colorTextPrimary),
            ),
          ),
          if (achievements != null)
            AchievementBadge.total(
              achievements!,
              semanticLabel: achievementsLabel,
            ),
        ],
      ),
      Text(meta, style: caption),
      AppProgressBar(value: progress, semanticLabel: progressLabel),
      ExcludeSemantics(child: Text(progressLabel, style: caption)),
    ],
  );
}
