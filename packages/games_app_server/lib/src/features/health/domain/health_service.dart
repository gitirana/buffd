import 'package:games_app_server/src/features/health/domain/database_probe.dart';
import 'package:games_app_server/src/generated/protocol.dart';

class HealthService {
  HealthService({
    required this._probe,
    required this._serverVersion,
    DateTime Function()? clock,
  }) : _clock = clock ?? (() => DateTime.now().toUtc());

  static const apiVersion = 1;

  final DatabaseProbe _probe;
  final String _serverVersion;
  final DateTime Function() _clock;

  Future<HealthCheckResult> check() async {
    return HealthCheckResult(
      status: await _databaseState(),
      serverVersion: _serverVersion,
      apiVersion: apiVersion,
      checkedAt: _clock(),
    );
  }

  Future<HealthState> _databaseState() async {
    try {
      final reachable = await _probe();
      return reachable ? HealthState.ok : HealthState.degraded;
    } on Object {
      return HealthState.degraded;
    }
  }
}
