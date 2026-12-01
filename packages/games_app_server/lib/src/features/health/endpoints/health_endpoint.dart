import 'package:games_app_server/src/features/health/data/session_database_probe.dart';
import 'package:games_app_server/src/features/health/domain/health_service.dart';
import 'package:games_app_server/src/features/health/domain/server_version.dart';
import 'package:games_app_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart' hide HealthCheckResult;

class HealthEndpoint extends Endpoint {
  Future<HealthCheckResult> check(Session session) {
    return HealthService(
      probe: sessionDatabaseProbe(session),
      serverVersion: serverVersion,
    ).check();
  }
}
