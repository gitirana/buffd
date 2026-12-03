import 'dart:async';

import 'package:buffd_flutter/core/errors/event_scrubber.dart';
import 'package:buffd_flutter/core/errors/monitoring_settings.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class MonitoringTestError implements Exception {
  const MonitoringTestError();

  @override
  String toString() => 'MonitoringTestError: buffd-app test error';
}

Future<void> runWithErrorMonitoring(
  MonitoringSettings settings,
  FutureOr<void> Function() appRunner,
) async {
  if (!settings.enabled) {
    await appRunner();
    return;
  }
  await SentryFlutter.init(
    (options) => options
      ..dsn = settings.dsn
      ..environment = settings.environment
      ..sendDefaultPii = false
      ..beforeSend = (event, hint) => scrubEvent(event),
    appRunner: appRunner,
  );
  if (settings.sendsTestError) {
    await Sentry.captureException(
      const MonitoringTestError(),
      stackTrace: StackTrace.current,
    );
  }
}
