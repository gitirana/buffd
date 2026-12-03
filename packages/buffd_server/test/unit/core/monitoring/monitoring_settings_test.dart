import 'package:buffd_server/src/core/monitoring/monitoring_settings.dart';
import 'package:test/test.dart';

void main() {
  test('is off without SENTRY_DSN', () {
    final settings = MonitoringSettings.fromEnvironment(
      const {},
      runMode: 'staging',
    );

    expect(settings.enabled, isFalse);
  });

  test('is off with an empty SENTRY_DSN', () {
    final settings = MonitoringSettings.fromEnvironment(
      const {'SENTRY_DSN': '  '},
      runMode: 'staging',
    );

    expect(settings.enabled, isFalse);
  });

  test('uses the DSN, the run mode and the server release', () {
    final settings = MonitoringSettings.fromEnvironment(
      const {'SENTRY_DSN': 'https://key@o1.ingest.sentry.io/2'},
      runMode: 'staging',
    );

    expect(settings.enabled, isTrue);
    expect(settings.dsn, 'https://key@o1.ingest.sentry.io/2');
    expect(settings.environment, 'staging');
    expect(settings.release, startsWith('buffd-server@'));
    expect(settings.sendsTestError, isFalse);
  });

  test('sends the test error only when SENTRY_TEST_ERROR is true', () {
    MonitoringSettings withTestError(String value) =>
        MonitoringSettings.fromEnvironment({
          'SENTRY_DSN': 'https://key@o1.ingest.sentry.io/2',
          'SENTRY_TEST_ERROR': value,
        }, runMode: 'staging');

    expect(withTestError('true').sendsTestError, isTrue);
    expect(withTestError('false').sendsTestError, isFalse);
    expect(withTestError('1').sendsTestError, isFalse);
  });
}
