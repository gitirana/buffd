import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/rating_stars.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'RatingStars',
    fileName: 'rating_stars',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final fill in StarFill.values)
          GoldenTestScenario(
            name: 'star ${fill.name}',
            child: Star(fill: fill),
          ),
        GoldenTestScenario(
          name: 'rating 4.5',
          child: const RatingStars(value: 4.5),
        ),
        GoldenTestScenario(
          name: 'rating 3 without value',
          child: const RatingStars(value: 3, showValue: false),
        ),
        GoldenTestScenario(
          name: 'rating 0',
          child: const RatingStars(value: 0),
        ),
      ],
    ),
  );
}
