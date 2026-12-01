import 'package:games_app_server/src/features/health/domain/health_service.dart';
import 'package:games_app_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 1, 12);

  HealthService serviceWith(Future<bool> Function() probe) {
    return HealthService(
      probe: probe,
      serverVersion: '0.1.0',
      clock: () => now,
    );
  }

  test('reports ok when the database answers', () async {
    final status = await serviceWith(() async => true).check();

    expect(status.status, HealthState.ok);
    expect(status.serverVersion, '0.1.0');
    expect(status.apiVersion, HealthService.apiVersion);
    expect(status.checkedAt, now);
  });

  test('reports degraded when the database does not answer', () async {
    final status = await serviceWith(() async => false).check();

    expect(status.status, HealthState.degraded);
  });

  test('reports degraded when the database probe throws', () async {
    final status = await serviceWith(
      () async => throw Exception('connection refused'),
    ).check();

    expect(status.status, HealthState.degraded);
  });

  test('api version starts at 1', () {
    expect(HealthService.apiVersion, 1);
  });
}
