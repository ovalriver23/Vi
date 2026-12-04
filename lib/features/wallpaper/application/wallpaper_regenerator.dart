import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/wallpaper/application/wallpaper_generator_provider.dart';
import 'package:vi/features/wallpaper/presentation/wallpaper_providers.dart';

/// Keeps the lock-screen images up to date on its own, so no screen ever has to
/// call "update wallpaper" by hand. It regenerates:
/// - once at startup,
/// - after a short debounce whenever tasks or settings change,
/// - when the app returns to the foreground on a new day, so "today" moves even
///   if nothing was edited.
///
/// It wraps the app (only from `main`), so widget tests that mount the app
/// directly never trigger file IO or timers.
class WallpaperRegenerator extends ConsumerStatefulWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<WallpaperRegenerator> createState() =>
      _WallpaperRegeneratorState();
}

class _WallpaperRegeneratorState extends ConsumerState<WallpaperRegenerator> {
  static const _debounce = Duration(seconds: 1);

  Timer? _timer;
  AppLifecycleListener? _lifecycle;
  final _subscriptions = <ProviderSubscription<Object?>>[];
  LocalDate? _lastRenderedOn;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _onResume);
    _subscriptions
      ..add(ref.listenManual(currentWeekTasksProvider, (_, _) => _schedule()))
      ..add(ref.listenManual(wallpaperSettingsProvider, (_, _) => _schedule()));
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => unawaited(_regenerate()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _lifecycle?.dispose();
    for (final subscription in _subscriptions) {
      subscription.close();
    }
    super.dispose();
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(_debounce, () => unawaited(_regenerate()));
  }

  void _onResume() {
    if (_lastRenderedOn != LocalDate.today()) unawaited(_regenerate());
  }

  Future<void> _regenerate() async {
    if (_running) return;
    _running = true;
    final today = LocalDate.today();
    try {
      await ref.read(wallpaperGeneratorProvider).regenerate(today);
      _lastRenderedOn = today;
    } on Object {
      // Best-effort: a missing background or unavailable path just means no
      // image this round; the next change or launch tries again.
    } finally {
      _running = false;
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
