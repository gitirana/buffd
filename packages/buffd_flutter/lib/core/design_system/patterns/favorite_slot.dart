import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/dashed_border.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:material_ui/material_ui.dart';

class FavoriteSlot extends StatelessWidget {
  const FavoriteSlot({
    required this.semanticLabel,
    this.filled = false,
    this.image,
    this.onTap,
    this.width = AppSizes.favoriteSlotWidth,
    super.key,
  });

  final String semanticLabel;
  final bool filled;
  final ImageProvider? image;
  final VoidCallback? onTap;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: semanticLabel,
      button: onTap != null,
      image: filled,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: width,
          child: AspectRatio(
            aspectRatio: AppSizes.favoriteSlotAspectRatio,
            child: filled ? _filled(tokens) : _empty(tokens),
          ),
        ),
      ),
    );
  }

  Widget _filled(AppTokens tokens) => Container(
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: tokens.colorBgSurfaceAlt,
      borderRadius: BorderRadius.circular(tokens.radiusSm),
      image: image == null
          ? null
          : DecorationImage(image: image!, fit: BoxFit.cover),
    ),
    child: image == null
        ? Icon(
            AppIcons.gamepad,
            size: AppSizes.iconMd,
            color: tokens.colorTextSecondary,
          )
        : null,
  );

  Widget _empty(AppTokens tokens) => DashedBorder(
    color: tokens.colorBorderStrong,
    radius: tokens.radiusSm,
    child: Center(
      child: Icon(
        AppIcons.plus,
        size: AppSizes.iconSm,
        color: tokens.colorTextSecondary,
      ),
    ),
  );
}
