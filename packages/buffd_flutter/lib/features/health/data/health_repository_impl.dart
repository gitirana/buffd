import 'package:buffd_client/buffd_client.dart';
import 'package:buffd_flutter/features/health/domain/health_report.dart';
import 'package:buffd_flutter/features/health/domain/health_repository.dart';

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
