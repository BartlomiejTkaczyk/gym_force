import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/features/sleep/presentation/tiles/common/night_entry.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:intl/date_symbol_data_local.dart';

const _targets = SleepTargets.initial; // 8 h of sleep, 15 min to fall asleep

int _clock(int hour, [int minute = 0]) => hour * 60 + minute;

void main() {
  group('a past night', () {
    // Monday 14 December 2026, evening; the night of Friday to Saturday.
    final now = DateTime(2026, 12, 14, 22);
    final entry = NightEntry(day: DateTime(2026, 12, 12), current: false, targets: _targets);

    test('opens at 23:00 to the goal', () {
      final draft = entry.draftAt(now);
      expect(draft.asleep, _clock(23));
      expect(draft.woke, _clock(7));
    });

    test('wakes up on its day and falls asleep the evening before', () {
      final times = entry.timesOf(const NightDraft(asleep: 1410, woke: 420), now);
      expect(times.asleepAt, DateTime(2026, 12, 11, 23, 30));
      expect(times.wokeAt, DateTime(2026, 12, 12, 7));
    });

    test('woken up from 14:00 on, ends the evening before its day', () {
      final times = entry.timesOf(NightDraft(asleep: _clock(13), woke: _clock(15)), now);
      expect(times.wokeAt, DateTime(2026, 12, 11, 15));
      expect(Night.dayOf(times.wokeAt!), DateTime(2026, 12, 12));
    });

    test('needs the time of waking up', () {
      expect(entry.problemOf(NightDraft(asleep: _clock(23)), now)?.message, 'Podaj godzinę pobudki.');
    });

    test('cannot wake up at the time of falling asleep or a little before it', () {
      for (final woke in [_clock(23), _clock(22)]) {
        expect(
          entry.problemOf(NightDraft(asleep: _clock(23), woke: woke), now)?.message,
          'Pobudka musi być po zaśnięciu.',
        );
      }
    });

    test('lasts 16 h at most', () {
      expect(
        entry.problemOf(NightDraft(asleep: _clock(12), woke: _clock(6)), now)?.message,
        'Wychodzi ponad 16 h snu. Sprawdź obie godziny.',
      );
      expect(entry.problemOf(NightDraft(asleep: _clock(14), woke: _clock(6)), now), isNull);
    });
  });

  group('the night going on or to come', () {
    test('in the evening falls asleep the usual time from now, and goes on', () {
      final now = DateTime(2026, 12, 14, 22, 30);
      final entry = NightEntry(day: Night.dayOf(now), current: true, targets: _targets);
      final draft = entry.draftAt(now);
      expect(draft.asleep, _clock(22, 45));
      expect(draft.woke, isNull);
      expect(entry.problemOf(draft, now), isNull);
      expect(entry.timesOf(draft, now), (asleepAt: DateTime(2026, 12, 14, 22, 45), wokeAt: null));
      expect(entry.wakeOpenAt(now), isFalse);
    });

    test('in the morning, not typed in yet, wakes up now', () {
      final now = DateTime(2026, 12, 14, 7, 32);
      final entry = NightEntry(day: Night.dayOf(now), current: true, targets: _targets);
      final draft = entry.draftAt(now);
      expect(draft.asleep, _clock(23));
      expect(draft.woke, _clock(7, 30));
      expect(entry.problemOf(draft, now), isNull);
      expect(
        entry.timesOf(draft, now),
        (asleepAt: DateTime(2026, 12, 13, 23), wokeAt: DateTime(2026, 12, 14, 7, 30)),
      );
      expect(entry.wakeOpenAt(now), isTrue);
    });

    test('going on, gets the time of waking up only when it was tapped', () {
      final now = DateTime(2026, 12, 15, 2, 3);
      final night = Night(id: 'n', markedAt: DateTime(2026, 12, 14, 22, 30));
      final entry = NightEntry(day: Night.dayOf(now), current: true, targets: _targets, night: night);
      expect(entry.draftAt(now).asleep, _clock(22, 45));
      expect(entry.draftAt(now).woke, isNull);
      expect(entry.draftAt(now, field: NightField.woke).woke, _clock(2));
    });

    test('cannot wake up later than now', () {
      final now = DateTime(2026, 12, 15, 2);
      final entry = NightEntry(day: Night.dayOf(now), current: true, targets: _targets);
      expect(
        entry.problemOf(NightDraft(asleep: _clock(23), woke: _clock(3)), now)?.message,
        'Pobudka nie może być później niż teraz.',
      );
    });
  });

  test('a time near now is from 20 h before it to 4 h after it', () {
    final now = DateTime(2026, 12, 14, 7);
    expect(nearNow(_clock(10), now), DateTime(2026, 12, 14, 10));
    expect(nearNow(_clock(23), now), DateTime(2026, 12, 13, 23));
    expect(nearNow(_clock(1, 30), DateTime(2026, 12, 14, 22)), DateTime(2026, 12, 15, 1, 30));
  });

  test('a night ended from 14:00 on belongs to the next day', () {
    expect(Night.dayOf(DateTime(2026, 12, 14, 13, 59)), DateTime(2026, 12, 14));
    expect(Night.dayOf(DateTime(2026, 12, 14, 14)), DateTime(2026, 12, 15));
    expect(Night.dayOf(DateTime(2026, 12, 31, 23)), DateTime(2027));
  });

  test('a night is named by the days around it', () async {
    await initializeDateFormatting('pl');
    final weekdays = WeekdayNames(lookupAppLocalizations(const Locale('pl')));

    expect(nightName(DateTime(2026, 12, 14), weekdays), 'niedz. → pon.');
  });
}
