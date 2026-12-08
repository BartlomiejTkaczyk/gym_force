import 'dart:async';

import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/sleep/di/night_repository_provider.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/domain/enums/sleep_rating.dart';
import 'package:health_force_mockup/features/sleep/domain/repositories/night_repository.dart';
import 'package:health_force_mockup/features/sleep/presentation/states/night_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'night_view_model.g.dart';

/// The nights of the Sleep Tiles and what the user does with them.
///
/// A change is shown at once and stored; if storing fails, it is taken back.
/// A night going on for [Night.forgottenAfter] is removed, as if cancelled.
@riverpod
class NightViewModel extends _$NightViewModel {
  /// Removes the night going on when its time comes.
  Timer? _forgetting;

  @override
  Stream<NightState> build() {
    ref.onDispose(() => _forgetting?.cancel());
    return ref
        .watch(nightRepositoryProvider)
        // One more than kept, so the night going on leaves all of them ended.
        .watchLatest(NightState.recentCount + 1)
        .map((latest) => _withoutForgotten(NightState.of(latest)));
  }

  /// "Zaczynam sen".
  Future<Result<void>> start(DateTime at) async {
    final nights = state.value;
    if (nights == null || nights.current != null) return const Ok(null);
    final night = Night(id: const Uuid().v4(), markedAt: at);
    return _store(
      nights.copyWith(current: night),
      (repository) => repository.save(night),
    );
  }

  /// "Anuluj": as if the night had not been started.
  Future<Result<void>> cancel() async {
    final nights = state.value;
    final current = nights?.current;
    if (nights == null || current == null) return const Ok(null);
    return _store(
      nights.copyWith(current: null),
      (repository) => repository.remove(current.id),
    );
  }

  /// "Wstaję": the night going on becomes last night, not rated yet.
  Future<Result<void>> wake(DateTime at) async {
    final nights = state.value;
    final current = nights?.current;
    if (nights == null || current == null) return const Ok(null);
    final woken = current.copyWith(wokeAt: at);
    return _store(
      NightState.of([...nights.ended, woken]),
      (repository) => repository.save(woken),
    );
  }

  /// "Jeszcze śpię": "Wstaję" taken back, the night goes on. Only until it is
  /// rated.
  Future<Result<void>> stillAsleep() async {
    final nights = state.value;
    final last = nights?.last;
    if (nights == null || last == null || last.rating != null) {
      return const Ok(null);
    }
    final awake = last.copyWith(wokeAt: null);
    return _store(
      NightState.of([...nights.ended.take(nights.ended.length - 1), awake]),
      (repository) => repository.save(awake),
    );
  }

  /// How last night felt. From now on "Wstaję" can no longer be taken back.
  Future<Result<void>> rate(SleepRating rating) async {
    final nights = state.value;
    final last = nights?.last;
    if (nights == null || last == null) return const Ok(null);
    return _replace(nights, last.copyWith(rating: rating));
  }

  /// The time of falling asleep typed in by hand, or null to count it from
  /// "Zaczynam sen" again. Changes the night going on, or else last night.
  Future<Result<void>> typeAsleepAt(DateTime? at) async {
    final nights = state.value;
    final night = nights?.current ?? nights?.last;
    if (nights == null || night == null) return const Ok(null);
    return _replace(nights, night.copyWith(typedAsleepAt: at));
  }

  /// [nights] without a night going on that has been forgotten: it is
  /// removed now, or else when its time comes.
  NightState _withoutForgotten(NightState nights) {
    _forgetting?.cancel();
    final current = nights.current;
    if (current == null) return nights;

    final left = current.forgottenAt.difference(DateTime.now());
    if (left > Duration.zero) {
      _forgetting = Timer(left, () => _forget(current));
      return nights;
    }
    _forget(current);
    return nights.copyWith(current: null);
  }

  /// Removes [night]. If that fails, it stays hidden and is removed the next
  /// time the nights are read.
  void _forget(Night night) =>
      unawaited(ref.read(nightRepositoryProvider).remove(night.id));

  /// Shows [changed] in place of the night with its id, and stores it.
  Future<Result<void>> _replace(NightState nights, Night changed) => _store(
    NightState.of([
      for (final night in [...nights.ended, ?nights.current])
        night.id == changed.id ? changed : night,
    ]),
    (repository) => repository.save(changed),
  );

  /// Shows [shown] at once and runs [write]; takes [shown] back if it fails.
  Future<Result<void>> _store(
    NightState shown,
    Future<Result<void>> Function(NightRepository repository) write,
  ) async {
    final before = state;
    state = AsyncData(shown);
    final result = await write(ref.read(nightRepositoryProvider));
    if (result is Err && ref.mounted) state = before;
    return result;
  }
}
