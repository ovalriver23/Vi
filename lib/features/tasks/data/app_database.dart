import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// The stored shape of a task. The generated row class is named `TaskRow` so it
/// does not clash with the domain `Task`; the repository maps between them.
///
/// `day` is the `yyyymmdd` integer from `LocalDate`, and `startMinute` /
/// `endMinute` are minutes since midnight — see the core value types for why
/// dates and times are stored as plain integers rather than `DateTime`.
@DataClassName('TaskRow')
class Tasks extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  IntColumn get day => integer()();
  IntColumn get startMinute => integer().nullable()();
  IntColumn get endMinute => integer().nullable()();
  IntColumn get colorIndex => integer().withDefault(const Constant(0))();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// The lock-screen settings, kept as a single row (id 0). The generated row
/// class is `WallpaperSettingsRow`; the repository maps it to the domain
/// `WallpaperSettings`. `textBrightness` is stored as the enum index.
@DataClassName('WallpaperSettingsRow')
class WallpaperSettingsItems extends Table {
  IntColumn get id => integer().withDefault(const Constant(0))();
  IntColumn get daysShown => integer().withDefault(const Constant(7))();
  IntColumn get weekStart =>
      integer().withDefault(const Constant(DateTime.monday))();
  TextColumn get backgroundPath => text().nullable()();
  IntColumn get textBrightness => integer().withDefault(const Constant(2))();
  RealColumn get cardOpacity => real().withDefault(const Constant(0.75))();
  BoolColumn get onboardingDone =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  String get tableName => 'wallpaper_settings';
}

@DriftDatabase(tables: [Tasks, WallpaperSettingsItems])
class AppDatabase extends _$AppDatabase {
  /// Opens the on-device database file. Used by the app.
  new() : super(driftDatabase(name: 'vi'));

  /// Opens the database on a caller-provided executor, e.g. an in-memory one
  /// in tests (`NativeDatabase.memory()`).
  new forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // v2 added the wallpaper settings table.
      if (from < 2) {
        await m.createTable(wallpaperSettingsItems);
      }
      // v3 added the onboarding flag to the settings row.
      if (from < 3) {
        await m.addColumn(
          wallpaperSettingsItems,
          wallpaperSettingsItems.onboardingDone,
        );
      }
    },
  );
}
