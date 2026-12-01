import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class AppStepper extends StatelessWidget {
  const AppStepper({
    required this.value,
    required this.decrementLabel,
    required this.incrementLabel,
    required this.onDecrement,
    required this.onIncrement,
    super.key,
  });

  static const String _minus = '−';
  static const String _plus = '+';

  final String value;
  final String decrementLabel;
  final String incrementLabel;
  final VoidCallback? onDecrement;
  final VoidCallback? onIncrement;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.spacingSm),
      decoration: BoxDecoration(
        color: tokens.colorBgSurfaceAlt,
        borderRadius: BorderRadius.circular(tokens.radiusLg),
      ),
      child: Row(
        children: [
          _StepButton(
            symbol: _minus,
            label: decrementLabel,
            onPressed: onDecrement,
          ),
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: AppTypography.typographyNumericStat(
                  tokens,
                ).copyWith(color: tokens.colorTextPrimary),
              ),
            ),
          ),
          _StepButton(
            symbol: _plus,
            label: incrementLabel,
            onPressed: onIncrement,
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.symbol,
    required this.label,
    required this.onPressed,
  });

  final String symbol;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final enabled = onPressed != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: Container(
          width: AppSizes.minTouchTarget,
          height: AppSizes.minTouchTarget,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: tokens.colorBgSurface,
            borderRadius: BorderRadius.circular(tokens.radiusMd),
          ),
          child: Text(
            symbol,
            textScaler: TextScaler.noScaling,
            style: AppTypography.typographyHeadingH2(tokens).copyWith(
              color: enabled
                  ? tokens.colorTextPrimary
                  : tokens.colorTextDisabled,
            ),
          ),
        ),
      ),
    );
  }
}
