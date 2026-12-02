import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:material_ui/material_ui.dart';

enum SkeletonShape { line, block, circle, cover }

class Skeleton extends StatelessWidget {
  const Skeleton({this.shape = SkeletonShape.line, this.width, super.key});

  final SkeletonShape shape;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final (defaultWidth, height, radius) = switch (shape) {
      SkeletonShape.line => (
        AppSizes.skeletonLineWidth,
        AppSizes.skeletonLineHeight,
        tokens.radiusSm,
      ),
      SkeletonShape.block => (
        double.infinity,
        AppSizes.skeletonBlockHeight,
        tokens.radiusLg,
      ),
      SkeletonShape.circle => (
        AppSizes.avatarMedium,
        AppSizes.avatarMedium,
        tokens.radiusFull,
      ),
      SkeletonShape.cover => (
        AppSizes.coverSmallWidth,
        AppSizes.coverSmallHeight,
        tokens.radiusSm,
      ),
    };
    return ExcludeSemantics(
      child: Container(
        width: shape == SkeletonShape.circle ? height : width ?? defaultWidth,
        height: height,
        decoration: BoxDecoration(
          color: tokens.colorBgSurfaceAlt,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}
