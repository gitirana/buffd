import 'package:buffd_flutter/core/design_system/components/app_avatar.dart';
import 'package:buffd_flutter/core/design_system/components/rating_stars.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class ActivityItem extends StatelessWidget {
  const ActivityItem({
    required this.avatarInitials,
    required this.action,
    required this.time,
    required this.likes,
    required this.comments,
    this.game,
    this.rating,
    this.ratingLabel,
    this.review,
    this.likesLabel,
    this.commentsLabel,
    super.key,
  });

  final String avatarInitials;
  final String action;
  final String time;
  final String likes;
  final String comments;
  final String? game;
  final double? rating;
  final String? ratingLabel;
  final String? review;
  final String? likesLabel;
  final String? commentsLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final body = AppTypography.typographyBodyDefault(tokens);
    return Semantics(
      container: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.spacingSm,
        children: [
          Row(
            spacing: AppSpacing.spacingSm,
            children: [
              AppAvatar(initials: avatarInitials, size: AppAvatarSize.small),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: action),
                      if (game != null)
                        TextSpan(
                          text: ' $game',
                          style: AppTypography.typographyBodyStrong(
                            tokens,
                          ).copyWith(color: tokens.colorTextPrimary),
                        ),
                    ],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: body.copyWith(color: tokens.colorTextSecondary),
                ),
              ),
              Text(
                time,
                style: AppTypography.typographyCaption(
                  tokens,
                ).copyWith(color: tokens.colorTextSecondary),
              ),
            ],
          ),
          if (rating != null)
            RatingStars(
              value: rating!,
              showValue: false,
              semanticLabel: ratingLabel,
            ),
          if (review != null)
            Text(review!, style: body.copyWith(color: tokens.colorTextPrimary)),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.spacingLg,
            children: [
              _Reaction(icon: AppIcons.heart, count: likes, label: likesLabel),
              _Reaction(
                icon: AppIcons.message,
                count: comments,
                label: commentsLabel,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Reaction extends StatelessWidget {
  const _Reaction({required this.icon, required this.count, this.label});

  final IconData icon;
  final String count;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label,
      excludeSemantics: label != null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.spacingXs,
        children: [
          Icon(icon, size: AppSizes.iconXs, color: tokens.colorTextSecondary),
          Text(
            count,
            style: AppTypography.typographyLabel(
              tokens,
            ).copyWith(color: tokens.colorTextSecondary),
          ),
        ],
      ),
    );
  }
}
