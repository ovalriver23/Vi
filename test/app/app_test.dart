import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/app/app.dart';
import 'package:vi/core/strings.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: ViApp()));
    await tester.pumpAndSettle();
  }

  testWidgets('starts on the empty plan screen', (tester) async {
    await pumpApp(tester);

    expect(find.text(AppStrings.planTitle), findsOneWidget);
    expect(find.text(AppStrings.planEmpty), findsOneWidget);
  });

  testWidgets('opens settings and goes back', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.byTooltip(AppStrings.settingsTooltip));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.settingsTitle), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.planEmpty), findsOneWidget);
  });
}
