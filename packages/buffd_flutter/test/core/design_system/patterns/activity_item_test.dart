import 'package:buffd_flutter/core/design_system/components/rating_stars.dart';
import 'package:buffd_flutter/core/design_system/patterns/activity_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../components/component_harness.dart';

void main() {
  testWidgets('hides rating and review when not given', (tester) async {
    await pumpComponent(
      tester,
      const SizedBox(
        width: 345,
        child: ActivityItem(
          avatarInitials: 'LM',
          action: 'Lia começou a seguir você',
          time: '2 h',
          likes: '24',
          comments: '3',
        ),
      ),
    );

    expect(find.byType(RatingStars), findsNothing);
    expect(find.text('24'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('shows the game, the rating and the review', (tester) async {
    await pumpComponent(
      tester,
      const SizedBox(
        width: 345,
        child: ActivityItem(
          avatarInitials: 'LM',
          action: 'Lia avaliou',
          game: 'Fazendinha Pixel',
          time: '2 h',
          rating: 4.5,
          review: 'Vicia demais.',
          likes: '24',
          comments: '3',
        ),
      ),
    );

    expect(
      find.textContaining('Fazendinha Pixel', findRichText: true),
      findsOneWidget,
    );
    expect(find.byType(RatingStars), findsOneWidget);
    expect(find.text('Vicia demais.'), findsOneWidget);
  });
}
