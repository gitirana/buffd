import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum CalloutTone { info, danger }

class Callout extends StatelessWidget {
  const Callout({
    required this.message,
    this.tone = CalloutTone.info,
    super.key,
  });

  final String message;
  final CalloutTone tone;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final danger = tone == CalloutTone.danger;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.spacingMd),
      decoration: BoxDecoration(
        color: danger ? tokens.colorTintDangerBg : tokens.colorTintPrimaryBg,
        borderRadius: BorderRadius.circular(tokens.radiusMd),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.spacingMd,
        children: [
          Icon(
            danger ? AppIcons.alertTriangle : AppIcons.infoCircle,
            size: AppSizes.iconSm,
            color: danger
                ? tokens.colorTintDangerText
                : tokens.colorTintPrimaryText,
          ),
          Expanded(
            child: Text(
              message,
              style: AppTypography.typographyBodyDefault(
                tokens,
              ).copyWith(color: tokens.colorTextPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
