import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Vi'**
  String get appName;

  /// No description provided for @planEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned'**
  String get planEmpty;

  /// No description provided for @planEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tasks you add will show up here.'**
  String get planEmptyHint;

  /// No description provided for @jumpToToday.
  ///
  /// In en, this message translates to:
  /// **'Jump to today'**
  String get jumpToToday;

  /// No description provided for @previousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get previousWeek;

  /// No description provided for @nextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get nextWeek;

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get addTask;

  /// No description provided for @newTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get newTaskTitle;

  /// No description provided for @editTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get editTaskTitle;

  /// No description provided for @taskTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get taskTitleLabel;

  /// No description provided for @taskTitleHint.
  ///
  /// In en, this message translates to:
  /// **'What do you need to do?'**
  String get taskTitleHint;

  /// No description provided for @taskTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Give the task a title'**
  String get taskTitleRequired;

  /// No description provided for @startTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startTimeLabel;

  /// No description provided for @endTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get endTimeLabel;

  /// No description provided for @clearTime.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearTime;

  /// No description provided for @endBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'End time must be after the start'**
  String get endBeforeStart;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @taskDeleted.
  ///
  /// In en, this message translates to:
  /// **'Task deleted'**
  String get taskDeleted;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTooltip;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your week, on your lock screen'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Add your tasks in Vi and see the whole week the moment you pick up your phone — drawn on top of your own wallpaper.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a background'**
  String get onboardingBackgroundTitle;

  /// No description provided for @onboardingBackgroundBody.
  ///
  /// In en, this message translates to:
  /// **'Choose one photo to sit behind your plan. It stays private on your device; you can change it anytime in Settings.'**
  String get onboardingBackgroundBody;

  /// No description provided for @onboardingBackgroundDone.
  ///
  /// In en, this message translates to:
  /// **'Background chosen'**
  String get onboardingBackgroundDone;

  /// No description provided for @onboardingSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish on your iPhone'**
  String get onboardingSetupTitle;

  /// No description provided for @onboardingSetupBody.
  ///
  /// In en, this message translates to:
  /// **'iOS needs a one-time Shortcuts setup to apply the image. You can do it now or later from Settings → Set up lock screen.'**
  String get onboardingSetupBody;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingStart;

  /// No description provided for @onboardingOpenSetup.
  ///
  /// In en, this message translates to:
  /// **'Open setup guide'**
  String get onboardingOpenSetup;

  /// No description provided for @privacyOpen.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyOpen;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyTitle;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Vi keeps everything on your device and collects nothing.'**
  String get privacyIntro;

  /// No description provided for @privacyLocal.
  ///
  /// In en, this message translates to:
  /// **'Your tasks, settings and chosen background stay in Vi’s private storage on this device.'**
  String get privacyLocal;

  /// No description provided for @privacyNoServers.
  ///
  /// In en, this message translates to:
  /// **'No account, no servers, no cloud, no analytics or tracking.'**
  String get privacyNoServers;

  /// No description provided for @privacyPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo access is used only to pick one background image, through the system picker.'**
  String get privacyPhoto;

  /// No description provided for @privacyDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete the app to remove all of its data.'**
  String get privacyDelete;

  /// No description provided for @previewTitle.
  ///
  /// In en, this message translates to:
  /// **'Lock screen preview'**
  String get previewTitle;

  /// No description provided for @previewButton.
  ///
  /// In en, this message translates to:
  /// **'Preview lock screen'**
  String get previewButton;

  /// No description provided for @backgroundSection.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get backgroundSection;

  /// No description provided for @changeBackground.
  ///
  /// In en, this message translates to:
  /// **'Change background'**
  String get changeBackground;

  /// No description provided for @backgroundSet.
  ///
  /// In en, this message translates to:
  /// **'A background is set'**
  String get backgroundSet;

  /// No description provided for @backgroundNotSet.
  ///
  /// In en, this message translates to:
  /// **'No background chosen yet'**
  String get backgroundNotSet;

  /// No description provided for @setupOpen.
  ///
  /// In en, this message translates to:
  /// **'Set up lock screen (iOS)'**
  String get setupOpen;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Lock screen setup'**
  String get setupTitle;

  /// No description provided for @setupIntro.
  ///
  /// In en, this message translates to:
  /// **'iOS does not let apps change the wallpaper directly. Set up two quick Shortcuts automations once, and Vi keeps your lock screen up to date.'**
  String get setupIntro;

  /// No description provided for @setupStep1Title.
  ///
  /// In en, this message translates to:
  /// **'1. When you close Vi'**
  String get setupStep1Title;

  /// No description provided for @setupStep1Body.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts app → Automation → New → App. Choose Vi and \"Is Closed\". Add action \"Get Vi wallpaper\", then \"Set Wallpaper\" → Lock Screen. Turn on \"Run Immediately\".'**
  String get setupStep1Body;

  /// No description provided for @setupStep2Title.
  ///
  /// In en, this message translates to:
  /// **'2. Every morning'**
  String get setupStep2Title;

  /// No description provided for @setupStep2Body.
  ///
  /// In en, this message translates to:
  /// **'Add another automation → Time of Day → 00:05. Use the same two actions: \"Get Vi wallpaper\" then \"Set Wallpaper\" → Lock Screen, with \"Run Immediately\" on. This moves the highlighted day after midnight.'**
  String get setupStep2Body;

  /// No description provided for @setupTest.
  ///
  /// In en, this message translates to:
  /// **'Test it'**
  String get setupTest;

  /// No description provided for @setupTestReady.
  ///
  /// In en, this message translates to:
  /// **'Today\'s wallpaper is ready to use.'**
  String get setupTestReady;

  /// No description provided for @setupTestMissing.
  ///
  /// In en, this message translates to:
  /// **'No wallpaper for today yet. Set a background, add a task, then try again.'**
  String get setupTestMissing;

  /// No description provided for @setupNoBackground.
  ///
  /// In en, this message translates to:
  /// **'Choose a background first so the lock screen has an image.'**
  String get setupNoBackground;

  /// No description provided for @daysShownLabel.
  ///
  /// In en, this message translates to:
  /// **'Days shown'**
  String get daysShownLabel;

  /// No description provided for @textColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Text color'**
  String get textColorLabel;

  /// No description provided for @brightnessDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get brightnessDark;

  /// No description provided for @brightnessLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get brightnessLight;

  /// No description provided for @brightnessAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get brightnessAuto;

  /// No description provided for @cardOpacityLabel.
  ///
  /// In en, this message translates to:
  /// **'Card opacity'**
  String get cardOpacityLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
