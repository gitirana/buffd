import 'package:meta/meta.dart';

@immutable
sealed class ServerHealth {
  const ServerHealth();

  const factory ServerHealth.checking() = ServerHealthChecking;

  const factory ServerHealth.available({required String serverVersion}) =
      ServerHealthAvailable;

  const factory ServerHealth.unavailable() = ServerHealthUnavailable;

  const factory ServerHealth.incompatible({required int serverApiVersion}) =
      ServerHealthIncompatible;
}

@immutable
final class ServerHealthChecking extends ServerHealth {
  const ServerHealthChecking();

  @override
  bool operator ==(Object other) => other is ServerHealthChecking;

  @override
  int get hashCode => (ServerHealthChecking).hashCode;
}

@immutable
final class ServerHealthAvailable extends ServerHealth {
  const ServerHealthAvailable({required this.serverVersion});

  final String serverVersion;

  @override
  bool operator ==(Object other) =>
      other is ServerHealthAvailable && other.serverVersion == serverVersion;

  @override
  int get hashCode => Object.hash(ServerHealthAvailable, serverVersion);
}

@immutable
final class ServerHealthUnavailable extends ServerHealth {
  const ServerHealthUnavailable();

  @override
  bool operator ==(Object other) => other is ServerHealthUnavailable;

  @override
  int get hashCode => (ServerHealthUnavailable).hashCode;
}

@immutable
final class ServerHealthIncompatible extends ServerHealth {
  const ServerHealthIncompatible({required this.serverApiVersion});

  final int serverApiVersion;

  @override
  bool operator ==(Object other) =>
      other is ServerHealthIncompatible &&
      other.serverApiVersion == serverApiVersion;

  @override
  int get hashCode => Object.hash(ServerHealthIncompatible, serverApiVersion);
}
