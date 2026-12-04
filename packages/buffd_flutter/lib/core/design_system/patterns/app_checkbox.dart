import 'package:buffd_flutter/core/design_system/components/tap_target.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    required this.label,
    required this.value,
    required this.onChanged,
    this.error,
    super.key,
  });

  final String label;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return MergeSemantics(
      child: Semantics(
        checked: value,
        enabled: onChanged != null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onChanged == null ? null : () => onChanged!(!value),
          child: TapTarget(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.spacingMd,
              children: [
                _Box(checked: value, hasError: error != null),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.spacingXs,
                    children: [
                      Text(
                        label,
                        style: AppTypography.typographyBodyDefault(
                          tokens,
                        ).copyWith(color: tokens.colorTextSecondary),
                      ),
                      if (error != null)
                        Text(
                          error!,
                          style: AppTypography.typographyCaption(
                            tokens,
                          ).copyWith(color: tokens.colorStatusDangerText),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.checked, required this.hasError});

  final bool checked;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      width: AppSizes.checkbox,
      height: AppSizes.checkbox,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: checked ? tokens.colorPrimaryDefault : null,
        borderRadius: BorderRadius.circular(tokens.radiusSm),
        border: checked
            ? null
            : Border.all(
                color: hasError
                    ? tokens.colorStatusDanger
                    : tokens.colorBorderStrong,
                width: AppSizes.checkboxBorder,
              ),
      ),
      child: checked
          ? Icon(
              AppIcons.check,
              size: AppSizes.iconXs,
              color: tokens.colorPrimaryOn,
            )
          : null,
    );
  }
}
