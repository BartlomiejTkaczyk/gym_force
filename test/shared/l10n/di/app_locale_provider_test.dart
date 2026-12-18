import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/l10n/di/app_locale_provider.dart';
import 'package:gym_force/shared/l10n/di/app_localizations_provider.dart';
import 'package:gym_force/shared/l10n/di/chosen_language_provider.dart';
import 'package:gym_force/shared/l10n/di/language_choice_repository_provider.dart';
import 'package:gym_force/shared/l10n/di/phone_locales_provider.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/domain/repositories/language_choice_repository.dart';

/// Keeps the choice in memory; fails to store it when [failing].
class _MemoryRepository implements LanguageChoiceRepository {
  _MemoryRepository({this.failing = false});

  final bool failing;

  @override
  LanguageChoice choice = LanguageChoice.system;

  @override
  Future<Result<void>> update(LanguageChoice choice) async {
    if (failing) return const Err(StorageError());
    this.choice = choice;
    return const Ok(null);
  }
}

ProviderContainer _container(
  List<Locale> phoneLocales, {
  bool failing = false,
}) => ProviderContainer.test(
  overrides: [
    languageChoiceRepositoryProvider.overrideWithValue(
      _MemoryRepository(failing: failing),
    ),
    phoneLocalesProvider.overrideWithValue(phoneLocales),
  ],
);

void main() {
  test("follows the phone's language until the user chooses", () {
    final container = _container(const [Locale('de'), Locale('pl', 'PL')]);

    expect(container.read(appLocaleProvider), const Locale('pl'));
    expect(container.read(appLocalizationsProvider).localeName, 'pl');
  });

  test('switches to the language the user chooses', () async {
    final container = _container(const [Locale('pl')]);
    container.listen(appLocaleProvider, (_, _) {});

    final result = await container
        .read(chosenLanguageProvider.notifier)
        .choose(LanguageChoice.english);

    expect(result, isA<Ok<void>>());
    expect(container.read(appLocaleProvider), const Locale('en'));
    expect(container.read(appLocalizationsProvider).localeName, 'en');
  });

  test('keeps the language when the choice cannot be stored', () async {
    final container = _container(const [Locale('pl')], failing: true);

    final result = await container
        .read(chosenLanguageProvider.notifier)
        .choose(LanguageChoice.english);

    expect(result, isA<Err<void>>());
    expect(container.read(appLocaleProvider), const Locale('pl'));
  });
}
