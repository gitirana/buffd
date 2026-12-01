import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/skeleton.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'Skeleton',
    fileName: 'skeleton',
    builder: () => GoldenTestGroup(
      columns: 4,
      children: [
        GoldenTestScenario(name: 'line', child: const Skeleton()),
        GoldenTestScenario(
          name: 'block',
          child: const SizedBox(
            width: 345,
            child: Skeleton(shape: SkeletonShape.block),
          ),
        ),
        GoldenTestScenario(
          name: 'circle',
          child: const Skeleton(shape: SkeletonShape.circle),
        ),
        GoldenTestScenario(
          name: 'cover',
          child: const Skeleton(shape: SkeletonShape.cover),
        ),
      ],
    ),
  );
}
