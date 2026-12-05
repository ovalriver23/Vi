import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/core/calendar_names.dart';

import '../helpers/pump_plan.dart';

void main() {
  testWidgets('starts on the plan screen with an empty day', (tester) async {
    await pumpPlanApp(tester);
    final l10n = await loadEnStrings();

    expect(find.text(weekdaysShort('en').first), findsOneWidget);
    expect(find.text(l10n.planEmpty), findsOneWidget);
  });

  testWidgets('opens settings and goes back', (tester) async {
    await pumpPlanApp(tester);
    final l10n = await loadEnStrings();

    await tester.tap(find.byTooltip(l10n.settingsTooltip));
    await settle(tester);
    expect(find.text(l10n.settingsTitle), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(find.text(l10n.planEmpty), findsOneWidget);
  });
}
