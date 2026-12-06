import 'dart:async';

import 'package:buffd_flutter/app/app.dart';
import 'package:buffd_flutter/app/router.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/empty_state.dart';
import 'package:buffd_flutter/core/design_system/patterns/skeleton.dart';
import 'package:buffd_flutter/core/design_system/theme/app_theme.dart';
import 'package:buffd_flutter/core/design_system/theme/theme_preference.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/storage/shared_preferences_provider.dart';
import 'package:buffd_flutter/features/health/domain/api_version.dart';
import 'package:buffd_flutter/features/health/domain/health_report.dart';
import 'package:buffd_flutter/features/health/domain/health_repository.dart';
import 'package:buffd_flutter/features/health/health.dart';
import 'package:buffd_flutter/features/health/presentation/health_providers.dart';
import 'package:buffd_flutter/features/health/presentation/health_screen.dart';
import 'package:buffd_flutter/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _PendingRepository implements HealthRepository {
  var _completer = Completer<HealthReport>();
  int calls = 0;

  @override
  Future<HealthReport> fetch() {
    calls++;
    _completer = Completer<HealthReport>();
    return _completer.future;
  }

  void answer(HealthReport report) => _completer.complete(report);

  void fail() => _completer.completeError(const ServerUnreachable());
}

const _okReport = HealthReport(
  databaseOk: true,
  serverVersion: '0.1.0',
  apiVersion: kApiVersion,
);

const _incompatibleReport = HealthReport(
  databaseOk: true,
  serverVersion: '0.2.0',
  apiVersion: kApiVersion + 1,
);

Future<_PendingRepository> _pumpScreen(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  final repository = _PendingRepository();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        healthRepositoryProvider.overrideWithValue(repository),
        routerProvider.overrideWithValue(
          GoRouter(initialLocation: healthPath, routes: [healthRoute]),
        ),
      ],
      child: MaterialApp(
        locale: appLocale,
        supportedLocales: appSupportedLocales,
        localizationsDelegates: appLocalizationsDelegates,
        theme: buildAppTheme(AppTokens.gamer),
        home: const HealthScreen(),
      ),
    ),
  );
  await tester.pump();
  return repository;
}

Future<void> _openApp(
  WidgetTester tester, {
  required SharedPreferences preferences,
  required Brightness systemBrightness,
}) async {
  tester.platformDispatcher.platformBrightnessTestValue = systemBrightness;
  addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
  final repository = _PendingRepository();
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        healthRepositoryProvider.overrideWithValue(repository),
        routerProvider.overrideWithValue(
          GoRouter(initialLocation: healthPath, routes: [healthRoute]),
        ),
      ],
      child: const BuffdApp(),
    ),
  );
  await tester.pump();
  repository.answer(_okReport);
  await tester.pumpAndSettle();
}

Future<SharedPreferences> _emptyPreferences() async {
  SharedPreferences.setMockInitialValues({});
  return SharedPreferences.getInstance();
}

AppTokens _effectiveTokens(WidgetTester tester) =>
    tester.element(find.byType(HealthScreen)).tokens;

Finder _emptyStateWith(IconData icon, String title) => find.byWidgetPredicate(
  (widget) =>
      widget is EmptyState && widget.icon == icon && widget.title == title,
);

void main() {
  testWidgets('shows the main top bar without notifications and avatar', (
    tester,
  ) async {
    final repository = await _pumpScreen(tester);

    expect(find.text('Status do servidor'), findsOneWidget);
    expect(find.bySemanticsLabel('Trocar tema'), findsOneWidget);
    expect(find.byIcon(AppIcons.bell), findsNothing);

    repository.answer(_okReport);
    await tester.pumpAndSettle();
  });

  testWidgets('checking shows skeletons and the caption', (tester) async {
    final repository = await _pumpScreen(tester);

    expect(find.byType(Skeleton), findsNWidgets(3));
    expect(find.text('Verificando o servidor…'), findsOneWidget);
    expect(find.byType(EmptyState), findsNothing);

    repository.answer(_okReport);
    await tester.pumpAndSettle();
  });

  testWidgets('available shows the check icon and the server version', (
    tester,
  ) async {
    final repository = await _pumpScreen(tester);

    repository.answer(_okReport);
    await tester.pumpAndSettle();

    expect(
      _emptyStateWith(AppIcons.check, 'Servidor disponível'),
      findsOneWidget,
    );
    expect(find.text('Versão 0.1.0 do servidor.'), findsOneWidget);
    expect(find.byType(Skeleton), findsNothing);
    expect(find.text('Tentar de novo'), findsNothing);
    expect(find.text('Recarregar'), findsNothing);
  });

  testWidgets('unavailable offers "Tentar de novo", which checks again', (
    tester,
  ) async {
    final repository = await _pumpScreen(tester);

    repository.fail();
    await tester.pumpAndSettle();

    expect(
      _emptyStateWith(AppIcons.x, 'Servidor indisponível'),
      findsOneWidget,
    );
    expect(
      find.text('Não foi possível conectar. Tente de novo em instantes.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Tentar de novo'));
    await tester.pump();

    expect(repository.calls, 2);
    expect(find.text('Verificando o servidor…'), findsOneWidget);

    repository.answer(_okReport);
    await tester.pumpAndSettle();

    expect(find.text('Servidor disponível'), findsOneWidget);
  });

  testWidgets('incompatible offers "Recarregar", which checks again', (
    tester,
  ) async {
    final repository = await _pumpScreen(tester);

    repository.answer(_incompatibleReport);
    await tester.pumpAndSettle();

    expect(
      _emptyStateWith(AppIcons.link, 'Versão incompatível'),
      findsOneWidget,
    );
    expect(
      find.text(
        'O app e o servidor estão em versões diferentes. Atualize o app.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Recarregar'));
    await tester.pump();

    expect(repository.calls, 2);
    expect(find.text('Verificando o servidor…'), findsOneWidget);

    repository.answer(_okReport);
    await tester.pumpAndSettle();
  });

  group('theme', () {
    testWidgets('opens in Gamer with a dark system and nothing saved', (
      tester,
    ) async {
      await _openApp(
        tester,
        preferences: await _emptyPreferences(),
        systemBrightness: Brightness.dark,
      );

      expect(_effectiveTokens(tester), AppTokens.gamer);
      expect(find.byIcon(AppIcons.moon), findsOneWidget);
    });

    testWidgets('opens in Cozy with a light system and nothing saved', (
      tester,
    ) async {
      await _openApp(
        tester,
        preferences: await _emptyPreferences(),
        systemBrightness: Brightness.light,
      );

      expect(_effectiveTokens(tester), AppTokens.cozy);
      expect(find.byIcon(AppIcons.sun), findsOneWidget);
    });

    testWidgets('the top bar toggle switches the theme and keeps it', (
      tester,
    ) async {
      final preferences = await _emptyPreferences();
      await _openApp(
        tester,
        preferences: preferences,
        systemBrightness: Brightness.dark,
      );

      await tester.tap(find.bySemanticsLabel('Trocar tema'));
      await tester.pumpAndSettle();

      expect(_effectiveTokens(tester), AppTokens.cozy);
      expect(preferences.getString(themePreferenceKey), 'cozy');

      await _openApp(
        tester,
        preferences: preferences,
        systemBrightness: Brightness.dark,
      );

      expect(_effectiveTokens(tester), AppTokens.cozy);

      await tester.tap(find.bySemanticsLabel('Trocar tema'));
      await tester.pumpAndSettle();

      expect(_effectiveTokens(tester), AppTokens.gamer);
      expect(preferences.getString(themePreferenceKey), 'gamer');
    });
  });
}
