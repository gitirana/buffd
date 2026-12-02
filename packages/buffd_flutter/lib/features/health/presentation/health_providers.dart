import 'dart:async';

import 'package:buffd_flutter/core/network/api_client_provider.dart';
import 'package:buffd_flutter/features/health/data/health_repository_impl.dart';
import 'package:buffd_flutter/features/health/domain/check_server_health.dart';
import 'package:buffd_flutter/features/health/domain/health_repository.dart';
import 'package:buffd_flutter/features/health/domain/server_health.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'health_providers.g.dart';

@riverpod
HealthRepository healthRepository(Ref ref) =>
    HealthRepositoryImpl(ref.watch(apiClientProvider).health);

@riverpod
CheckServerHealth checkServerHealth(Ref ref) =>
    CheckServerHealth(ref.watch(healthRepositoryProvider));

@riverpod
class ServerHealthController extends _$ServerHealthController {
  @override
  ServerHealth build() {
    unawaited(_check());
    return const ServerHealth.checking();
  }

  Future<void> retry() async {
    state = const ServerHealth.checking();
    await _check();
  }

  Future<void> _check() async {
    final health = await ref.read(checkServerHealthProvider).call();
    if (ref.mounted) {
      state = health;
    }
  }
}
