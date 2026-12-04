import 'package:vi/features/tasks/data/app_database.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings.dart';

/// The only code that touches drift for wallpaper settings. Settings live in a
/// single row (id 0); before the user saves anything, [watch] yields defaults.
class WallpaperSettingsRepository {
  new(this._db);

  final AppDatabase _db;

  static const _rowId = 0;

  Stream<WallpaperSettings> watch() {
    final query = _db.select(_db.wallpaperSettingsItems)
      ..where((t) => t.id.equals(_rowId));
    return query.watchSingleOrNull().map(
      (row) => row == null ? const WallpaperSettings() : _toDomain(row),
    );
  }

  /// Reads the current settings once (defaults if nothing has been saved).
  Future<WallpaperSettings> read() async {
    final row = await (_db.select(
      _db.wallpaperSettingsItems,
    )..where((t) => t.id.equals(_rowId))).getSingleOrNull();
    return row == null ? const WallpaperSettings() : _toDomain(row);
  }

  /// Upserts the single settings row.
  Future<void> save(WallpaperSettings settings) => _db
      .into(_db.wallpaperSettingsItems)
      .insertOnConflictUpdate(
        WallpaperSettingsRow(
          id: _rowId,
          daysShown: settings.daysShown,
          weekStart: settings.weekStart,
          backgroundPath: settings.backgroundPath,
          textBrightness: settings.textBrightness.index,
          cardOpacity: settings.cardOpacity,
          onboardingDone: settings.onboardingDone,
        ),
      );

  WallpaperSettings _toDomain(WallpaperSettingsRow row) => WallpaperSettings(
    daysShown: row.daysShown,
    weekStart: row.weekStart,
    backgroundPath: row.backgroundPath,
    textBrightness: TextBrightness.values[row.textBrightness],
    cardOpacity: row.cardOpacity,
    onboardingDone: row.onboardingDone,
  );
}
