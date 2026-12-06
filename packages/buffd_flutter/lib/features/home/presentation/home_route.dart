import 'package:buffd_flutter/features/home/presentation/home_screen.dart';
import 'package:go_router/go_router.dart';

const homePath = '/inicio';

final homeRoute = GoRoute(
  path: homePath,
  builder: (context, state) => const HomeScreen(),
);
