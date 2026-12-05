import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_plan.dart';

void main() {
  testWidgets('settings shows wallpaper controls and opens the preview', (
    tester,
  ) async {
    await pumpPlanApp(tester);
    final l10n = await loadEnStrings();

    await tester.tap(find.byTooltip(l10n.settingsTooltip));
    await settle(tester);

    expect(find.text(l10n.daysShownLabel), findsOneWidget);
    expect(find.text(l10n.textColorLabel), findsOneWidget);
    expect(find.text(l10n.changeBackground), findsOneWidget);

    await tester.tap(find.text(l10n.previewButton));
    await settle(tester);

    expect(find.text(l10n.previewTitle), findsOneWidget);
  });
}
