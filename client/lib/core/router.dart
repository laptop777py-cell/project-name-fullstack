import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

/// Routing foundation. Replace placeholder routes as feature screens are migrated.
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const _RoutePlaceholder(title: 'Dashboard')),
    GoRoute(path: '/login', builder: (context, state) => const _RoutePlaceholder(title: 'Login')),
    GoRoute(path: '/habits', builder: (context, state) => const _RoutePlaceholder(title: 'Habits')),
    GoRoute(path: '/focus', builder: (context, state) => const _RoutePlaceholder(title: 'Focus')),
    GoRoute(path: '/tasks', builder: (context, state) => const _RoutePlaceholder(title: 'Tasks')),
    GoRoute(path: '/settings', builder: (context, state) => const _RoutePlaceholder(title: 'Settings')),
  ],
);

class _RoutePlaceholder extends StatelessWidget {
  const _RoutePlaceholder({required this.title});
  final String title;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(child: Text('$title screen migration is planned in the next UI integration step.')),
  );
}
