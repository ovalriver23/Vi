import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/app/app.dart';
import 'package:vi/core/l10n.dart';
import 'package:vi/features/tasks/data/app_database.dart';
import 'package:vi/features/tasks/data/task_repository.dart';
import 'package:vi/features/tasks/presentation/task_providers.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_settings_repository.dart';

/// Advances the UI with a bounded number of frames.
///
/// We deliberately avoid [WidgetTester.pumpAndSettle]: the plan screen keeps a
/// live drift watch-stream open, so there is always another frame scheduled and
/// `pumpAndSettle` never returns. A few fixed pumps flush the stream's first
/// emission and finish route transitions.
/// The English localized strings, for asserting on visible text in tests.
Future<AppLocalizations> loadEnStrings() =>
    AppLocalizations.delegate.load(const Locale('en'));

Future<void> settle(WidgetTester tester) async {
  await tester.pump();
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Pumps the real app wired to an in-memory database so widget tests never
/// touch the device file system. Returns a repository on the same database for
/// seeding and asserting.
///
/// The provider container is disposed in [addTearDown], which cancels the
/// drift subscriptions. The in-memory database is left to be garbage-collected
/// rather than closed: closing it while a subscription is still tearing down
/// hangs the test, and an in-memory database holds no OS resources.
Future<TaskRepository> pumpPlanApp(WidgetTester tester) async {
  // Each test spins up its own in-memory database; that is intentional, not the
  // accidental double-open the warning is meant to catch.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  // These tests start past onboarding, on the plan screen.
  await WallpaperSettingsRepository(db)
      .save(const WallpaperSettings(onboardingDone: true));

  final container = ProviderContainer(
    overrides: [appDatabaseProvider.overrideWithValue(db)],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const ViApp()),
  );
  await settle(tester);
  return TaskRepository(db);
}
