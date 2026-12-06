import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';

part 'auth_storage_provider.g.dart';

@Riverpod(keepAlive: true)
ClientAuthSuccessStorage authSuccessStorage(Ref ref) =>
    SecureClientAuthSuccessStorage();
