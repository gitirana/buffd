import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class StatItem extends StatelessWidget {
  const StatItem({required this.value, required this.label, super.key});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return MergeSemantics(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.spacing2xs,
        children: [
          Text(
            value,
            maxLines: 1,
            style: AppTypography.typographyNumericStat(
              tokens,
            ).copyWith(color: tokens.colorTextPrimary),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.typographyCaption(
              tokens,
            ).copyWith(color: tokens.colorTextSecondary),
          ),
        ],
      ),
    );
  }
}
