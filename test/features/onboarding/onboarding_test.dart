import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vi/app/app.dart';
import 'package:vi/features/tasks/data/app_database.dart';
import 'package:vi/features/tasks/presentation/task_providers.dart';

import '../../helpers/pump_plan.dart';

void main() {
  testWidgets('first launch shows onboarding, then opens the plan', (
    tester,
  ) async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final container = ProviderContainer(
      overrides: [appDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const ViApp()),
    );
    await settle(tester);
    final l10n = await loadEnStrings();

    // A brand-new install (onboardingDone defaults to false) lands here.
    expect(find.text(l10n.onboardingWelcomeTitle), findsOneWidget);

    await tester.tap(find.text(l10n.onboardingSkip));
    await settle(tester);

    // Finishing onboarding redirects to the plan screen.
    expect(find.text(l10n.planEmpty), findsOneWidget);
    expect(find.text(l10n.onboardingWelcomeTitle), findsNothing);
  });
}
