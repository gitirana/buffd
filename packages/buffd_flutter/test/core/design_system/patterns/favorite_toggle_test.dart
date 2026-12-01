import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/favorite_toggle.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../components/component_harness.dart';

Widget _toggle(bool value, {ValueChanged<bool>? onChanged}) => FavoriteToggle(
  value: value,
  onChanged: onChanged ?? (_) {},
  label: 'Favoritar',
  selectedLabel: 'Favorito',
);

void main() {
  testWidgets('switches label and icon with the value', (tester) async {
    await pumpComponent(tester, _toggle(false));
    expect(find.text('Favoritar'), findsOneWidget);
    expect(find.byIcon(AppIcons.heart), findsOneWidget);

    await pumpComponent(tester, _toggle(true));
    expect(find.text('Favorito'), findsOneWidget);
    expect(find.byIcon(AppIcons.heartFilled), findsOneWidget);
  });

  testWidgets('reports the opposite value', (tester) async {
    bool? changed;
    await pumpComponent(
      tester,
      _toggle(false, onChanged: (value) => changed = value),
    );

    await tester.tap(find.byType(FavoriteToggle));

    expect(changed, isTrue);
  });
}
