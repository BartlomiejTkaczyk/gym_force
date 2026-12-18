import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/infrastructure/repositories/preferences_language_choice_repository.dart';
import 'package:gym_force/shared/preferences/preference_keys.dart';
import 'package:gym_force/shared/preferences/shared_preferences_provider.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// A repository over preferences that hold [data] at start.
Future<PreferencesLanguageChoiceRepository> _repository([
  Map<String, Object> data = const {},
]) async {
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.withData(data);
  return PreferencesLanguageChoiceRepository(await openSharedPreferences());
}

void main() {
  test("the phone's language until the user chooses", () async {
    final repository = await _repository();

    expect(repository.choice, LanguageChoice.system);
  });

  test('keeps the choice for the next start', () async {
    final repository = await _repository();

    final result = await repository.update(LanguageChoice.english);

    expect(result, isA<Ok<void>>());
    expect(repository.choice, LanguageChoice.english);
    final reopened = PreferencesLanguageChoiceRepository(
      await openSharedPreferences(),
    );
    expect(reopened.choice, LanguageChoice.english);
  });

  test("the phone's language for a language the app no longer has", () async {
    final repository = await _repository({
      PreferenceKeys.languageChoice: 'japanese',
    });

    expect(repository.choice, LanguageChoice.system);
  });

  test('without preferences: the phone language, and nothing stored', () async {
    const repository = PreferencesLanguageChoiceRepository(null);

    final result = await repository.update(LanguageChoice.polish);

    expect(repository.choice, LanguageChoice.system);
    expect(result, isA<Err<void>>());
    expect((result as Err<void>).error, isA<StorageError>());
  });
}
