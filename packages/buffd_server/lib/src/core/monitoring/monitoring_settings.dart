import 'package:buffd_server/src/features/health/domain/server_version.dart';

class MonitoringSettings {
  const MonitoringSettings({
    required this.dsn,
    required this.environment,
    required this.release,
    required this.sendsTestError,
  });

  factory MonitoringSettings.fromEnvironment(
    Map<String, String> environment, {
    required String runMode,
  }) => MonitoringSettings(
    dsn: environment['SENTRY_DSN']?.trim() ?? '',
    environment: runMode,
    release: 'buffd-server@$serverVersion',
    sendsTestError: environment['SENTRY_TEST_ERROR'] == 'true',
  );

  final String dsn;
  final String environment;
  final String release;
  final bool sendsTestError;

  bool get enabled => dsn.isNotEmpty;
}
