import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/notices/presentation/screens/notices_screen.dart';
import 'routes_name.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RoutesName.notices,
  routes: [
    GoRoute(
      path: RoutesName.notices,
      builder: (context, state) => const NoticesScreen(),
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('${state.uri}'))),
);
