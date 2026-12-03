class MonitoringSettings {
  const MonitoringSettings({
    required this.dsn,
    required this.environment,
    required this.sendsTestError,
  });

  const MonitoringSettings.fromDefines()
    : dsn = const String.fromEnvironment('SENTRY_DSN'),
      environment = const String.fromEnvironment(
        'SENTRY_ENVIRONMENT',
        defaultValue: 'staging',
      ),
      sendsTestError = const bool.fromEnvironment('SENTRY_TEST_ERROR');

  final String dsn;
  final String environment;
  final bool sendsTestError;

  bool get enabled => dsn.isNotEmpty;
}
