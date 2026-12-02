import 'package:buffd_flutter/core/design_system/patterns/skeleton.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../components/component_harness.dart';

void main() {
  const expected = {
    SkeletonShape.line: Size(
      AppSizes.skeletonLineWidth,
      AppSizes.skeletonLineHeight,
    ),
    SkeletonShape.circle: Size(AppSizes.avatarMedium, AppSizes.avatarMedium),
    SkeletonShape.cover: Size(
      AppSizes.coverSmallWidth,
      AppSizes.coverSmallHeight,
    ),
  };

  for (final MapEntry(key: shape, value: size) in expected.entries) {
    testWidgets('sizes the ${shape.name} like the Figma frame', (tester) async {
      await pumpComponent(tester, Skeleton(shape: shape));

      expect(tester.getSize(find.byType(Skeleton)), size);
    });
  }

  testWidgets('fills the width in the block shape', (tester) async {
    await pumpComponent(
      tester,
      const SizedBox(width: 300, child: Skeleton(shape: SkeletonShape.block)),
    );

    expect(
      tester.getSize(find.byType(Skeleton)),
      const Size(300, AppSizes.skeletonBlockHeight),
    );
  });
}
