import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/app/palette.dart';
import 'package:vi/app/router.dart';
import 'package:vi/core/calendar_names.dart';
import 'package:vi/core/l10n.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/core/minutes.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/tasks/presentation/task_actions.dart';
import 'package:vi/features/tasks/presentation/task_edit_sheet.dart';
import 'package:vi/features/tasks/presentation/task_providers.dart';

/// The week view: a Monday–Sunday strip to pick a day, and the selected day's
/// tasks below it.
class PlanScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDay = ref.watch(selectedDayProvider);
    final weekStart = ref.watch(visibleWeekStartProvider);
    final tasks = ref.watch(weekTasksProvider).asData?.value ?? const <Task>[];

    final dayTasks = tasks.where((t) => t.day == selectedDay).toList();
    final daysWithTasks = {for (final t in tasks) t.day};
    final controller = ref.read(selectedDayProvider.notifier);
    final actions = ref.read(taskActionsProvider);
    final l10n = context.l10n;
    final languageCode = Localizations.localeOf(context).languageCode;

    Future<void> deleteWithUndo(Task task) async {
      await actions.delete(task.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.taskDeleted),
            action: SnackBarAction(
              label: l10n.undo,
              onPressed: () => actions.restore(task),
            ),
          ),
        );
    }

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.addTask,
        onPressed: () => TaskEditSheet.show(context, day: selectedDay),
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text(
          monthYear(selectedDay.month, selectedDay.year, languageCode),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.today_outlined),
            tooltip: l10n.jumpToToday,
            onPressed: controller.goToToday,
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: l10n.settingsTooltip,
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      body: Column(
        children: [
          _WeekStrip(
            weekStart: weekStart,
            selectedDay: selectedDay,
            today: LocalDate.today(),
            daysWithTasks: daysWithTasks,
            onSelect: controller.select,
            onPrevious: controller.goToPreviousWeek,
            onNext: controller.goToNextWeek,
          ),
          const Divider(height: 1),
          Expanded(
            child: dayTasks.isEmpty
                ? const _EmptyDay()
                : _DayTaskList(
                    tasks: dayTasks,
                    onEdit: (task) => TaskEditSheet.show(
                      context,
                      day: selectedDay,
                      task: task,
                    ),
                    onToggle: (task) => actions.toggleDone(task.id),
                    onDelete: deleteWithUndo,
                  ),
          ),
        ],
      ),
    );
  }
}

class _WeekStrip extends StatelessWidget {
  const new({
    required this.weekStart,
    required this.selectedDay,
    required this.today,
    required this.daysWithTasks,
    required this.onSelect,
    required this.onPrevious,
    required this.onNext,
  });

  final LocalDate weekStart;
  final LocalDate selectedDay;
  final LocalDate today;
  final Set<LocalDate> daysWithTasks;
  final ValueChanged<LocalDate> onSelect;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final days = [for (var i = 0; i < 7; i++) weekStart.addDays(i)];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            tooltip: l10n.previousWeek,
            onPressed: onPrevious,
          ),
          for (final day in days)
            Expanded(
              child: _DayCell(
                day: day,
                isSelected: day == selectedDay,
                isToday: day == today,
                hasTasks: daysWithTasks.contains(day),
                onTap: () => onSelect(day),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            tooltip: l10n.nextWeek,
            onPressed: onNext,
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const new({
    required this.day,
    required this.isSelected,
    required this.isToday,
    required this.hasTasks,
    required this.onTap,
  });

  final LocalDate day;
  final bool isSelected;
  final bool isToday;
  final bool hasTasks;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final labelColor = isSelected
        ? colors.onPrimary
        : (isToday ? colors.primary : colors.onSurface);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              weekdaysShort(
                Localizations.localeOf(context).languageCode,
              )[day.weekday - 1],
              style: TextStyle(fontSize: 12, color: labelColor),
            ),
            const SizedBox(height: 4),
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? colors.primary : null,
                shape: BoxShape.circle,
              ),
              child: Text(
                '${day.day}',
                style: TextStyle(
                  color: labelColor,
                  fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            const SizedBox(height: 4),
            _TaskDot(visible: hasTasks, color: colors.primary),
          ],
        ),
      ),
    );
  }
}

class _TaskDot extends StatelessWidget {
  const new({required this.visible, required this.color});

  final bool visible;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 6,
      width: 6,
      child: visible
          ? DecoratedBox(
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            )
          : null,
    );
  }
}

class _DayTaskList extends StatelessWidget {
  const new({
    required this.tasks,
    required this.onEdit,
    required this.onToggle,
    required this.onDelete,
  });

  final List<Task> tasks;
  final ValueChanged<Task> onEdit;
  final ValueChanged<Task> onToggle;
  final ValueChanged<Task> onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Dismissible(
          key: ValueKey(task.id),
          direction: DismissDirection.endToStart,
          background: const _DeleteBackground(),
          // Delete through the repository and let the stream remove the row,
          // rather than dismissing the widget ourselves (which would leave a
          // dismissed item in the tree until the stream catches up).
          confirmDismiss: (_) async {
            onDelete(task);
            return false;
          },
          child: _TaskTile(
            task: task,
            onTap: () => onEdit(task),
            onToggle: () => onToggle(task),
          ),
        );
      },
    );
  }
}

class _DeleteBackground extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      color: colors.errorContainer,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 24),
      child: Icon(Icons.delete_outline, color: colors.onErrorContainer),
    );
  }
}

class _TaskTile extends StatelessWidget {
  const new({required this.task, required this.onTap, required this.onToggle});

  final Task task;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  String get _timeLabel {
    final start = task.startMinute;
    if (start == null) return '';
    final end = task.endMinute;
    final startText = Minutes.format(start);
    return end == null ? startText : '$startText – ${Minutes.format(end)}';
  }

  @override
  Widget build(BuildContext context) {
    final time = _timeLabel;
    return ListTile(
      onTap: onTap,
      leading: _ColorSwatch(colorIndex: task.colorIndex),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: task.isDone ? TextDecoration.lineThrough : null,
          color: task.isDone ? Theme.of(context).disabledColor : null,
        ),
      ),
      subtitle: time.isEmpty ? null : Text(time),
      trailing: IconButton(
        icon: Icon(
          task.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
          color: task.isDone ? Theme.of(context).colorScheme.primary : null,
        ),
        onPressed: onToggle,
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const new({required this.colorIndex});

  final int colorIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: AppPalette.byIndex(colorIndex),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _EmptyDay extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.planEmpty, style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              l10n.planEmptyHint,
              style: textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
