import 'package:buffd_flutter/core/design_system/components/tap_target.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:material_ui/material_ui.dart';

class AppSwitch extends StatelessWidget {
  const AppSwitch({
    required this.value,
    required this.onChanged,
    this.semanticLabel,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppSizes.releaseDuration;
    return Semantics(
      toggled: value,
      enabled: onChanged != null,
      label: semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: TapTarget(
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOut,
            width: AppSizes.switchWidth,
            height: AppSizes.switchHeight,
            padding: const EdgeInsets.all(AppSizes.switchPadding),
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            decoration: BoxDecoration(
              color: value
                  ? tokens.colorPrimaryDefault
                  : tokens.colorBgSurfaceAlt,
              borderRadius: BorderRadius.circular(tokens.radiusFull),
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(tokens.radiusFull),
              border: value
                  ? null
                  : Border.all(color: tokens.colorBorderStrong),
            ),
            child: Container(
              width: AppSizes.switchThumb,
              height: AppSizes.switchThumb,
              decoration: BoxDecoration(
                color: value
                    ? tokens.colorPrimaryOn
                    : tokens.colorTextSecondary,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
