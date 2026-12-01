import 'package:games_app_client/games_app_client.dart';
import 'package:games_app_flutter/features/health/domain/health_report.dart';
import 'package:games_app_flutter/features/health/domain/health_repository.dart';

class HealthRepositoryImpl implements HealthRepository {
  HealthRepositoryImpl(this._endpoint);

  final EndpointHealth _endpoint;

  @override
  Future<HealthReport> fetch() async {
    try {
      final result = await _endpoint.check();
      return HealthReport(
        databaseOk: result.status == HealthState.ok,
        serverVersion: result.serverVersion,
        apiVersion: result.apiVersion,
      );
    } on Object {
      throw const ServerUnreachable();
    }
  }
}
