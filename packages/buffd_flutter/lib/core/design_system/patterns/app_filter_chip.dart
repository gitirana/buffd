import 'package:buffd_flutter/core/design_system/components/tap_target.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class AppFilterChip extends StatelessWidget {
  const AppFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      button: true,
      selected: selected,
      enabled: onSelected != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onSelected == null ? null : () => onSelected!(!selected),
        child: TapTarget(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacingMd,
              vertical: AppSpacing.spacingXs,
            ),
            decoration: BoxDecoration(
              color: selected ? tokens.colorTintPrimaryBg : null,
              borderRadius: BorderRadius.circular(tokens.radiusFull),
              border: Border.all(
                color: selected
                    ? tokens.colorPrimaryDefault
                    : tokens.colorBorderStrong,
              ),
            ),
            child: Text(
              label,
              maxLines: 1,
              style: AppTypography.typographyLabel(tokens).copyWith(
                color: selected
                    ? tokens.colorTintPrimaryText
                    : tokens.colorTextSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
