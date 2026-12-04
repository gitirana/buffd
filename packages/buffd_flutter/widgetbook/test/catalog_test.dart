import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:buffd_widgetbook/fonts.dart';
import 'package:buffd_widgetbook/foundations/foundations.dart';
import 'package:buffd_widgetbook/main.dart';
import 'package:buffd_widgetbook/main.directories.g.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

const _surface = Size(1440, 1024);

String _route(String path, AppTokens tokens) => Uri(
  path: '/',
  queryParameters: {
    'path': path,
    'theme': '{name:${tokens.name}}',
    'preview': '',
  },
).toString();

Future<void> _pumpCatalog(WidgetTester tester, String route) async {
  await tester.binding.setSurfaceSize(_surface);
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(CatalogApp(initialRoute: route));
  await tester.pumpAndSettle();
}

Future<void> _pumpFoundation(
  WidgetTester tester,
  Widget foundation,
  AppTokens tokens,
) async {
  await tester.binding.setSurfaceSize(_surface);
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    catalogAppBuilder(
      tester.element(find.byType(View).first),
      catalogThemeBuilder(
        tester.element(find.byType(View).first),
        tokens,
        foundation,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  final useCases = WidgetbookRoot(
    children: directories,
  ).leaves.whereType<WidgetbookUseCase>().toList();

  testWidgets('loads the app fonts under the token family names', (
    tester,
  ) async {
    await tester.runAsync(loadAppFonts);

    expect(tester.takeException(), isNull);
  });

  test('lists the components and the foundations', () {
    final paths = useCases.map((useCase) => useCase.path);

    expect(paths, contains('componentes/appbutton/primary'));
    expect(paths, contains('fundamentos/colorfoundation/cores-e-tintas'));
    expect(useCases.every((useCase) => useCase.designLink != null), isTrue);
  });

  test('lists every pattern of the Figma page', () {
    final patterns = useCases
        .map((useCase) => useCase.path.split('/'))
        .where((segments) => segments.first.startsWith('padr'))
        .map((segments) => segments[1])
        .toSet();

    expect(patterns, {
      'sectionheader',
      'achievementbadge',
      'nowplayingcard',
      'activityitem',
      'emptystate',
      'skeleton',
      'appfilterchip',
      'selectionrow',
      'appstepper',
      'apptooltip',
      'favoritetoggle',
      'appcheckbox',
      'socialbutton',
      'pageindicator',
      'appswitch',
      'listrow',
      'apptabs',
      'statitem',
      'userrow',
      'favoriteslot',
      'callout',
      'filedropzone',
      'selectfield',
    });
  });

  for (final tokens in AppTokens.values) {
    group(tokens.name, () {
      for (final useCase in useCases) {
        testWidgets('renders ${useCase.path}', (tester) async {
          await _pumpCatalog(tester, _route(useCase.path, tokens));

          expect(tester.takeException(), isNull);
          final frame = tester.element(find.byType(Scaffold));
          expect(Theme.of(frame).extension<AppTokens>(), tokens);
        });
      }

      testWidgets('applies the theme tokens to the components', (
        tester,
      ) async {
        await _pumpCatalog(
          tester,
          _route('componentes/appbutton/primary', tokens),
        );

        final button = tester.element(find.byType(AppButton).first);
        expect(Theme.of(button).extension<AppTokens>(), tokens);
      });

      testWidgets('shows every color, radius, spacing and text style', (
        tester,
      ) async {
        await _pumpFoundation(tester, const ColorFoundation(), tokens);
        for (final path in tokens.colors.keys) {
          expect(find.text(path), findsOneWidget, reason: path);
        }

        await _pumpFoundation(tester, const RadiusFoundation(), tokens);
        for (final path in tokens.radii.keys) {
          expect(find.text(path), findsOneWidget, reason: path);
        }

        await _pumpFoundation(tester, const SpacingFoundation(), tokens);
        for (final path in AppSpacing.values.keys) {
          expect(find.text(path), findsOneWidget, reason: path);
        }

        await _pumpFoundation(tester, const TypographyFoundation(), tokens);
        for (final path in AppTypography.styles.keys) {
          expect(find.text(path), findsOneWidget, reason: path);
        }
      });
    });
  }
}
