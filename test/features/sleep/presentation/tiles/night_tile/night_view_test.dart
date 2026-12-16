import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/features/sleep/presentation/states/night_state.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_view.dart';

const _targets = SleepTargets.initial; // 8 h of sleep, 15 min to fall asleep

void main() {
  final evening = DateTime(2026, 12, 14, 22, 30);

  test('without a night the card waits for the night to come', () {
    final view = NightView.of(const NightState(), _targets, evening);
    expect(view.phase, NightPhase.empty);
    expect(view.day, DateTime(2026, 12, 15));
  });

  test('after "Idę spać" it counts down, and "+10" stops at 2 h', () {
    final night = Night(id: 'n', markedAt: evening);
    final view = NightView.of(NightState(current: night), _targets, evening);
    expect(view.phase, NightPhase.falling);
    expect(view.left, const Duration(minutes: 15));
    expect(view.laterAsleepAt(), DateTime(2026, 12, 14, 22, 55));
    expect(view.canFallLater, isTrue);

    final long = night.copyWith(typedAsleepAt: evening.add(const Duration(minutes: 115)));
    expect(NightView.of(NightState(current: long), _targets, evening).canFallLater, isFalse);
  });

  test('"−10" with less than 10 minutes left means asleep now', () {
    final night = Night(id: 'n', markedAt: evening);
    final soon = evening.add(const Duration(minutes: 7));
    final view = NightView.of(NightState(current: night), _targets, soon);
    expect(view.soonerAsleepAt(soon), soon);
    expect(
      NightView.of(NightState(current: night), _targets, evening).soonerAsleepAt(evening),
      DateTime(2026, 12, 14, 22, 35),
    );
  });

  test('asleep, it counts the sleep', () {
    final night = Night(id: 'n', markedAt: evening);
    final view = NightView.of(NightState(current: night), _targets, DateTime(2026, 12, 15, 2, 45));
    expect(view.phase, NightPhase.sleeping);
    expect(view.minutes, 4 * 60);
    expect(view.wakeOpen, isTrue);
  });

  test('in the morning it shows the night that ended, until 14:00', () {
    final night = Night(
      id: 'n',
      markedAt: DateTime(2026, 12, 13, 22, 30),
      wokeAt: DateTime(2026, 12, 14, 6, 45),
    );
    final nights = NightState.of([night]);
    final morning = NightView.of(nights, _targets, DateTime(2026, 12, 14, 9));
    expect(morning.phase, NightPhase.ended);
    expect(morning.minutes, 8 * 60);
    expect(NightView.of(nights, _targets, DateTime(2026, 12, 14, 14)).phase, NightPhase.empty);
  });

  test('woken up before falling asleep, there was no sleep', () {
    final night = Night(id: 'n', markedAt: evening, wokeAt: evening.add(const Duration(minutes: 5)));
    expect(night.sleptMinutes(_targets.latency, end: night.wokeAt!), 0);
  });

  test('of the nights going on the one started last is the current one', () {
    final older = Night(id: 'a', markedAt: DateTime(2026, 12, 13, 22));
    final newer = Night(id: 'b', markedAt: evening);
    final ended = Night(id: 'c', markedAt: DateTime(2026, 12, 12, 23), wokeAt: DateTime(2026, 12, 13, 7));
    final nights = NightState.of([newer, ended, older]);
    expect(nights.current, newer);
    expect(nights.ended, [ended]);
    expect(nights.endedOn(DateTime(2026, 12, 13)), ended);
  });
}
