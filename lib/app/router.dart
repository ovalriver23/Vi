import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vi/features/settings/presentation/privacy_screen.dart';
import 'package:vi/features/settings/presentation/settings_screen.dart';
import 'package:vi/features/tasks/presentation/plan_screen.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_preview_screen.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_setup_screen.dart';

abstract final class AppRoutes {
  static const plan = '/';
  static const settings = '/settings';
  static const preview = '/preview';
  static const setup = '/setup';
  static const privacy = '/privacy';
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
      GoRoute(
        path: AppRoutes.preview,
        builder: (context, state) => const WallpaperPreviewScreen(),
      ),
      GoRoute(
        path: AppRoutes.setup,
        builder: (context, state) => const WallpaperSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.privacy,
        builder: (context, state) => const PrivacyScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
