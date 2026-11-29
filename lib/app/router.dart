import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vi/features/settings/presentation/settings_screen.dart';
import 'package:vi/features/tasks/presentation/plan_screen.dart';

abstract final class AppRoutes {
  static const plan = '/';
  static const settings = '/settings';
}

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.plan,
    routes: [
      GoRoute(
        path: AppRoutes.plan,
        builder: (context, state) => const PlanScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
