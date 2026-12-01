import 'package:buffd_flutter/core/design_system/components/tap_target.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class FavoriteToggle extends StatelessWidget {
  const FavoriteToggle({
    required this.value,
    required this.onChanged,
    required this.label,
    required this.selectedLabel,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String label;
  final String selectedLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final foreground = value
        ? tokens.colorTintDangerText
        : tokens.colorTextSecondary;
    return Semantics(
      button: true,
      toggled: value,
      enabled: onChanged != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: TapTarget(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacingLg,
              vertical: AppSpacing.spacingSm,
            ),
            decoration: BoxDecoration(
              color: value ? tokens.colorTintDangerBg : null,
              borderRadius: BorderRadius.circular(tokens.radiusFull),
              border: Border.all(
                color: value
                    ? tokens.colorStatusDanger
                    : tokens.colorBorderStrong,
                width: AppSizes.borderButton,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.spacingSm,
              children: [
                Icon(
                  value ? AppIcons.heartFilled : AppIcons.heart,
                  size: AppSizes.iconSm,
                  color: foreground,
                ),
                Text(
                  value ? selectedLabel : label,
                  maxLines: 1,
                  style: AppTypography.typographyBodyStrong(
                    tokens,
                  ).copyWith(color: foreground),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
