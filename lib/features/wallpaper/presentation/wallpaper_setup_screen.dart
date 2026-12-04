import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/core/strings.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_providers.dart';
import 'package:vi/features/wallpaper/rendering/screen_metrics.dart';

/// Walks the user through the one-time Shortcuts setup that lets iOS apply Vi's
/// image, and lets them confirm today's image exists.
class WallpaperSetupScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasBackground =
        ref.watch(wallpaperSettingsProvider).asData?.value.hasBackground ??
        false;
    final ready = ref.watch(todayWallpaperReadyProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.setupTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(AppStrings.setupIntro),
          const SizedBox(height: 16),
          if (!hasBackground) ...[
            _Banner(
              message: AppStrings.setupNoBackground,
              tone: _Tone.warning,
              action: TextButton(
                onPressed: () => ref
                    .read(wallpaperSettingsActionsProvider)
                    .changeBackground(ScreenMetrics.of(context).physicalSize),
                child: const Text(AppStrings.changeBackground),
              ),
            ),
            const SizedBox(height: 16),
          ],
          const _StepCard(
            title: AppStrings.setupStep1Title,
            body: AppStrings.setupStep1Body,
          ),
          const SizedBox(height: 12),
          const _StepCard(
            title: AppStrings.setupStep2Title,
            body: AppStrings.setupStep2Body,
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => ref.invalidate(todayWallpaperReadyProvider),
            icon: const Icon(Icons.check_circle_outline),
            label: const Text(AppStrings.setupTest),
          ),
          const SizedBox(height: 12),
          switch (ready) {
            AsyncData(:final value) => _Banner(
              message: value
                  ? AppStrings.setupTestReady
                  : AppStrings.setupTestMissing,
              tone: value ? _Tone.success : _Tone.warning,
            ),
            AsyncError() => const _Banner(
              message: AppStrings.setupTestMissing,
              tone: _Tone.warning,
            ),
            _ => const SizedBox(height: 16),
          },
        ],
      ),
    );
  }
}

enum _Tone { success, warning }

class _StepCard extends StatelessWidget {
  const new({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(body, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const new({required this.message, required this.tone, this.action});

  final String message;
  final _Tone tone;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final background = tone == _Tone.success
        ? colors.secondaryContainer
        : colors.errorContainer;
    final foreground = tone == _Tone.success
        ? colors.onSecondaryContainer
        : colors.onErrorContainer;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(message, style: TextStyle(color: foreground)),
          ),
          ?action,
        ],
      ),
    );
  }
}
