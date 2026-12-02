import 'package:buffd_flutter/features/health/health.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final router = GoRouter(initialLocation: healthPath, routes: [healthRoute]);
  ref.onDispose(router.dispose);
  return router;
}
