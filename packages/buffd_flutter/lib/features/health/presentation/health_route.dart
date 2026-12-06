import 'package:buffd_flutter/features/health/presentation/health_screen.dart';
import 'package:go_router/go_router.dart';

const healthPath = '/status';

final healthRoute = GoRoute(
  path: healthPath,
  builder: (context, state) => const HealthScreen(),
);
