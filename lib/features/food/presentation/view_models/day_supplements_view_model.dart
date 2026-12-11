import 'package:health_force_mockup/core/changes/change_queue.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/di/day_supplement_repository_provider.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_supplement.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_supplements_view_model.g.dart';

/// The supplements of [date] and which were taken. A change is shown at
/// once and stored in turn; see [ChangeQueue].
@riverpod
class DaySupplementsViewModel extends _$DaySupplementsViewModel {
  late final _changes = ChangeQueue<List<DaySupplement>>(
    show: (list) {
      if (ref.mounted) state = AsyncData(list);
    },
  );

  @override
  Stream<List<DaySupplement>> build(DateTime date) => ref
      .watch(daySupplementRepositoryProvider)
      .watchDay(date)
      .map(_changes.read);

  /// Takes the supplement with [id], or takes it back if it was taken, as
  /// the user sees it now.
  Future<Result<void>> toggle(String id) {
    final supplement = state.value?.where((s) => s.id == id).firstOrNull;
    if (supplement == null) return Future.value(const Ok(null));

    final taken = !supplement.taken;
    final repository = ref.read(daySupplementRepositoryProvider);
    return _changes.add(
      (list) => [
        for (final s in list) s.id == id ? s.copyWith(taken: taken) : s,
      ],
      store: (_) => repository.setTaken(id, date, taken: taken),
    );
  }
}
