import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/di/supplement_repository_provider.dart';
import 'package:health_force_mockup/features/setting/domain/entities/supplement.dart';
import 'package:health_force_mockup/features/setting/domain/enums/supplement_color.dart';
import 'package:health_force_mockup/features/setting/domain/enums/supplement_shape.dart';
import 'package:health_force_mockup/features/setting/domain/repositories/supplement_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'supplements_view_model.g.dart';

/// The list of supplements and its changes. Each change is stored at once.
@riverpod
class SupplementsViewModel extends _$SupplementsViewModel {
  @override
  Stream<List<Supplement>> build() =>
      ref.watch(supplementRepositoryProvider).watchAll();

  /// Adds an empty supplement at the end of the list. Gives its id, or null
  /// if the list is not read yet and nothing was added.
  Future<Result<String?>> create() async {
    final current = state.value;
    if (current == null) return const Ok(null);

    final supplement = Supplement.blank(
      id: const Uuid().v4(),
      others: current,
    );
    final result = await _store(
      [...current, supplement],
      (repository) => repository.create(supplement),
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
    final current = state.value;
    if (current == null) return Future.value(const Ok(null));

    return _store([
      for (final supplement in current)
        if (supplement.id != id) supplement,
    ], (repository) => repository.delete(id));
  }

  /// Changes the supplement with [id]. A supplement that is no longer on the
  /// list stays gone.
  Future<Result<void>> _change(
    String id,
    Supplement Function(Supplement supplement) change,
  ) {
    final current = state.value;
    final supplement = current
        ?.where((supplement) => supplement.id == id)
        .firstOrNull;
    if (current == null || supplement == null) {
      return Future.value(const Ok(null));
    }

    final changed = change(supplement);
    return _store([
      for (final other in current) other.id == id ? changed : other,
    ], (repository) => repository.update(changed));
  }

  /// Shows the [changed] list at once, so quick changes build on each other,
  /// and stores the change. If storing fails, the list goes back to what it
  /// was.
  Future<Result<void>> _store(
    List<Supplement> changed,
    Future<Result<void>> Function(SupplementRepository repository) store,
  ) async {
    final before = state.value;
    state = AsyncData(changed);
    final result = await store(ref.read(supplementRepositoryProvider));
    if (result is Err<void> && before != null && ref.mounted) {
      state = AsyncData(before);
    }
    return result;
  }
}
