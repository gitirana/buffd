import 'package:meta/meta.dart';

@immutable
class HealthReport {
  const HealthReport({
    required this.databaseOk,
    required this.serverVersion,
    required this.apiVersion,
  });

  final bool databaseOk;
  final String serverVersion;
  final int apiVersion;

  @override
  bool operator ==(Object other) =>
      other is HealthReport &&
      other.databaseOk == databaseOk &&
      other.serverVersion == serverVersion &&
      other.apiVersion == apiVersion;

  @override
  int get hashCode => Object.hash(databaseOk, serverVersion, apiVersion);
}
