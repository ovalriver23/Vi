// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Vi';

  @override
  String get planEmpty => 'Nothing planned';

  @override
  String get planEmptyHint => 'Tasks you add will show up here.';

  @override
  String get jumpToToday => 'Jump to today';

  @override
  String get previousWeek => 'Previous week';

  @override
  String get nextWeek => 'Next week';

  @override
  String get addTask => 'Add task';

  @override
  String get newTaskTitle => 'New task';

  @override
  String get editTaskTitle => 'Edit task';

  @override
  String get taskTitleLabel => 'Title';

  @override
  String get taskTitleHint => 'What do you need to do?';

  @override
  String get taskTitleRequired => 'Give the task a title';

  @override
  String get startTimeLabel => 'Start';

  @override
  String get endTimeLabel => 'End';

  @override
  String get clearTime => 'Clear';

  @override
  String get endBeforeStart => 'End time must be after the start';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get taskDeleted => 'Task deleted';

  @override
  String get undo => 'Undo';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsTooltip => 'Settings';

  @override
  String get onboardingWelcomeTitle => 'Your week, on your lock screen';

  @override
  String get onboardingWelcomeBody =>
      'Add your tasks in Vi and see the whole week the moment you pick up your phone — drawn on top of your own wallpaper.';

  @override
  String get onboardingBackgroundTitle => 'Pick a background';

  @override
  String get onboardingBackgroundBody =>
      'Choose one photo to sit behind your plan. It stays private on your device; you can change it anytime in Settings.';

  @override
  String get onboardingBackgroundDone => 'Background chosen';

  @override
  String get onboardingSetupTitle => 'Finish on your iPhone';

  @override
  String get onboardingSetupBody =>
      'iOS needs a one-time Shortcuts setup to apply the image. You can do it now or later from Settings → Set up lock screen.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingOpenSetup => 'Open setup guide';

  @override
  String get privacyOpen => 'Privacy';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacyIntro =>
      'Vi keeps everything on your device and collects nothing.';

  @override
  String get privacyLocal =>
      'Your tasks, settings and chosen background stay in Vi’s private storage on this device.';

  @override
  String get privacyNoServers =>
      'No account, no servers, no cloud, no analytics or tracking.';

  @override
  String get privacyPhoto =>
      'Photo access is used only to pick one background image, through the system picker.';

  @override
  String get privacyDelete => 'Delete the app to remove all of its data.';

  @override
  String get previewTitle => 'Lock screen preview';

  @override
  String get previewButton => 'Preview lock screen';

  @override
  String get backgroundSection => 'Background';

  @override
  String get changeBackground => 'Change background';

  @override
  String get backgroundSet => 'A background is set';

  @override
  String get backgroundNotSet => 'No background chosen yet';

  @override
  String get setupOpen => 'Set up lock screen (iOS)';

  @override
  String get setupTitle => 'Lock screen setup';

  @override
  String get setupIntro =>
      'iOS does not let apps change the wallpaper directly. Set up two quick Shortcuts automations once, and Vi keeps your lock screen up to date.';

  @override
  String get setupStep1Title => '1. When you close Vi';

  @override
  String get setupStep1Body =>
      'Shortcuts app → Automation → New → App. Choose Vi and \"Is Closed\". Add action \"Get Vi wallpaper\", then \"Set Wallpaper\" → Lock Screen. Turn on \"Run Immediately\".';

  @override
  String get setupStep2Title => '2. Every morning';

  @override
  String get setupStep2Body =>
      'Add another automation → Time of Day → 00:05. Use the same two actions: \"Get Vi wallpaper\" then \"Set Wallpaper\" → Lock Screen, with \"Run Immediately\" on. This moves the highlighted day after midnight.';

  @override
  String get setupTest => 'Test it';

  @override
  String get setupTestReady => 'Today\'s wallpaper is ready to use.';

  @override
  String get setupTestMissing =>
      'No wallpaper for today yet. Set a background, add a task, then try again.';

  @override
  String get setupNoBackground =>
      'Choose a background first so the lock screen has an image.';

  @override
  String get daysShownLabel => 'Days shown';

  @override
  String get textColorLabel => 'Text color';

  @override
  String get brightnessDark => 'Dark';

  @override
  String get brightnessLight => 'Light';

  @override
  String get brightnessAuto => 'Auto';

  @override
  String get cardOpacityLabel => 'Card opacity';
}
