import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum AuthProvider {
  google('G'),
  apple('A'),
  discord('D'),
  steam('S');

  const AuthProvider(this.initial);

  final String initial;
}

class SocialButton extends StatelessWidget {
  const SocialButton({
    required this.provider,
    required this.label,
    required this.onPressed,
    this.mark,
    super.key,
  });

  final AuthProvider provider;
  final String label;
  final VoidCallback? onPressed;
  final Widget? mark;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      button: true,
      enabled: onPressed != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: Container(
          height: AppSizes.socialButtonHeight,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacingLg,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(tokens.radiusMd),
            border: Border.all(color: tokens.colorBorderDefault),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacing.spacingMd,
            children: [
              SizedBox.square(
                dimension: AppSizes.socialMark,
                child: ExcludeSemantics(
                  child: mark ?? _Mark(initial: provider.initial),
                ),
              ),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.typographyBodyStrong(
                    tokens,
                  ).copyWith(color: tokens.colorTextPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Mark extends StatelessWidget {
  const _Mark({required this.initial});

  final String initial;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tokens.colorBgSurfaceAlt,
        shape: BoxShape.circle,
      ),
      child: Text(
        initial,
        style: AppTypography.typographyLabel(
          tokens,
        ).copyWith(color: tokens.colorTextPrimary),
      ),
    );
  }
}
