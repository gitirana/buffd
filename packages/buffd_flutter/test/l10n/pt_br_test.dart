import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:buffd_flutter/app/app.dart';
import 'package:buffd_flutter/app/router.dart';
import 'package:buffd_flutter/core/storage/shared_preferences_provider.dart';
import 'package:buffd_flutter/features/health/domain/api_version.dart';
import 'package:buffd_flutter/features/health/domain/health_report.dart';
import 'package:buffd_flutter/features/health/domain/health_repository.dart';
import 'package:buffd_flutter/features/health/health.dart';
import 'package:buffd_flutter/features/health/presentation/health_providers.dart';
import 'package:buffd_flutter/features/health/presentation/health_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

final Map<String, Object?> _arb = jsonDecode(
  File('lib/l10n/app_pt.arb').readAsStringSync(),
) as Map<String, Object?>;

String _message(String key) => _arb[key]! as String;

class _ControlledRepository implements HealthRepository {
  var _completer = Completer<HealthReport>();

  @override
  Future<HealthReport> fetch() {
    _completer = Completer<HealthReport>();
    return _completer.future;
  }

  void answer(HealthReport report) => _completer.complete(report);

  void fail() => _completer.completeError(const ServerUnreachable());
}

Future<_ControlledRepository> _openApp(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  final repository = _ControlledRepository();
  await tester.pumpWidget(
    ProviderScope(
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
  return repository;
}

void main() {
  testWidgets('the app opens in pt_BR with the title from the ARB', (
    tester,
  ) async {
    final repository = await _openApp(tester);

    final context = tester.element(find.byType(HealthScreen));
    expect(Localizations.localeOf(context), const Locale('pt', 'BR'));
    expect(_arb['@@locale'], 'pt');
    expect(
      tester.widget<Title>(find.byType(Title)).title,
      _message('appTitle'),
    );

    repository.answer(
      const HealthReport(
        databaseOk: true,
        serverVersion: '0.1.0',
        apiVersion: kApiVersion,
      ),
    );
    await tester.pumpAndSettle();
  });

  testWidgets('checking shows the ARB texts of the top bar and the caption', (
    tester,
  ) async {
    final repository = await _openApp(tester);

    expect(find.text(_message('healthTitle')), findsOneWidget);
    expect(find.bySemanticsLabel(_message('themeToggleLabel')), findsOneWidget);
    expect(find.text(_message('healthChecking')), findsOneWidget);

    repository.fail();
    await tester.pumpAndSettle();
  });

  testWidgets('available shows the ARB texts with the server version', (
    tester,
  ) async {
    final repository = await _openApp(tester);

    repository.answer(
      const HealthReport(
        databaseOk: true,
        serverVersion: '0.1.0',
        apiVersion: kApiVersion,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(_message('healthAvailableTitle')), findsOneWidget);
    expect(
      find.text(
        _message('healthAvailableDescription').replaceAll('{version}', '0.1.0'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('unavailable shows the ARB texts and the retry button', (
    tester,
  ) async {
    final repository = await _openApp(tester);

    repository.fail();
    await tester.pumpAndSettle();

    expect(find.text(_message('healthUnavailableTitle')), findsOneWidget);
    expect(find.text(_message('healthUnavailableDescription')), findsOneWidget);
    expect(find.text(_message('healthRetry')), findsOneWidget);
  });

  testWidgets('incompatible shows the ARB texts and the reload button', (
    tester,
  ) async {
    final repository = await _openApp(tester);

    repository.answer(
      const HealthReport(
        databaseOk: true,
        serverVersion: '0.2.0',
        apiVersion: kApiVersion + 1,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(_message('healthIncompatibleTitle')), findsOneWidget);
    expect(
      find.text(_message('healthIncompatibleDescription')),
      findsOneWidget,
    );
    expect(find.text(_message('healthReload')), findsOneWidget);
  });
}
