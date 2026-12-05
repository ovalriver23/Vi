import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/features/tasks/data/task_repository.dart';
import 'package:vi/features/tasks/domain/task.dart';

import '../../../helpers/pump_plan.dart';

void main() {
  final today = LocalDate.today();

  Future<void> seed(TaskRepository repo, {required String title}) {
    final now = DateTime.utc(2026);
    return repo.add(
      Task(id: title, title: title, day: today, createdAt: now, updatedAt: now),
    );
  }

  testWidgets('adds a task through the sheet', (tester) async {
    await pumpPlanApp(tester);
    final l10n = await loadEnStrings();

    await tester.tap(find.byType(FloatingActionButton));
    await settle(tester);

    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.tap(find.text(l10n.save));
    await settle(tester);

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text(l10n.planEmpty), findsNothing);
  });

  testWidgets('does not add a task with a blank title', (tester) async {
    await pumpPlanApp(tester);
    final l10n = await loadEnStrings();

    await tester.tap(find.byType(FloatingActionButton));
    await settle(tester);
    await tester.tap(find.text(l10n.save));
    await settle(tester);

    expect(find.text(l10n.taskTitleRequired), findsOneWidget);
  });

  testWidgets('completes a task by tapping its toggle', (tester) async {
    final repo = await pumpPlanApp(tester);
    await seed(repo, title: 'Workout');
    await settle(tester);

    expect(find.byIcon(Icons.radio_button_unchecked), findsOneWidget);
    await tester.tap(find.byIcon(Icons.radio_button_unchecked));
    await settle(tester);

    // The toggle icon flips and the title is struck through.
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.byIcon(Icons.radio_button_unchecked), findsNothing);
  });

  testWidgets('edits a task through the sheet', (tester) async {
    final repo = await pumpPlanApp(tester);
    await seed(repo, title: 'Old title');
    await settle(tester);
    final l10n = await loadEnStrings();

    await tester.tap(find.text('Old title'));
    await settle(tester);

    await tester.enterText(find.byType(TextField), 'New title');
    await tester.tap(find.text(l10n.save));
    await settle(tester);

    expect(find.text('New title'), findsOneWidget);
    expect(find.text('Old title'), findsNothing);
  });

  testWidgets('swipe-deletes a task and undoes it', (tester) async {
    final repo = await pumpPlanApp(tester);
    await seed(repo, title: 'Delete me');
    await settle(tester);
    final l10n = await loadEnStrings();

    await tester.drag(find.text('Delete me'), const Offset(-500, 0));
    await settle(tester);

    expect(find.text('Delete me'), findsNothing);
    expect(find.text(l10n.taskDeleted), findsOneWidget);

    await tester.tap(find.text(l10n.undo));
    await settle(tester);

    expect(find.text('Delete me'), findsOneWidget);
  });
}
