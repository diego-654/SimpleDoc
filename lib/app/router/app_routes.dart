import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:simple_docs/app/features/home/presentation/pages/home_page.dart';
import 'package:simple_docs/app/features/viewer/presentation/pages/viewer_page.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/viewer',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(path: '/viewer', builder: (context, state) => const ViewerPage()),
  ],
);
