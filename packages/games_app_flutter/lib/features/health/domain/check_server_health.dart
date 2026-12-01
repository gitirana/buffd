import 'dart:async';

import 'package:games_app_flutter/features/health/domain/api_version.dart';
import 'package:games_app_flutter/features/health/domain/health_report.dart';
import 'package:games_app_flutter/features/health/domain/health_repository.dart';
import 'package:games_app_flutter/features/health/domain/server_health.dart';

class CheckServerHealth {
  CheckServerHealth(this._repository, {this.timeout = defaultTimeout});

  static const defaultTimeout = Duration(seconds: 30);

  final HealthRepository _repository;
  final Duration timeout;

  Future<ServerHealth> call() async {
    try {
      final report = await _repository.fetch().timeout(timeout);
      return _healthOf(report);
    } on ServerUnreachable {
      return const ServerHealth.unavailable();
    } on TimeoutException {
      return const ServerHealth.unavailable();
    }
  }

  ServerHealth _healthOf(HealthReport report) {
    if (!report.databaseOk) {
      return const ServerHealth.unavailable();
    }
    if (report.apiVersion != kApiVersion) {
      return ServerHealth.incompatible(serverApiVersion: report.apiVersion);
    }
    return ServerHealth.available(serverVersion: report.serverVersion);
  }
}
