import 'package:buffd_flutter/core/design_system/components/rating_stars.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'component_harness.dart';

void main() {
  test('fills whole stars, a half star and leaves the rest empty', () {
    expect(
      [for (var i = 0; i < 5; i++) RatingStars.fillAt(3.5, i)],
      [
        StarFill.full,
        StarFill.full,
        StarFill.full,
        StarFill.half,
        StarFill.empty,
      ],
    );
  });

  test('only shows a half star from half a point', () {
    expect(RatingStars.fillAt(2.4, 2), StarFill.empty);
    expect(RatingStars.fillAt(2.7, 2), StarFill.half);
  });

  testWidgets('shows the value with the Brazilian decimal comma', (
    tester,
  ) async {
    await pumpComponentInPortuguese(tester, const RatingStars(value: 4.5));

    expect(find.text('4,5'), findsOneWidget);
    expect(find.byType(Star), findsNWidgets(5));
  });

  testWidgets('hides the value when showValue is false', (tester) async {
    await pumpComponent(
      tester,
      const RatingStars(value: 4.5, showValue: false),
    );

    expect(find.byType(Text), findsNothing);
  });
}
