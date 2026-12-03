import 'dart:io';

import 'package:buffd_server/src/core/logging/json_logger.dart';
import 'package:buffd_server/src/core/logging/request_log_middleware.dart';
import 'package:buffd_server/src/core/monitoring/error_monitoring.dart';
import 'package:buffd_server/src/core/monitoring/monitoring_settings.dart';
import 'package:buffd_server/src/core/rate_limit/rate_limit_middleware.dart';
import 'package:buffd_server/src/core/rate_limit/rate_limiter.dart';
import 'package:buffd_server/src/generated/serverpod.dart';

Future<void> run(List<String> args) async {
  final logger = JsonLogger(write: stdout.writeln);
  final pod = buildServerpod(
    args,
    logger: logger,
    rateLimiter: RateLimiter(
      limit: rateLimitFromEnvironment(Platform.environment),
    ),
  );
  final monitoring = MonitoringSettings.fromEnvironment(
    Platform.environment,
    runMode: pod.runMode,
  );
  await startErrorMonitoring(monitoring);
  await pod.start();
  await sendTestErrorIfAsked(monitoring);
}

Serverpod buildServerpod(
  List<String> args, {
  required JsonLogger logger,
  required RateLimiter rateLimiter,
  ServerpodConfig Function(ServerpodConfig)? configOverride,
}) {
  final pod = Serverpod(
    args,
    configOverride: configOverride,
    experimentalFeatures: ExperimentalFeatures(
      diagnosticEventHandlers: [MonitoringExceptionHandler(logger)],
    ),
  );
  pod.server
    ..addMiddleware(requestLogMiddleware(logger))
    ..addMiddleware(rateLimitMiddleware(rateLimiter));
  return pod;
}
