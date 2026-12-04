// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallpaper_generator_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(wallpaperGenerator)
final wallpaperGeneratorProvider = WallpaperGeneratorProvider._();

final class WallpaperGeneratorProvider
    extends
        $FunctionalProvider<
          WallpaperGenerator,
          WallpaperGenerator,
          WallpaperGenerator
        >
    with $Provider<WallpaperGenerator> {
  WallpaperGeneratorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wallpaperGeneratorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wallpaperGeneratorHash();

  @$internal
  @override
  $ProviderElement<WallpaperGenerator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WallpaperGenerator create(Ref ref) {
    return wallpaperGenerator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WallpaperGenerator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WallpaperGenerator>(value),
    );
  }
}

String _$wallpaperGeneratorHash() =>
    r'e7a2d47a8f57fb714d9cae89b49732460a8ef242';
