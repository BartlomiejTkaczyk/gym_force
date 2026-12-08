import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/di/day_supplement_repository_provider.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_supplement.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_supplements_view_model.g.dart';

/// The supplements of [date] and which were taken. A change is shown at
/// once and stored; if storing fails, it is taken back.
@riverpod
class DaySupplementsViewModel extends _$DaySupplementsViewModel {
  @override
  Stream<List<DaySupplement>> build(DateTime date) =>
      ref.watch(daySupplementRepositoryProvider).watchDay(date);

  /// Takes the supplement with [id], or takes it back if it was taken.
  Future<Result<void>> toggle(String id) async {
    final current = state.value;
    final supplement = current?.where((s) => s.id == id).firstOrNull;
    if (current == null || supplement == null) return const Ok(null);

    final taken = !supplement.taken;
    state = AsyncData([
      for (final s in current) s.id == id ? s.copyWith(taken: taken) : s,
    ]);
    final result = await ref
        .read(daySupplementRepositoryProvider)
        .setTaken(id, date, taken: taken);
    if (result is Err && ref.mounted) state = AsyncData(current);
    return result;
  }
}
