import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class SelectionRow extends StatelessWidget {
  const SelectionRow({
    required this.label,
    required this.selected,
    required this.onTap,
    this.description,
    super.key,
  });

  final String label;
  final String? description;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      enabled: onTap != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacingLg,
            vertical: AppSpacing.spacingMd,
          ),
          decoration: BoxDecoration(
            color: selected ? tokens.colorPrimarySubtle : null,
            borderRadius: BorderRadius.circular(tokens.radiusMd),
          ),
          child: Row(
            spacing: AppSpacing.spacingMd,
            children: [
              Expanded(child: _texts(tokens)),
              _Indicator(selected: selected),
            ],
          ),
        ),
      ),
    );
  }

  Widget _texts(AppTokens tokens) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.spacing2xs,
    children: [
      Text(
        label,
        style: AppTypography.typographyBodyStrong(
          tokens,
        ).copyWith(color: tokens.colorTextPrimary),
      ),
      if (description != null)
        Text(
          description!,
          style: AppTypography.typographyCaption(
            tokens,
          ).copyWith(color: tokens.colorTextSecondary),
        ),
    ],
  );
}

class _Indicator extends StatelessWidget {
  const _Indicator({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      width: AppSizes.selectionIndicator,
      height: AppSizes.selectionIndicator,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? tokens.colorPrimaryDefault : null,
        shape: BoxShape.circle,
        border: Border.all(
          color: selected
              ? tokens.colorPrimaryDefault
              : tokens.colorBorderStrong,
          width: AppSizes.selectionIndicatorBorder,
        ),
      ),
      child: selected
          ? Container(
              width: AppSizes.selectionDot,
              height: AppSizes.selectionDot,
              decoration: BoxDecoration(
                color: tokens.colorPrimaryOn,
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }
}
