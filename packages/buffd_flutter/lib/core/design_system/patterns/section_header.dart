import 'package:buffd_flutter/core/design_system/components/tap_target.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Row(
      spacing: AppSpacing.spacingMd,
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.typographyHeadingH3(
                tokens,
              ).copyWith(color: tokens.colorTextPrimary),
            ),
          ),
        ),
        if (actionLabel != null)
          Semantics(
            button: true,
            enabled: onAction != null,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onAction,
              child: TapTarget(
                child: Text(
                  actionLabel!,
                  style: AppTypography.typographyLabel(
                    tokens,
                  ).copyWith(color: tokens.colorPrimaryText),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
