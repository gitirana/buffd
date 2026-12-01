import 'package:games_app_client/games_app_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

part 'api_client_provider.g.dart';

const apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://localhost:8080/',
);

@Riverpod(keepAlive: true)
Client apiClient(Ref ref) {
  final client = Client(apiUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor();
  ref.onDispose(client.close);
  return client;
}
