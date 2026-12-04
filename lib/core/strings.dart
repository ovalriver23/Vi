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

  static const onboardingWelcomeTitle = 'Your week, on your lock screen';
  static const onboardingWelcomeBody =
      'Add your tasks in Vi and see the whole week the moment you pick up your '
      'phone — drawn on top of your own wallpaper.';
  static const onboardingBackgroundTitle = 'Pick a background';
  static const onboardingBackgroundBody =
      'Choose one photo to sit behind your plan. It stays private on your '
      'device; you can change it anytime in Settings.';
  static const onboardingBackgroundDone = 'Background chosen';
  static const onboardingSetupTitle = 'Finish on your iPhone';
  static const onboardingSetupBody =
      'iOS needs a one-time Shortcuts setup to apply the image. You can do it '
      'now or later from Settings → Set up lock screen.';
  static const onboardingNext = 'Next';
  static const onboardingSkip = 'Skip';
  static const onboardingStart = 'Get started';
  static const onboardingOpenSetup = 'Open setup guide';

  static const privacyOpen = 'Privacy';
  static const privacyTitle = 'Privacy';
  static const privacyIntro =
      'Vi keeps everything on your device and collects nothing.';
  static const _privacyLocal =
      'Your tasks, settings and chosen background stay in Vi’s private '
      'storage on this device.';
  static const _privacyNoServers =
      'No account, no servers, no cloud, no analytics or tracking.';
  static const _privacyPhoto =
      'Photo access is used only to pick one background image, through the '
      'system picker.';
  static const _privacyDelete = 'Delete the app to remove all of its data.';
  static const List<String> privacyPoints = [
    _privacyLocal,
    _privacyNoServers,
    _privacyPhoto,
    _privacyDelete,
  ];

  static const previewTitle = 'Lock screen preview';
  static const previewButton = 'Preview lock screen';

  static const backgroundSection = 'Background';
  static const changeBackground = 'Change background';
  static const backgroundSet = 'A background is set';
  static const backgroundNotSet = 'No background chosen yet';

  static const setupOpen = 'Set up lock screen (iOS)';
  static const setupTitle = 'Lock screen setup';
  static const setupIntro =
      'iOS does not let apps change the wallpaper directly. Set up two quick '
      'Shortcuts automations once, and Vi keeps your lock screen up to date.';
  static const setupStep1Title = '1. When you close Vi';
  static const setupStep1Body =
      'Shortcuts app → Automation → New → App. Choose Vi and "Is Closed". '
      'Add action "Get Vi wallpaper", then "Set Wallpaper" → Lock Screen. '
      'Turn on "Run Immediately".';
  static const setupStep2Title = '2. Every morning';
  static const setupStep2Body =
      'Add another automation → Time of Day → 00:05. Use the same two actions: '
      '"Get Vi wallpaper" then "Set Wallpaper" → Lock Screen, with '
      '"Run Immediately" on. This moves the highlighted day after midnight.';
  static const setupTest = 'Test it';
  static const setupTestReady = "Today's wallpaper is ready to use.";
  static const setupTestMissing =
      'No wallpaper for today yet. Set a background, add a task, then try '
      'again.';
  static const setupNoBackground =
      'Choose a background first so the lock screen has an image.';

  static const daysShownLabel = 'Days shown';
  static const textColorLabel = 'Text color';
  static const brightnessDark = 'Dark';
  static const brightnessLight = 'Light';
  static const brightnessAuto = 'Auto';
  static const cardOpacityLabel = 'Card opacity';
}
