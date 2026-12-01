import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    required this.description,
    this.icon = AppIcons.gamepad,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
    super.key,
  });

  final String title;
  final String description;
  final IconData icon;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.spacingXl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.spacingMd,
        children: [
          Container(
            width: AppSizes.emptyStateIcon,
            height: AppSizes.emptyStateIcon,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: tokens.colorPrimarySubtle,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: AppSizes.emptyStateGlyph,
              color: tokens.colorPrimaryText,
            ),
          ),
          Semantics(
            header: true,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.typographyHeadingH3(
                tokens,
              ).copyWith(color: tokens.colorTextPrimary),
            ),
          ),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppTypography.typographyBodyDefault(
              tokens,
            ).copyWith(color: tokens.colorTextSecondary),
          ),
          if (actionLabel != null)
            AppButton(
              label: actionLabel!,
              icon: actionIcon,
              onPressed: onAction,
            ),
        ],
      ),
    );
  }
}
