import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:material_ui/material_ui.dart';

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    required this.count,
    required this.current,
    required this.semanticLabel,
    super.key,
  });

  final int count;
  final int current;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppSizes.releaseDuration;
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.spacingSm,
        children: [
          for (var index = 0; index < count; index++)
            AnimatedContainer(
              duration: duration,
              curve: Curves.easeOut,
              width: index == current
                  ? AppSizes.pageIndicatorActive
                  : AppSizes.pageIndicatorDot,
              height: AppSizes.pageIndicatorDot,
              decoration: BoxDecoration(
                color: index == current
                    ? tokens.colorPrimaryDefault
                    : tokens.colorBorderStrong,
                borderRadius: BorderRadius.circular(tokens.radiusFull),
              ),
            ),
        ],
      ),
    );
  }
}
