import 'package:material_ui/material_ui.dart';
import 'package:vi/l10n/app_localizations.dart';

export 'package:vi/l10n/app_localizations.dart';

/// Shorthand for the localized strings: `context.l10n.save`.
extension L10nExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
