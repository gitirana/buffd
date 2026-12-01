import 'package:buffd_flutter/core/design_system/components/app_text_field.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'component_harness.dart';

AppTextFieldState _state(WidgetTester tester) =>
    tester.widget<AppTextFieldView>(find.byType(AppTextFieldView)).state;

void main() {
  testWidgets('becomes focused when tapped and reports typed text', (
    tester,
  ) async {
    final typed = <String>[];
    await pumpComponent(
      tester,
      AppTextField(label: 'Nome de usuário', onChanged: typed.add),
    );
    expect(_state(tester), AppTextFieldState.normal);

    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(_state(tester), AppTextFieldState.focused);

    await tester.enterText(find.byType(TextField), 'seu_nome');
    expect(typed, ['seu_nome']);
  });

  testWidgets('shows the error in place of the helper', (tester) async {
    await pumpComponent(
      tester,
      const AppTextField(
        helper: 'Aparece no seu perfil público.',
        error: 'Use só letras, números e _.',
      ),
    );

    expect(_state(tester), AppTextFieldState.error);
    expect(find.text('Use só letras, números e _.'), findsOneWidget);
    expect(find.text('Aparece no seu perfil público.'), findsNothing);
  });

  testWidgets('is disabled when not enabled', (tester) async {
    await pumpComponent(tester, const AppTextField(enabled: false));

    expect(_state(tester), AppTextFieldState.disabled);
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);
  });

  testWidgets('shows the search icon only in the search kind', (tester) async {
    await pumpComponent(tester, const AppTextField());
    expect(find.byIcon(AppIcons.search), findsNothing);

    await pumpComponent(
      tester,
      const AppTextField(kind: AppTextFieldKind.search),
    );
    expect(find.byIcon(AppIcons.search), findsOneWidget);
  });

  testWidgets('announces the label with the field', (tester) async {
    await pumpComponent(tester, const AppTextField(label: 'Nome de usuário'));

    expect(
      tester.getSemantics(find.byType(TextField)),
      matchesSemantics(
        label: 'Nome de usuário',
        isTextField: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
        hasFocusAction: true,
        isFocusable: true,
      ),
    );
  });
}
