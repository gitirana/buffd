import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:games_app_flutter/features/health/domain/api_version.dart';
import 'package:games_app_flutter/features/health/domain/check_server_health.dart';
import 'package:games_app_flutter/features/health/domain/health_report.dart';
import 'package:games_app_flutter/features/health/domain/health_repository.dart';
import 'package:games_app_flutter/features/health/domain/server_health.dart';
import 'package:mocktail/mocktail.dart';

class _MockHealthRepository extends Mock implements HealthRepository {}

void main() {
  late _MockHealthRepository repository;
  late CheckServerHealth checkServerHealth;

  HealthReport report({bool databaseOk = true, int apiVersion = kApiVersion}) {
    return HealthReport(
      databaseOk: databaseOk,
      serverVersion: '0.1.0',
      apiVersion: apiVersion,
    );
  }

  setUp(() {
    repository = _MockHealthRepository();
    checkServerHealth = CheckServerHealth(
      repository,
      timeout: const Duration(milliseconds: 50),
    );
  });

  test('api version of the app starts at 1', () {
    expect(kApiVersion, 1);
  });

  test('is available when the server is ok and the api matches', () async {
    when(() => repository.fetch()).thenAnswer((_) async => report());

    final health = await checkServerHealth();

    expect(health, const ServerHealth.available(serverVersion: '0.1.0'));
  });

  test('is unavailable when the database of the server is down', () async {
    when(
      () => repository.fetch(),
    ).thenAnswer((_) async => report(databaseOk: false));

    final health = await checkServerHealth();

    expect(health, const ServerHealth.unavailable());
  });

  test('is incompatible when the api versions differ', () async {
    when(
      () => repository.fetch(),
    ).thenAnswer((_) async => report(apiVersion: kApiVersion + 1));

    final health = await checkServerHealth();

    expect(
      health,
      const ServerHealth.incompatible(serverApiVersion: kApiVersion + 1),
    );
  });

  test('is unavailable when the server cannot be reached', () async {
    when(() => repository.fetch()).thenThrow(const ServerUnreachable());

    final health = await checkServerHealth();

    expect(health, const ServerHealth.unavailable());
  });

  test('is unavailable when the server exceeds the timeout', () async {
    when(() => repository.fetch()).thenAnswer(
      (_) => Completer<HealthReport>().future,
    );

    final health = await checkServerHealth();

    expect(health, const ServerHealth.unavailable());
  });

  test('uses a 30 second timeout by default', () {
    expect(CheckServerHealth.defaultTimeout, const Duration(seconds: 30));
  });

  test('checking is the initial state', () {
    expect(const ServerHealth.checking(), isA<ServerHealthChecking>());
  });
}
