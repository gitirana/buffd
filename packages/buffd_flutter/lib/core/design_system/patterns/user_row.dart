import 'package:buffd_flutter/core/design_system/components/app_avatar.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class UserRow extends StatelessWidget {
  const UserRow({
    required this.initials,
    required this.username,
    required this.meta,
    this.action,
    this.onTap,
    super.key,
  });

  final String initials;
  final String username;
  final String meta;
  final Widget? action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.spacingSm),
      child: Row(
        spacing: AppSpacing.spacingMd,
        children: [
          Expanded(
            child: MergeSemantics(
              child: Semantics(
                button: onTap != null,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onTap,
                  child: Row(
                    spacing: AppSpacing.spacingMd,
                    children: [
                      AppAvatar(initials: initials),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: AppSpacing.spacing2xs,
                          children: [
                            Text(
                              username,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.typographyBodyStrong(
                                tokens,
                              ).copyWith(color: tokens.colorTextPrimary),
                            ),
                            Text(
                              meta,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.typographyCaption(
                                tokens,
                              ).copyWith(color: tokens.colorTextSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}
