import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/l10n/di/language_choice_repository_provider.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chosen_language_provider.g.dart';

/// The language the user chose; [LanguageChoice.system] until they choose.
@Riverpod(keepAlive: true)
class ChosenLanguage extends _$ChosenLanguage {
  @override
  LanguageChoice build() => ref.watch(languageChoiceRepositoryProvider).choice;

  /// Stores [choice] and shows the app in it. If storing fails, the app
  /// keeps its language and the caller gets the error.
  Future<Result<void>> choose(LanguageChoice choice) async {
    final result = await ref
        .read(languageChoiceRepositoryProvider)
        .update(choice);
    if (result is Ok && ref.mounted) state = choice;
    return result;
  }
}
