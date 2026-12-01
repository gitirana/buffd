import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class AppProgressBar extends StatelessWidget {
  const AppProgressBar({required this.value, this.semanticLabel, super.key});

  final double value;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final radius = BorderRadius.circular(tokens.radiusFull);
    final clamped = value.clamp(0.0, 1.0);
    final locale = Localizations.maybeLocaleOf(context)?.toLanguageTag();
    return Semantics(
      label: semanticLabel,
      value: NumberFormat.percentPattern(locale).format(clamped),
      child: Container(
        height: AppSizes.progressBarHeight,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: tokens.colorBgSurfaceAlt,
          borderRadius: radius,
        ),
        child: FractionallySizedBox(
          widthFactor: clamped,
          heightFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: tokens.colorPrimaryDefault,
              borderRadius: radius,
            ),
          ),
        ),
      ),
    );
  }
}
