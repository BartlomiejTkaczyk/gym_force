import 'dart:async';

import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/sleep/di/night_repository_provider.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/domain/enums/sleep_rating.dart';
import 'package:gym_force/features/sleep/domain/repositories/night_repository.dart';
import 'package:gym_force/features/sleep/presentation/states/night_state.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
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
    final since = NightState.recentSince(ref.watch(todayProvider));
    return ref
        .watch(nightRepositoryProvider)
        .watchRecent(since)
        .map((nights) => _withoutForgotten(NightState.of(nights)));
  }

  /// "Going to sleep".
  Future<Result<void>> start(DateTime at) async {
    final nights = state.value;
    if (nights == null || nights.current != null) return const Ok(null);
    final night = Night(id: const Uuid().v4(), markedAt: at);
    return _store(
      nights.copyWith(current: night),
      (repository) => repository.save(night),
    );
  }

  /// "Going to sleep" tapped again: as if the night had not been started.
  Future<Result<void>> cancel() async {
    final nights = state.value;
    final current = nights?.current;
    if (nights == null || current == null) return const Ok(null);
    return _store(
      nights.copyWith(current: null),
      (repository) => repository.remove(current.id),
    );
  }

  /// "Getting up": the night going on ends.
  Future<Result<void>> wake(DateTime at) async {
    final nights = state.value;
    final current = nights?.current;
    if (nights == null || current == null) return const Ok(null);
    return _replace(nights, current.copyWith(wokeAt: at));
  }

  /// "Getting up" tapped again: [night] goes on, and its rating is taken back.
  /// Not while another night goes on, nor once [night] would be forgotten.
  Future<Result<void>> stillAsleep(Night night, DateTime now) async {
    final nights = state.value;
    if (nights == null ||
        nights.current != null ||
        night.wokeAt == null ||
        !night.forgottenAt.isAfter(now)) {
      return const Ok(null);
    }
    return _replace(nights, night.copyWith(wokeAt: null, rating: null));
  }

  /// How [night] felt; null takes the answer back.
  Future<Result<void>> rate(Night night, SleepRating? rating) async {
    final nights = state.value;
    if (nights == null) return const Ok(null);
    return _replace(nights, night.copyWith(rating: rating));
  }

  /// When the user falls asleep in the night going on, moved with "−10" or
  /// "+10".
  Future<Result<void>> typeAsleepAt(DateTime at) async {
    final nights = state.value;
    final current = nights?.current;
    if (nights == null || current == null) return const Ok(null);
    return _replace(nights, current.copyWith(typedAsleepAt: at));
  }

  /// A night typed in by hand: [night] changed, or a new one when it is null.
  /// Without [wokeAt] it is the night going on.
  Future<Result<void>> typeNight(
    Night? night, {
    required DateTime asleepAt,
    DateTime? wokeAt,
    required DateTime now,
  }) async {
    final nights = state.value;
    if (nights == null) return const Ok(null);
    // Only one night goes on at a time.
    final changing = night ?? (wokeAt == null ? nights.current : null);
    final typed = changing != null
        ? changing.copyWith(typedAsleepAt: asleepAt, wokeAt: wokeAt)
        : Night(
            id: const Uuid().v4(),
            markedAt: wokeAt == null ? now : asleepAt,
            typedAsleepAt: asleepAt,
            wokeAt: wokeAt,
          );
    return _replace(nights, typed);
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

  /// Shows [changed] in place of the night with its id, or beside the others
  /// when it is new, and stores it.
  Future<Result<void>> _replace(NightState nights, Night changed) => _store(
    NightState.of([
      for (final night in nights.all)
        if (night.id != changed.id) night,
      changed,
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
