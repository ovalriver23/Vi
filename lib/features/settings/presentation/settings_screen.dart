import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/app/router.dart';
import 'package:vi/core/strings.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_providers.dart';
import 'package:vi/features/wallpaper/rendering/screen_metrics.dart';

class SettingsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(wallpaperSettingsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settingsTitle)),
      body: settingsAsync.when(
        data: (settings) => _SettingsBody(settings: settings),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('$error')),
      ),
    );
  }
}

class _SettingsBody extends ConsumerWidget {
  const new({required this.settings});

  final WallpaperSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actions = ref.read(wallpaperSettingsActionsProvider);
    final labelStyle = Theme.of(context).textTheme.titleSmall;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text(AppStrings.backgroundSection),
          subtitle: Text(
            settings.hasBackground
                ? AppStrings.backgroundSet
                : AppStrings.backgroundNotSet,
          ),
          trailing: FilledButton.tonal(
            onPressed: () => actions.changeBackground(
              ScreenMetrics.of(context).physicalSize,
            ),
            child: const Text(AppStrings.changeBackground),
          ),
        ),
        const Divider(height: 32),
        Text(AppStrings.daysShownLabel, style: labelStyle),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 5, label: Text('5')),
            ButtonSegment(value: 6, label: Text('6')),
            ButtonSegment(value: 7, label: Text('7')),
          ],
          selected: {settings.daysShown},
          onSelectionChanged: (selection) =>
              actions.setDaysShown(selection.first),
        ),
        const SizedBox(height: 24),
        Text(AppStrings.textColorLabel, style: labelStyle),
        const SizedBox(height: 8),
        SegmentedButton<TextBrightness>(
          segments: const [
            ButtonSegment(
              value: TextBrightness.dark,
              label: Text(AppStrings.brightnessDark),
            ),
            ButtonSegment(
              value: TextBrightness.light,
              label: Text(AppStrings.brightnessLight),
            ),
            ButtonSegment(
              value: TextBrightness.auto,
              label: Text(AppStrings.brightnessAuto),
            ),
          ],
          selected: {settings.textBrightness},
          onSelectionChanged: (selection) =>
              actions.setTextBrightness(selection.first),
        ),
        const SizedBox(height: 24),
        Text(AppStrings.cardOpacityLabel, style: labelStyle),
        _OpacitySlider(
          value: settings.cardOpacity,
          onChanged: actions.setCardOpacity,
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () => context.push(AppRoutes.preview),
          icon: const Icon(Icons.wallpaper_outlined),
          label: const Text(AppStrings.previewButton),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => context.push(AppRoutes.setup),
          icon: const Icon(Icons.phonelink_setup_outlined),
          label: const Text(AppStrings.setupOpen),
        ),
        const SizedBox(height: 24),
        TextButton.icon(
          onPressed: () => context.push(AppRoutes.privacy),
          icon: const Icon(Icons.lock_outline),
          label: const Text(AppStrings.privacyOpen),
        ),
      ],
    );
  }
}

/// A slider that moves smoothly while dragging but only persists the value when
/// the drag ends, so a drag is one database write rather than dozens.
class _OpacitySlider extends StatefulWidget {
  const new({required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  State<_OpacitySlider> createState() => _OpacitySliderState();
}

class _OpacitySliderState extends State<_OpacitySlider> {
  late double _value = widget.value;

  @override
  void didUpdateWidget(_OpacitySlider old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value) _value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Slider(
      value: _value,
      min: 0.3,
      max: 1,
      divisions: 14,
      label: _value.toStringAsFixed(2),
      onChanged: (v) => setState(() => _value = v),
      onChangeEnd: widget.onChanged,
    );
  }
}
