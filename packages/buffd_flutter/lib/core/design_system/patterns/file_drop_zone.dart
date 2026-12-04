import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/dashed_border.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class FileDropZone extends StatelessWidget {
  const FileDropZone({
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.onPick,
    this.selected = false,
    super.key,
  });

  final String title;
  final String description;
  final String actionLabel;
  final VoidCallback? onPick;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final content = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spacingLg,
        vertical: AppSpacing.spacingXl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.spacingSm,
        children: [
          Icon(
            selected ? AppIcons.fileText : AppIcons.upload,
            size: AppSizes.fileDropIcon,
            color: tokens.colorPrimaryText,
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTypography.typographyBodyStrong(
              tokens,
            ).copyWith(color: tokens.colorTextPrimary),
          ),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppTypography.typographyCaption(
              tokens,
            ).copyWith(color: tokens.colorTextSecondary),
          ),
          AppButton(
            label: actionLabel,
            variant: selected
                ? AppButtonVariant.ghost
                : AppButtonVariant.secondary,
            size: AppButtonSize.small,
            onPressed: onPick,
          ),
        ],
      ),
    );
    if (!selected) {
      return DashedBorder(
        color: tokens.colorBorderStrong,
        radius: tokens.radiusMd,
        strokeWidth: AppSizes.borderButton,
        child: content,
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(tokens.radiusMd),
        border: Border.all(
          color: tokens.colorPrimaryDefault,
          width: AppSizes.borderButton,
        ),
      ),
      child: content,
    );
  }
}
