// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallpaper_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(wallpaperSettingsRepository)
final wallpaperSettingsRepositoryProvider =
    WallpaperSettingsRepositoryProvider._();

final class WallpaperSettingsRepositoryProvider
    extends
        $FunctionalProvider<
          WallpaperSettingsRepository,
          WallpaperSettingsRepository,
          WallpaperSettingsRepository
        >
    with $Provider<WallpaperSettingsRepository> {
  WallpaperSettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wallpaperSettingsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wallpaperSettingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<WallpaperSettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WallpaperSettingsRepository create(Ref ref) {
    return wallpaperSettingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WallpaperSettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WallpaperSettingsRepository>(value),
    );
  }
}

String _$wallpaperSettingsRepositoryHash() =>
    r'0b735c92719474857cd3cb7a3346e07ae16f7ddb';

@ProviderFor(wallpaperRenderer)
final wallpaperRendererProvider = WallpaperRendererProvider._();

final class WallpaperRendererProvider
    extends
        $FunctionalProvider<
          WallpaperRenderer,
          WallpaperRenderer,
          WallpaperRenderer
        >
    with $Provider<WallpaperRenderer> {
  WallpaperRendererProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wallpaperRendererProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wallpaperRendererHash();

  @$internal
  @override
  $ProviderElement<WallpaperRenderer> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WallpaperRenderer create(Ref ref) {
    return wallpaperRenderer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WallpaperRenderer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WallpaperRenderer>(value),
    );
  }
}

String _$wallpaperRendererHash() => r'4e6a1b308cfec52cd2e99d59165518cf36f2af7d';

@ProviderFor(backgroundImageStore)
final backgroundImageStoreProvider = BackgroundImageStoreProvider._();

final class BackgroundImageStoreProvider
    extends
        $FunctionalProvider<
          BackgroundImageStore,
          BackgroundImageStore,
          BackgroundImageStore
        >
    with $Provider<BackgroundImageStore> {
  BackgroundImageStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backgroundImageStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backgroundImageStoreHash();

  @$internal
  @override
  $ProviderElement<BackgroundImageStore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BackgroundImageStore create(Ref ref) {
    return backgroundImageStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackgroundImageStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackgroundImageStore>(value),
    );
  }
}

String _$backgroundImageStoreHash() =>
    r'a5e90bbb9e213051ab46ab68a92bf1bd15b09f4e';

/// The live wallpaper settings (defaults until the user saves anything). Kept
/// alive because the generator (and preview/settings) watch it continuously.

@ProviderFor(wallpaperSettings)
final wallpaperSettingsProvider = WallpaperSettingsProvider._();

/// The live wallpaper settings (defaults until the user saves anything). Kept
/// alive because the generator (and preview/settings) watch it continuously.

final class WallpaperSettingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<WallpaperSettings>,
          WallpaperSettings,
          Stream<WallpaperSettings>
        >
    with
        $FutureModifier<WallpaperSettings>,
        $StreamProvider<WallpaperSettings> {
  /// The live wallpaper settings (defaults until the user saves anything). Kept
  /// alive because the generator (and preview/settings) watch it continuously.
  WallpaperSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wallpaperSettingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wallpaperSettingsHash();

  @$internal
  @override
  $StreamProviderElement<WallpaperSettings> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<WallpaperSettings> create(Ref ref) {
    return wallpaperSettings(ref);
  }
}

String _$wallpaperSettingsHash() => r'a09cd84da0f0d6575ade59482262b06369ec9a66';

@ProviderFor(wallpaperSettingsActions)
final wallpaperSettingsActionsProvider = WallpaperSettingsActionsProvider._();

final class WallpaperSettingsActionsProvider
    extends
        $FunctionalProvider<
          WallpaperSettingsActions,
          WallpaperSettingsActions,
          WallpaperSettingsActions
        >
    with $Provider<WallpaperSettingsActions> {
  WallpaperSettingsActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wallpaperSettingsActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wallpaperSettingsActionsHash();

  @$internal
  @override
  $ProviderElement<WallpaperSettingsActions> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WallpaperSettingsActions create(Ref ref) {
    return wallpaperSettingsActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WallpaperSettingsActions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WallpaperSettingsActions>(value),
    );
  }
}

String _$wallpaperSettingsActionsHash() =>
    r'dbe7b38f52dcba3a76c82892bf31a79cf1ad1892';

/// Tasks of the current real-world week, used by the preview and (later) the
/// generator. Independent of the plan screen's selected day. Kept alive so the
/// generator can watch it without the stream churning on navigation.

@ProviderFor(currentWeekTasks)
final currentWeekTasksProvider = CurrentWeekTasksProvider._();

/// Tasks of the current real-world week, used by the preview and (later) the
/// generator. Independent of the plan screen's selected day. Kept alive so the
/// generator can watch it without the stream churning on navigation.

final class CurrentWeekTasksProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Task>>,
          List<Task>,
          Stream<List<Task>>
        >
    with $FutureModifier<List<Task>>, $StreamProvider<List<Task>> {
  /// Tasks of the current real-world week, used by the preview and (later) the
  /// generator. Independent of the plan screen's selected day. Kept alive so the
  /// generator can watch it without the stream churning on navigation.
  CurrentWeekTasksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentWeekTasksProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentWeekTasksHash();

  @$internal
  @override
  $StreamProviderElement<List<Task>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Task>> create(Ref ref) {
    return currentWeekTasks(ref);
  }
}

String _$currentWeekTasksHash() => r'efe8df9b8f424154569c6e636b3e19928741a55d';

/// The decoded background image for the current settings, or null if none is
/// set or it fails to load.

@ProviderFor(backgroundImage)
final backgroundImageProvider = BackgroundImageProvider._();

/// The decoded background image for the current settings, or null if none is
/// set or it fails to load.

final class BackgroundImageProvider
    extends
        $FunctionalProvider<
          AsyncValue<ui.Image?>,
          ui.Image?,
          FutureOr<ui.Image?>
        >
    with $FutureModifier<ui.Image?>, $FutureProvider<ui.Image?> {
  /// The decoded background image for the current settings, or null if none is
  /// set or it fails to load.
  BackgroundImageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backgroundImageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backgroundImageHash();

  @$internal
  @override
  $FutureProviderElement<ui.Image?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<ui.Image?> create(Ref ref) {
    return backgroundImage(ref);
  }
}

String _$backgroundImageHash() => r'0c7c84b966c1b93337c28d31b23307b190424a2b';

/// Whether today's lock-screen image has been generated yet. The setup screen
/// watches this and refreshes it when the user taps "Test it".

@ProviderFor(todayWallpaperReady)
final todayWallpaperReadyProvider = TodayWallpaperReadyProvider._();

/// Whether today's lock-screen image has been generated yet. The setup screen
/// watches this and refreshes it when the user taps "Test it".

final class TodayWallpaperReadyProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Whether today's lock-screen image has been generated yet. The setup screen
  /// watches this and refreshes it when the user taps "Test it".
  TodayWallpaperReadyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayWallpaperReadyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayWallpaperReadyHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return todayWallpaperReady(ref);
  }
}

String _$todayWallpaperReadyHash() =>
    r'cb23d09f639a41339d77af0f842e07ff34901a80';
