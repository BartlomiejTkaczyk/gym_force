import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/domain/enums/sleep_rating.dart';
import 'package:health_force_mockup/features/sleep/presentation/states/night_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'night_view_model.g.dart';

/// The nights of the night card and what the user does with them.
///
/// Nights are not stored yet: they are kept in memory and start from fake
/// data, last night from 23:15 to 6:50, not rated.
@Riverpod(keepAlive: true)
class NightViewModel extends _$NightViewModel {
  @override
  NightState build() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return NightState(
      last: Night(
        markedAt: today.subtract(const Duration(minutes: 45)),
        wokeAt: today.add(const Duration(hours: 6, minutes: 50)),
      ),
    );
  }

  /// "Zaczynam sen".
  void start(DateTime at) =>
      state = state.copyWith(current: Night(markedAt: at));

  /// "Anuluj": as if the night had not been started.
  void cancel() => state = state.copyWith(current: null);

  /// "Wstaję": the night going on becomes last night, not rated yet.
  void wake(DateTime at) {
    final current = state.current;
    if (current == null) return;
    state = NightState(last: current.copyWith(wokeAt: at), previous: state.last);
  }

  /// "Jeszcze śpię": "Wstaję" taken back, the night goes on.
  void stillAsleep() {
    final last = state.last;
    if (last == null || last.rating != null) return;
    state = NightState(current: last.copyWith(wokeAt: null), last: state.previous);
  }

  /// How last night felt. From now on "Wstaję" can no longer be taken back.
  void rate(SleepRating rating) {
    final last = state.last;
    if (last == null) return;
    state = NightState(last: last.copyWith(rating: rating));
  }

  /// The time of falling asleep typed in by hand, or null to count it from
  /// "Zaczynam sen" again. Changes the night going on, or else last night.
  void typeAsleepAt(DateTime? at) {
    final current = state.current;
    if (current != null) {
      state = state.copyWith(current: current.copyWith(typedAsleepAt: at));
      return;
    }
    final last = state.last;
    if (last == null) return;
    state = state.copyWith(last: last.copyWith(typedAsleepAt: at));
  }
}
