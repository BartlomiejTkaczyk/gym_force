import 'package:gym_force/shared/l10n/di/app_locale_provider.dart';
import 'package:gym_force/shared/l10n/generated/app_localizations.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_localizations_provider.g.dart';

/// The UI texts in the app's language, for code without a BuildContext,
/// e.g. a notification. Widgets read them with `context.l10n`.
@Riverpod(keepAlive: true)
AppLocalizations appLocalizations(Ref ref) =>
    lookupAppLocalizations(ref.watch(appLocaleProvider));
