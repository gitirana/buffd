import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum ListRowTone { normal, danger }

class ListRow extends StatelessWidget {
  const ListRow({
    required this.label,
    this.description,
    this.icon,
    this.trailing,
    this.onTap,
    this.tone = ListRowTone.normal,
    super.key,
  });

  final String label;
  final String? description;
  final IconData? icon;
  final Widget? trailing;
  final VoidCallback? onTap;
  final ListRowTone tone;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final danger = tone == ListRowTone.danger;
    return MergeSemantics(
      child: Semantics(
        button: onTap != null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSizes.minTouchTarget,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.spacingMd,
              ),
              child: Row(
                spacing: AppSpacing.spacingMd,
                children: [
                  if (icon != null)
                    Icon(
                      icon,
                      size: AppSizes.iconSm,
                      color: danger
                          ? tokens.colorStatusDangerText
                          : tokens.colorTextSecondary,
                    ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.spacing2xs,
                      children: [
                        Text(
                          label,
                          style:
                              AppTypography.typographyBodyStrong(
                                tokens,
                              ).copyWith(
                                color: danger
                                    ? tokens.colorStatusDangerText
                                    : tokens.colorTextPrimary,
                              ),
                        ),
                        if (description != null)
                          Text(
                            description!,
                            style: AppTypography.typographyCaption(
                              tokens,
                            ).copyWith(color: tokens.colorTextSecondary),
                          ),
                      ],
                    ),
                  ),
                  ?trailing,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ListRowChevron extends StatelessWidget {
  const ListRowChevron({super.key});

  @override
  Widget build(BuildContext context) => Icon(
    AppIcons.chevronRight,
    size: AppSizes.iconSm,
    color: context.tokens.colorTextSecondary,
  );
}
