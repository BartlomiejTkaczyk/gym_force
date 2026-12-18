import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';

/// Where the user's choice of language is kept.
abstract interface class LanguageChoiceRepository {
  /// The stored choice; [LanguageChoice.system] until the user makes one.
  LanguageChoice get choice;

  /// Stores [choice].
  Future<Result<void>> update(LanguageChoice choice);
}
