import 'package:buffd_flutter/app/blank_screen.dart';
import 'package:buffd_flutter/core/auth/auth.dart';
import 'package:buffd_flutter/features/health/health.dart';
import 'package:buffd_flutter/features/home/home.dart';
import 'package:go_router/go_router.dart';

const startPath = '/';
const welcomePath = '/boas-vindas';
const termsPath = '/novo-aceite';
const setupPath = '/configuracao-inicial';

const Set<String> _publicPaths = {welcomePath, healthPath};
const Set<String> _entryPaths = {startPath, welcomePath, termsPath, setupPath};

final List<GoRoute> entryRoutes = [
  for (final path in _entryPaths)
    GoRoute(path: path, builder: (context, state) => const BlankScreen()),
];

String? redirectFor(AuthStatus? status, String location) {
  final destination = _destinationOf(status, location);
  return destination == location ? null : destination;
}

String _destinationOf(AuthStatus? status, String location) {
  if (location == healthPath) return location;
  return switch (status) {
    null => startPath,
    AuthStatus.signedOut =>
      _publicPaths.contains(location) ? location : welcomePath,
    AuthStatus.termsPending => termsPath,
    AuthStatus.profileMissing => setupPath,
    AuthStatus.ready => _entryPaths.contains(location) ? homePath : location,
  };
}
