import 'package:buffd_client/buffd_client.dart';
import 'package:buffd_flutter/core/auth/auth_storage_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

part 'api_client_provider.g.dart';

const apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://localhost:8080/',
);

@Riverpod(keepAlive: true)
Client apiClient(Ref ref) {
  final client = Client(apiUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager(
      storage: ref.watch(authSuccessStorageProvider),
    );
  ref.onDispose(client.close);
  return client;
}
