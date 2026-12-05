import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vi/features/onboarding/presentation/onboarding_screen.dart';
import 'package:vi/features/settings/presentation/privacy_screen.dart';
import 'package:vi/features/settings/presentation/settings_screen.dart';
import 'package:vi/features/tasks/presentation/plan_screen.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_preview_screen.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_providers.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_setup_screen.dart';

abstract final class AppRoutes {
  static const plan = '/';
  static const settings = '/settings';
  static const preview = '/preview';
  static const setup = '/setup';
  static const privacy = '/privacy';
  static const onboarding = '/onboarding';
}

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.plan,
    redirect: (context, state) {
      // Send first-time users to onboarding until they finish it. While
      // settings are still loading, stay put (no flash of the wrong screen).
      final settings = ref.read(wallpaperSettingsProvider).asData?.value;
      if (settings == null) return null;
      final onOnboarding = state.matchedLocation == AppRoutes.onboarding;
      if (!settings.onboardingDone && !onOnboarding) {
        return AppRoutes.onboarding;
      }
      if (settings.onboardingDone && onOnboarding) {
        return AppRoutes.plan;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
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
  // Re-evaluate the redirect when settings load or onboarding completes.
  ref
    ..listen(wallpaperSettingsProvider, (_, _) => router.refresh())
    ..onDispose(router.dispose);
  return router;
});
