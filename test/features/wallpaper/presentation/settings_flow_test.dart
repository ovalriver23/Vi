import 'package:flutter_test/flutter_test.dart';
import 'package:vi/core/strings.dart';

import '../../../helpers/pump_plan.dart';

void main() {
  testWidgets('settings shows wallpaper controls and opens the preview', (
    tester,
  ) async {
    await pumpPlanApp(tester);

    await tester.tap(find.byTooltip(AppStrings.settingsTooltip));
    await settle(tester);

    expect(find.text(AppStrings.daysShownLabel), findsOneWidget);
    expect(find.text(AppStrings.textColorLabel), findsOneWidget);
    expect(find.text(AppStrings.changeBackground), findsOneWidget);

    await tester.tap(find.text(AppStrings.previewButton));
    await settle(tester);

    expect(find.text(AppStrings.previewTitle), findsOneWidget);
  });
}
