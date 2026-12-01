import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:material_ui/material_ui.dart';

enum GameCoverSize { small, medium, large }

class GameCover extends StatelessWidget {
  const GameCover({
    this.url,
    this.size = GameCoverSize.medium,
    this.semanticLabel,
    super.key,
  });

  final String? url;
  final GameCoverSize size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final (width, height) = _dimensions;
    final radius = BorderRadius.circular(
      size == GameCoverSize.small ? tokens.radiusSm : tokens.radiusMd,
    );
    return Semantics(
      image: true,
      label: semanticLabel,
      child: Container(
        width: width,
        height: height,
        clipBehavior: Clip.antiAlias,
        foregroundDecoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(
            color: tokens.colorBorderDefault,
            width: AppSizes.borderDefault,
          ),
        ),
        decoration: BoxDecoration(
          color: tokens.colorBgSurfaceAlt,
          borderRadius: radius,
        ),
        child: url == null
            ? _placeholder(tokens)
            : Image.network(
                url!,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
                errorBuilder: (_, _, _) => _placeholder(tokens),
              ),
      ),
    );
  }

  Widget _placeholder(AppTokens tokens) => Center(
    child: Icon(
      AppIcons.gamepad,
      size: _iconSize,
      color: tokens.colorTextSecondary,
    ),
  );

  (double, double) get _dimensions => switch (size) {
    GameCoverSize.small => (
      AppSizes.coverSmallWidth,
      AppSizes.coverSmallHeight,
    ),
    GameCoverSize.medium => (
      AppSizes.coverMediumWidth,
      AppSizes.coverMediumHeight,
    ),
    GameCoverSize.large => (
      AppSizes.coverLargeWidth,
      AppSizes.coverLargeHeight,
    ),
  };

  double get _iconSize => switch (size) {
    GameCoverSize.small => AppSizes.iconXs,
    GameCoverSize.medium => AppSizes.iconMd,
    GameCoverSize.large => AppSizes.iconLg,
  };
}
