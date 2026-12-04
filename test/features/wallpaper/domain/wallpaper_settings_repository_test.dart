import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vi/features/tasks/data/app_database.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings_repository.dart';

void main() {
  late AppDatabase db;
  late WallpaperSettingsRepository repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = WallpaperSettingsRepository(db);
  });

  tearDown(() => db.close());

  test('yields defaults before anything is saved', () async {
    final settings = await repo.watch().first;
    expect(settings.daysShown, 7);
    expect(settings.weekStart, DateTime.monday);
    expect(settings.backgroundPath, isNull);
    expect(settings.textBrightness, TextBrightness.auto);
    expect(settings.cardOpacity, 0.75);
    expect(settings.hasBackground, isFalse);
  });

  test('save then read round-trips every field', () async {
    const updated = WallpaperSettings(
      daysShown: 5,
      backgroundPath: '/docs/bg.png',
      textBrightness: TextBrightness.dark,
      cardOpacity: 0.6,
    );
    await repo.save(updated);

    final read = await repo.read();
    expect(read.daysShown, 5);
    expect(read.backgroundPath, '/docs/bg.png');
    expect(read.textBrightness, TextBrightness.dark);
    expect(read.cardOpacity, 0.6);
    expect(read.hasBackground, isTrue);
  });

  test('save keeps a single row (upsert, not insert)', () async {
    await repo.save(const WallpaperSettings(daysShown: 6));
    await repo.save(const WallpaperSettings(daysShown: 5));

    final rows = await db.select(db.wallpaperSettingsItems).get();
    expect(rows, hasLength(1));
    expect((await repo.read()).daysShown, 5);
  });
}
