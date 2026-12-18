import 'package:gym_force/shared/l10n/domain/repositories/language_choice_repository.dart';
import 'package:gym_force/shared/l10n/infrastructure/repositories/preferences_language_choice_repository.dart';
import 'package:gym_force/shared/preferences/shared_preferences_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'language_choice_repository_provider.g.dart';

/// Where the user's choice of language is kept.
@Riverpod(keepAlive: true)
LanguageChoiceRepository languageChoiceRepository(Ref ref) =>
    PreferencesLanguageChoiceRepository(ref.watch(sharedPreferencesProvider));
