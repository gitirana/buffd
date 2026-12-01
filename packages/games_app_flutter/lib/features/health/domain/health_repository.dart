import 'package:games_app_flutter/features/health/domain/health_report.dart';

abstract interface class HealthRepository {
  Future<HealthReport> fetch();
}

class ServerUnreachable implements Exception {
  const ServerUnreachable();
}
