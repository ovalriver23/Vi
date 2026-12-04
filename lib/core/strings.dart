/// All user-facing text lives here so Turkish and English localization can
/// be added later by replacing this one file, without hunting through widgets.
abstract final class AppStrings {
  static const appName = 'Vi';

  static const planEmpty = 'Nothing planned';
  static const planEmptyHint = 'Tasks you add will show up here.';
  static const today = 'Today';
  static const jumpToToday = 'Jump to today';
  static const previousWeek = 'Previous week';
  static const nextWeek = 'Next week';

  /// Monday-first short weekday names, indexed by `weekday - 1`.
  static const weekdaysShort = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  /// Full month names, indexed by `month - 1`.
  static const months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  /// "November 2026" for an app-bar style header.
  static String monthYear(int month, int year) => '${months[month - 1]} $year';

  static const addTask = 'Add task';
  static const newTaskTitle = 'New task';
  static const editTaskTitle = 'Edit task';
  static const taskTitleLabel = 'Title';
  static const taskTitleHint = 'What do you need to do?';
  static const taskTitleRequired = 'Give the task a title';
  static const dayLabel = 'Day';
  static const startTimeLabel = 'Start';
  static const endTimeLabel = 'End';
  static const noTime = 'All day';
  static const clearTime = 'Clear';
  static const endBeforeStart = 'End time must be after the start';
  static const colorLabel = 'Color';
  static const save = 'Save';
  static const delete = 'Delete';
  static const taskDeleted = 'Task deleted';
  static const undo = 'Undo';

  static const settingsTitle = 'Settings';
  static const settingsTooltip = 'Settings';
  static const settingsComingSoon = 'Settings will live here.';
}
