import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/app/router.dart';
import 'package:vi/core/strings.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_providers.dart';
import 'package:vi/features/wallpaper/rendering/screen_metrics.dart';

/// Shown once on first launch: what Vi does, pick a background, and a pointer
/// to the iOS setup. Finishing (or skipping) sets the onboarding flag, and the
/// router redirect then moves on to the plan.
class OnboardingScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    } else {
      _finish();
    }
  }

  void _finish() =>
      ref.read(wallpaperSettingsActionsProvider).completeOnboarding();

  @override
  Widget build(BuildContext context) {
    final hasBackground =
        ref.watch(wallpaperSettingsProvider).asData?.value.hasBackground ??
        false;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _finish,
                child: const Text(AppStrings.onboardingSkip),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (page) => setState(() => _page = page),
                children: [
                  const _Page(
                    icon: Icons.view_week_outlined,
                    title: AppStrings.onboardingWelcomeTitle,
                    body: AppStrings.onboardingWelcomeBody,
                  ),
                  _Page(
                    icon: Icons.image_outlined,
                    title: AppStrings.onboardingBackgroundTitle,
                    body: AppStrings.onboardingBackgroundBody,
                    action: hasBackground
                        ? const _DoneChip(
                            label: AppStrings.onboardingBackgroundDone,
                          )
                        : FilledButton.tonal(
                            onPressed: () => ref
                                .read(wallpaperSettingsActionsProvider)
                                .changeBackground(
                                  ScreenMetrics.of(context).physicalSize,
                                ),
                            child: const Text(AppStrings.changeBackground),
                          ),
                  ),
                  _Page(
                    icon: Icons.phonelink_setup_outlined,
                    title: AppStrings.onboardingSetupTitle,
                    body: AppStrings.onboardingSetupBody,
                    action: OutlinedButton(
                      onPressed: () => context.push(AppRoutes.setup),
                      child: const Text(AppStrings.onboardingOpenSetup),
                    ),
                  ),
                ],
              ),
            ),
            _Dots(count: 3, active: _page),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _next,
                  child: Text(
                    _page < 2
                        ? AppStrings.onboardingNext
                        : AppStrings.onboardingStart,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Page extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.body,
    this.action,
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 72, color: theme.colorScheme.primary),
          const SizedBox(height: 32),
          Text(
            title,
            style: theme.textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            body,
            style: theme.textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          if (action != null) ...[const SizedBox(height: 24), action!],
        ],
      ),
    );
  }
}

class _DoneChip extends StatelessWidget {
  const new({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Chip(
      avatar: Icon(Icons.check, size: 18, color: colors.onSecondaryContainer),
      label: Text(label),
      backgroundColor: colors.secondaryContainer,
    );
  }
}

class _Dots extends StatelessWidget {
  const new({required this.count, required this.active});

  final int count;
  final int active;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i == active ? colors.primary : colors.outlineVariant,
            ),
          ),
      ],
    );
  }
}
