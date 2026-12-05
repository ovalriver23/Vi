import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vi/app/palette.dart';
import 'package:vi/core/calendar_names.dart';
import 'package:vi/core/l10n.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/core/minutes.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/tasks/presentation/task_actions.dart';

/// Bottom sheet to create a task (when [task] is null) or edit an existing one.
class TaskEditSheet extends ConsumerStatefulWidget {
  const new({required this.day, this.task, super.key});

  /// The day a new task lands on. Ignored when editing (a task keeps its own).
  final LocalDate day;
  final Task? task;

  /// Opens the sheet, lifted above the keyboard.
  static Future<void> show(
    BuildContext context, {
    required LocalDate day,
    Task? task,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: TaskEditSheet(day: day, task: task),
      ),
    );
  }

  @override
  ConsumerState<TaskEditSheet> createState() => _TaskEditSheetState();
}

class _TaskEditSheetState extends ConsumerState<TaskEditSheet> {
  late final TextEditingController _title;
  late LocalDate _day;
  int? _startMinute;
  int? _endMinute;
  late int _colorIndex;
  String? _titleError;
  String? _timeError;

  bool get _isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    final task = widget.task;
    _title = TextEditingController(text: task?.title ?? '');
    _day = task?.day ?? widget.day;
    _startMinute = task?.startMinute;
    _endMinute = task?.endMinute;
    _colorIndex = task?.colorIndex ?? 0;
  }

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _pickDay() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(_day.year, _day.month, _day.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _day = LocalDate(picked.year, picked.month, picked.day));
    }
  }

  Future<void> _pickTime({required bool isStart}) async {
    final current = isStart ? _startMinute : _endMinute;
    final picked = await showTimePicker(
      context: context,
      initialTime: current != null
          ? TimeOfDay(hour: current ~/ 60, minute: current % 60)
          : const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked == null) return;
    setState(() {
      final minutes = picked.hour * 60 + picked.minute;
      if (isStart) {
        _startMinute = minutes;
      } else {
        _endMinute = minutes;
      }
      _timeError = null;
    });
  }

  void _clearTimes() => setState(() {
    _startMinute = null;
    _endMinute = null;
    _timeError = null;
  });

  Future<void> _submit() async {
    final title = _title.text.trim();
    if (title.isEmpty) {
      setState(() => _titleError = context.l10n.taskTitleRequired);
      return;
    }
    if (!Minutes.isValidRange(_startMinute, _endMinute)) {
      setState(() => _timeError = context.l10n.endBeforeStart);
      return;
    }

    final actions = ref.read(taskActionsProvider);
    final task = widget.task;
    if (task == null) {
      await actions.create(
        title: title,
        day: _day,
        startMinute: _startMinute,
        endMinute: _endMinute,
        colorIndex: _colorIndex,
      );
    } else {
      await actions.save(
        task.copyWith(
          title: title,
          day: _day,
          startMinute: _startMinute,
          endMinute: _endMinute,
          colorIndex: _colorIndex,
        ),
      );
    }
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final task = widget.task;
    if (task == null) return;
    await ref.read(taskActionsProvider).delete(task.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _isEditing ? l10n.editTaskTitle : l10n.newTaskTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                if (_isEditing)
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: l10n.delete,
                    onPressed: _delete,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _title,
              autofocus: !_isEditing,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.taskTitleLabel,
                hintText: l10n.taskTitleHint,
                errorText: _titleError,
              ),
              onChanged: (_) {
                if (_titleError != null) setState(() => _titleError = null);
              },
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 16),
            _DayField(day: _day, onTap: _pickDay),
            const SizedBox(height: 16),
            _TimeFields(
              startMinute: _startMinute,
              endMinute: _endMinute,
              error: _timeError,
              onPickStart: () => _pickTime(isStart: true),
              onPickEnd: () => _pickTime(isStart: false),
              onClear: _clearTimes,
            ),
            const SizedBox(height: 16),
            _ColorPicker(
              selected: _colorIndex,
              onSelect: (i) => setState(() => _colorIndex = i),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(onPressed: _submit, child: Text(l10n.save)),
            ),
          ],
        ),
      ),
    );
  }
}

class _DayField extends StatelessWidget {
  const new({required this.day, required this.onTap});

  final LocalDate day;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final weekday = weekdaysShort(code)[day.weekday - 1];
    final month = monthNames(code)[day.month - 1];
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: const Icon(Icons.calendar_today_outlined),
      label: Text('$weekday, ${day.day} $month ${day.year}'),
    );
  }
}

class _TimeFields extends StatelessWidget {
  const new({
    required this.startMinute,
    required this.endMinute,
    required this.error,
    required this.onPickStart,
    required this.onPickEnd,
    required this.onClear,
  });

  final int? startMinute;
  final int? endMinute;
  final String? error;
  final VoidCallback onPickStart;
  final VoidCallback onPickEnd;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasTime = startMinute != null || endMinute != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: onPickStart,
                child: Text(
                  startMinute == null
                      ? l10n.startTimeLabel
                      : Minutes.format(startMinute!),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton(
                // End needs a start first (see Minutes.isValidRange).
                onPressed: startMinute == null ? null : onPickEnd,
                child: Text(
                  endMinute == null
                      ? l10n.endTimeLabel
                      : Minutes.format(endMinute!),
                ),
              ),
            ),
            if (hasTime)
              IconButton(
                icon: const Icon(Icons.clear),
                tooltip: l10n.clearTime,
                onPressed: onClear,
              ),
          ],
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
      ],
    );
  }
}

class _ColorPicker extends StatelessWidget {
  const new({required this.selected, required this.onSelect});

  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < AppPalette.colors.length; i++)
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _Swatch(
              color: AppPalette.colors[i],
              isSelected: i == selected,
              onTap: () => onSelect(i),
            ),
          ),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const new({
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final border = Theme.of(context).colorScheme.onSurface;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: border, width: 3) : null,
        ),
        child: isSelected ? Icon(Icons.check, size: 18, color: border) : null,
      ),
    );
  }
}
