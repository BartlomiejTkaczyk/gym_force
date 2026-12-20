import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:gym_force/shared/l10n/domain/repositories/language_choice_repository.dart';

/// Keeps the choice of language in memory; fails to store it when
/// [failing].
class MemoryLanguageChoiceRepository implements LanguageChoiceRepository {
  MemoryLanguageChoiceRepository({this.failing = false});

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
