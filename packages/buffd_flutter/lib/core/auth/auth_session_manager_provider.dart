import 'package:buffd_flutter/core/network/api_client_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';

part 'auth_session_manager_provider.g.dart';

@Riverpod(keepAlive: true)
FlutterAuthSessionManager authSessionManager(Ref ref) =>
    ref.watch(apiClientProvider).auth;

@Riverpod(keepAlive: true)
Future<void> sessionRestored(Ref ref) =>
    ref.watch(authSessionManagerProvider).initialize();
