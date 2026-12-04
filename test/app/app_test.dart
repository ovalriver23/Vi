import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/core/strings.dart';

import '../helpers/pump_plan.dart';

void main() {
  testWidgets('starts on the plan screen with an empty day', (tester) async {
    await pumpPlanApp(tester);

    expect(find.text(AppStrings.weekdaysShort.first), findsOneWidget);
    expect(find.text(AppStrings.planEmpty), findsOneWidget);
  });

  testWidgets('opens settings and goes back', (tester) async {
    await pumpPlanApp(tester);

    await tester.tap(find.byTooltip(AppStrings.settingsTooltip));
    await settle(tester);
    expect(find.text(AppStrings.settingsTitle), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(find.text(AppStrings.planEmpty), findsOneWidget);
  });
}
