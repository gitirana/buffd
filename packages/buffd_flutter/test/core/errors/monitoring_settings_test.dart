import 'package:buffd_flutter/core/errors/monitoring_settings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('is off without a DSN', () {
    const settings = MonitoringSettings(
      dsn: '',
      environment: 'staging',
      sendsTestError: true,
    );

    expect(settings.enabled, isFalse);
    expect(settings.sendsTestError, isTrue);
  });

  test('is on with a DSN', () {
    const settings = MonitoringSettings(
      dsn: 'https://key@o1.ingest.sentry.io/3',
      environment: 'staging',
      sendsTestError: false,
    );

    expect(settings.enabled, isTrue);
  });

  test('the build defaults keep monitoring off in staging', () {
    const settings = MonitoringSettings.fromDefines();

    expect(settings.enabled, isFalse);
    expect(settings.environment, 'staging');
    expect(settings.sendsTestError, isFalse);
  });
}
