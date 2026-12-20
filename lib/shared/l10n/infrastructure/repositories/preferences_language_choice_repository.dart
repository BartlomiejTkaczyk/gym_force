import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/domain/repositories/language_choice_repository.dart';
import 'package:gym_force/shared/logging/app_log.dart';
import 'package:gym_force/shared/preferences/preference_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the choice in shared_preferences, as the name of its value.
class PreferencesLanguageChoiceRepository implements LanguageChoiceRepository {
  const PreferencesLanguageChoiceRepository(this._preferences);

  /// Null when the platform could not open them: the choice is then the
  /// phone's language and cannot be stored.
  final SharedPreferencesWithCache? _preferences;

  @override
  LanguageChoice get choice =>
      LanguageChoice.values.asNameMap()[_preferences?.get(
        PreferenceKeys.languageChoice,
      )] ??
      LanguageChoice.system;

  @override
  Future<Result<void>> update(LanguageChoice choice) async {
    final preferences = _preferences;
    // Already logged when opening them failed.
    if (preferences == null) return const Err(StorageError());

    try {
      await preferences.setString(PreferenceKeys.languageChoice, choice.name);
      return const Ok(null);
    } on Object catch (error, stackTrace) {
      final appError = UnexpectedError(cause: error, stackTrace: stackTrace);
      appLog.error(
        'Storing the language choice failed: ${error.runtimeType} → '
        '${appError.runtimeType}',
        null,
        stackTrace,
      );
      return Err(appError);
    }
  }
}
