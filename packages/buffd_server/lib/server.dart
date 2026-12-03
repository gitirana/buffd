import 'dart:io';

import 'package:buffd_server/src/core/logging/json_logger.dart';
import 'package:buffd_server/src/core/logging/request_log_middleware.dart';
import 'package:buffd_server/src/core/monitoring/error_monitoring.dart';
import 'package:buffd_server/src/core/monitoring/monitoring_settings.dart';
import 'package:buffd_server/src/generated/serverpod.dart';

Future<void> run(List<String> args) async {
  final logger = JsonLogger(write: stdout.writeln);
  final pod = Serverpod(
    args,
    experimentalFeatures: ExperimentalFeatures(
      diagnosticEventHandlers: [MonitoringExceptionHandler(logger)],
    ),
  );
  final monitoring = MonitoringSettings.fromEnvironment(
    Platform.environment,
    runMode: pod.runMode,
  );
  await startErrorMonitoring(monitoring);
  pod.server.addMiddleware(requestLogMiddleware(logger));
  await pod.start();
  await sendTestErrorIfAsked(monitoring);
}
