import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

enum StarFill { full, half, empty }

class Star extends StatelessWidget {
  const Star({this.fill = StarFill.full, super.key});

  final StarFill fill;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final full = Icon(
      AppIcons.starFilled,
      size: AppSizes.star,
      color: tokens.colorGameXp,
    );
    final empty = Icon(
      AppIcons.star,
      size: AppSizes.star,
      color: tokens.colorBorderStrong,
    );
    return switch (fill) {
      StarFill.full => full,
      StarFill.empty => empty,
      StarFill.half => Stack(
        children: [
          empty,
          ClipRect(
            child: Align(
              alignment: Alignment.centerLeft,
              widthFactor: 0.5,
              child: full,
            ),
          ),
        ],
      ),
    };
  }
}

class RatingStars extends StatelessWidget {
  const RatingStars({
    required this.value,
    this.showValue = true,
    this.semanticLabel,
    super.key,
  }) : assert(value >= 0 && value <= maxValue, 'value must be from 0 to 5');

  static const int maxValue = 5;

  final double value;
  final bool showValue;
  final String? semanticLabel;

  static StarFill fillAt(double value, int index) {
    final remaining = value - index;
    if (remaining >= 1) return StarFill.full;
    if (remaining >= 0.5) return StarFill.half;
    return StarFill.empty;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final locale = Localizations.maybeLocaleOf(context)?.toLanguageTag();
    return Semantics(
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.spacingXs,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.spacing2xs,
            children: [
              for (var index = 0; index < maxValue; index++)
                Star(fill: fillAt(value, index)),
            ],
          ),
          if (showValue)
            Text(
              NumberFormat('0.#', locale).format(value),
              style: AppTypography.typographyLabel(
                tokens,
              ).copyWith(color: tokens.colorTextSecondary),
            ),
        ],
      ),
    );
  }
}
