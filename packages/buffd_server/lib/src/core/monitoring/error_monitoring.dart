import 'dart:async';

import 'package:buffd_server/src/core/logging/json_logger.dart';
import 'package:buffd_server/src/core/monitoring/event_scrubber.dart';
import 'package:buffd_server/src/core/monitoring/monitoring_settings.dart';
import 'package:sentry/sentry.dart';
import 'package:serverpod/serverpod.dart';

class MonitoringTestError implements Exception {
  const MonitoringTestError();

  @override
  String toString() => 'MonitoringTestError: buffd-server test error';
}

Future<void> startErrorMonitoring(MonitoringSettings settings) async {
  if (!settings.enabled) return;
  await Sentry.init(
    (options) => options
      ..dsn = settings.dsn
      ..environment = settings.environment
      ..release = settings.release
      ..sendDefaultPii = false
      ..beforeSend = (event, hint) => scrubEvent(event),
  );
}

Future<void> sendTestErrorIfAsked(MonitoringSettings settings) async {
  if (!settings.enabled || !settings.sendsTestError) return;
  await Sentry.captureException(
    const MonitoringTestError(),
    stackTrace: StackTrace.current,
  );
}

class MonitoringExceptionHandler extends ExceptionHandler {
  MonitoringExceptionHandler(this._logger);

  final JsonLogger _logger;

  @override
  void handleTypedEvent(
    ExceptionEvent event, {
    required OriginSpace space,
    required DiagnosticEventContext context,
  }) {
    _logger.error(error: event.exception);
    if (!Sentry.isEnabled) return;
    unawaited(
      Sentry.captureException(event.exception, stackTrace: event.stackTrace),
    );
  }
}
