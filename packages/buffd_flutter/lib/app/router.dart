import 'package:buffd_flutter/app/app_shell.dart';
import 'package:buffd_flutter/app/routes.dart';
import 'package:buffd_flutter/core/auth/auth.dart';
import 'package:buffd_flutter/features/health/health.dart';
import 'package:buffd_flutter/features/home/home.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final status = ValueNotifier<AuthStatus?>(null);
  ref.listen(
    authStateProvider,
    (_, next) => status.value = _statusOf(next),
    fireImmediately: true,
  );
  final router = GoRouter(
    initialLocation: startPath,
    refreshListenable: status,
    redirect: (context, state) =>
        redirectFor(status.value, state.matchedLocation),
    routes: [
      ...entryRoutes,
      healthRoute,
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [homeRoute],
      ),
    ],
  );
  ref
    ..onDispose(router.dispose)
    ..onDispose(status.dispose);
  return router;
}

AuthStatus? _statusOf(AsyncValue<AuthStatus> state) =>
    state.hasError && !state.hasValue ? AuthStatus.signedOut : state.value;
