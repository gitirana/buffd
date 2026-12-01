import 'package:buffd_flutter/core/design_system/components/game_cover.dart';
import 'package:buffd_flutter/core/design_system/components/status_chip.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum GameCardLayout { horizontal, vertical }

class GameCard extends StatelessWidget {
  const GameCard({
    required this.title,
    required this.meta,
    this.layout = GameCardLayout.horizontal,
    this.coverUrl,
    this.status,
    this.platform,
    this.onTap,
    super.key,
  });

  static const Set<GameStatus> _platformStatuses = {
    GameStatus.beaten,
    GameStatus.completed,
  };

  final String title;
  final String meta;
  final GameCardLayout layout;
  final String? coverUrl;
  final StatusChip? status;
  final String? platform;
  final VoidCallback? onTap;

  bool get _showsPlatform =>
      platform != null && _platformStatuses.contains(status?.status);

  @override
  Widget build(BuildContext context) {
    final details = _Details(
      title: title,
      meta: meta,
      status: status,
      platform: _showsPlatform ? platform : null,
    );
    final content = layout == GameCardLayout.horizontal
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.spacingMd,
            children: [
              GameCover(url: coverUrl, size: GameCoverSize.small),
              Expanded(child: details),
            ],
          )
        : SizedBox(
            width: AppSizes.coverLargeWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.spacingMd,
              children: [
                GameCover(url: coverUrl, size: GameCoverSize.large),
                details,
              ],
            ),
          );
    return Semantics(
      button: onTap != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: content,
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({
    required this.title,
    required this.meta,
    this.status,
    this.platform,
  });

  final String title;
  final String meta;
  final StatusChip? status;
  final String? platform;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final hasBadges = status != null || platform != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.typographyBodyStrong(
            tokens,
          ).copyWith(color: tokens.colorTextPrimary),
        ),
        const SizedBox(height: AppSpacing.spacingXs),
        Text(
          meta,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.typographyCaption(
            tokens,
          ).copyWith(color: tokens.colorTextSecondary),
        ),
        if (hasBadges) ...[
          const SizedBox(height: AppSpacing.spacingSm),
          Wrap(
            spacing: AppSpacing.spacingXs,
            runSpacing: AppSpacing.spacingXs,
            children: [
              ?status,
              if (platform != null)
                StatusChip(status: GameStatus.beaten, label: platform!),
            ],
          ),
        ],
      ],
    );
  }
}
