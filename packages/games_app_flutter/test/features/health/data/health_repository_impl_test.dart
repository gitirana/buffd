import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:games_app_client/games_app_client.dart';
import 'package:games_app_flutter/features/health/data/health_repository_impl.dart';
import 'package:games_app_flutter/features/health/domain/health_report.dart';
import 'package:games_app_flutter/features/health/domain/health_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockEndpointHealth extends Mock implements EndpointHealth {}

void main() {
  late _MockEndpointHealth endpoint;
  late HealthRepositoryImpl repository;

  setUp(() {
    endpoint = _MockEndpointHealth();
    repository = HealthRepositoryImpl(endpoint);
  });

  test('maps an ok result to a healthy report', () async {
    when(() => endpoint.check()).thenAnswer(
      (_) async => HealthCheckResult(
        status: HealthState.ok,
        serverVersion: '0.1.0',
        apiVersion: 1,
        checkedAt: DateTime.utc(2026, 12),
      ),
    );

    final report = await repository.fetch();

    expect(
      report,
      const HealthReport(
        databaseOk: true,
        serverVersion: '0.1.0',
        apiVersion: 1,
      ),
    );
  });

  test('maps a degraded result to a report without database', () async {
    when(() => endpoint.check()).thenAnswer(
      (_) async => HealthCheckResult(
        status: HealthState.degraded,
        serverVersion: '0.1.0',
        apiVersion: 1,
        checkedAt: DateTime.utc(2026, 12),
      ),
    );

    final report = await repository.fetch();

    expect(report.databaseOk, isFalse);
  });

  for (final entry in <String, Object>{
    'server error': ServerpodClientInternalServerError(),
    'rate limit': ServerpodClientUnknownHttpException('Too many requests', 429),
    'network error': const ServerpodClientNetworkException('offline'),
    'unexpected error': Exception('connection refused'),
    'timeout': TimeoutException('no answer'),
  }.entries) {
    test('turns ${entry.key} into an unreachable server', () async {
      when(() => endpoint.check()).thenThrow(entry.value);

      expect(repository.fetch(), throwsA(isA<ServerUnreachable>()));
    });
  }
}
