import 'package:gym_force/shared/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

export 'package:gym_force/shared/l10n/generated/app_localizations.dart';

/// What the app needs to be shown in its language: its own texts and those
/// of Flutter's widgets, Material and Cupertino.
///
/// Not `AppLocalizations.localizationsDelegates`: it brings the delegates of
/// flutter_localizations, which serve package:flutter/material.dart and not
/// material_ui.
const appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

extension AppLocalizationsContext on BuildContext {
  /// The UI texts in the app's language.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
