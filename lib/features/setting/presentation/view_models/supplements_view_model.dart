import 'package:health_force_mockup/core/changes/change_queue.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/di/supplement_repository_provider.dart';
import 'package:health_force_mockup/features/setting/domain/entities/supplement.dart';
import 'package:health_force_mockup/shared/supplements/supplement_color.dart';
import 'package:health_force_mockup/shared/supplements/supplement_shape.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'supplements_view_model.g.dart';

/// The list of supplements and its changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
@riverpod
class SupplementsViewModel extends _$SupplementsViewModel {
  late final _changes = ChangeQueue<List<Supplement>>(
    show: (list) {
      if (ref.mounted) state = AsyncData(list);
    },
  );

  @override
  Stream<List<Supplement>> build() =>
      ref.watch(supplementRepositoryProvider).watchAll().map(_changes.read);

  /// Adds an empty supplement at the end of the list. Gives its id, or null
  /// if the list is not read yet and nothing was added.
  Future<Result<String?>> create() async {
    final current = state.value;
    if (current == null) return const Ok(null);

    final supplement = Supplement.blank(id: const Uuid().v4(), others: current);
    final repository = ref.read(supplementRepositoryProvider);
    final result = await _changes.add(
      (list) => [...list, supplement],
      store: (_) => repository.create(supplement),
    );
    return switch (result) {
      Ok() => Ok(supplement.id),
      Err(:final error) => Err(error),
    };
  }

  Future<Result<void>> changeName(String id, String name) =>
      _change(id, (supplement) => supplement.copyWith(name: name));

  Future<Result<void>> changeDose(String id, String dose) =>
      _change(id, (supplement) => supplement.copyWith(dose: dose));

  Future<Result<void>> changeShape(String id, SupplementShape shape) =>
      _change(id, (supplement) => supplement.copyWith(shape: shape));

  Future<Result<void>> changeColor(String id, SupplementColor color) =>
      _change(id, (supplement) => supplement.copyWith(color: color));

  /// Sets the time of the daily reminder; null removes the reminder.
  Future<Result<void>> changeReminder(String id, int? minuteOfDay) => _change(
    id,
    (supplement) => supplement.copyWith(reminderMinuteOfDay: minuteOfDay),
  );

  Future<Result<void>> delete(String id) {
    final repository = ref.read(supplementRepositoryProvider);
    return _changes.add(
      (list) => [
        for (final supplement in list)
          if (supplement.id != id) supplement,
      ],
      store: (_) => repository.delete(id),
    );
  }

  /// Changes the supplement with [id]. A supplement that is not on the list,
  /// e.g. one whose adding failed, stays gone.
  Future<Result<void>> _change(
    String id,
    Supplement Function(Supplement supplement) change,
  ) {
    final repository = ref.read(supplementRepositoryProvider);
    return _changes.add(
      (list) => [
        for (final supplement in list)
          supplement.id == id ? change(supplement) : supplement,
      ],
      store: (list) {
        final changed = list.where((supplement) => supplement.id == id);
        return changed.isEmpty
            ? Future.value(const Ok(null))
            : repository.update(changed.first);
      },
    );
  }
}
