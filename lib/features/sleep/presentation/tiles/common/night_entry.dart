import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';

/// A time of a night that can be typed in by hand.
enum NightField { asleep, woke }

/// The times typed in for a night, in minutes from midnight. The night
/// going on may be left without the time of waking up.
class NightDraft {
  const NightDraft({required this.asleep, this.woke});

  final int asleep;
  final int? woke;

  NightDraft withAsleep(int minute) => NightDraft(asleep: minute, woke: woke);
  NightDraft withWoke(int minute) => NightDraft(asleep: asleep, woke: minute);

  /// How long the night lasts on the clock, 0 h…24 h; null without waking up.
  int? get minutes => switch (woke) {
    final woke? => (woke - asleep) % _day,
    null => null,
  };
}

/// What can be wrong with a [NightDraft].
enum NightFault {
  /// A night that is over has no time of waking up.
  wakeMissing,

  /// Waking up is at the time of falling asleep, or a little before it.
  wakeNotAfterAsleep,

  /// The night is longer than [NightEntry.longestMinutes].
  tooLong,

  /// Waking up is still ahead.
  wakeAhead,
}

/// What is wrong with a [NightDraft]: the time to fix and why.
typedef NightProblem = ({NightField field, NightFault fault});

/// The moments a [NightDraft] stands for.
typedef NightTimes = ({DateTime asleepAt, DateTime? wokeAt});

/// The night typed in by hand: the one that belongs to [day].
class NightEntry {
  const NightEntry({
    required this.day,
    required this.current,
    required this.targets,
    this.night,
  });

  /// The day the night belongs to ([Night.dayOf]).
  final DateTime day;

  /// Whether it is the night the card is about: the one going on, or the
  /// one to come. Only that one may be left without waking up.
  final bool current;

  final SleepTargets targets;

  /// The night stored for [day], if there is one.
  final Night? night;

  /// The longest night that can be typed in.
  static const longestMinutes = 16 * 60;

  /// How long after falling asleep the time of waking up can be filled in
  /// for the user.
  static const _shortestFilled = 15;

  /// Waking up less than this before falling asleep is taken for a mistake.
  static const _mistakenBefore = 4 * 60;

  /// The times the dialog opens with. [field] is the time the user tapped
  /// on the card, if any.
  NightDraft draftAt(DateTime now, {NightField? field}) {
    final night = this.night;
    final latency = targets.latency;
    final wokeAt = night?.wokeAt;
    final asleep = night == null
        ? _defaultAsleep(now)
        : minuteOf(
            wokeAt == null
                ? night.plannedAsleepAt(latency)
                : night.asleepAt(latency, end: wokeAt),
          );
    int? woke = wokeAt == null ? null : minuteOf(wokeAt);

    // In the morning a night not typed in yet is typed in after getting up:
    // the time of waking up is now.
    final morning = current && night == null && Night.dayOf(now) == _dateOf(now);
    if (woke == null && (field == NightField.woke || !current || morning)) {
      woke = current
          ? minuteOf(now) ~/ 5 * 5
          : (asleep + targets.goalMinutes) % _day;
      if (current && !_wakesBy(NightDraft(asleep: asleep, woke: woke), now)) {
        woke = null;
      }
    }
    return NightDraft(asleep: asleep, woke: woke);
  }

  /// Whether the time of waking up can be typed in yet: only once the user
  /// has been asleep a moment, for the night the card is about.
  bool wakeOpenAt(DateTime now) {
    final night = this.night;
    if (!current || night?.wokeAt != null) return true;
    final asleepAt = night != null
        ? night.plannedAsleepAt(targets.latency)
        : nearNow(_defaultAsleep(now), now);
    return !now.isBefore(asleepAt.add(const Duration(minutes: _shortestFilled)));
  }

  /// What is wrong with [draft] at [now]; null when it can be saved.
  NightProblem? problemOf(NightDraft draft, DateTime now) {
    final minutes = draft.minutes;
    if (minutes == null) {
      return current
          ? null
          : (field: NightField.woke, fault: NightFault.wakeMissing);
    }
    // Waking up a little before falling asleep is a mistake, not a long
    // night.
    if (minutes == 0 || _day - minutes < _mistakenBefore) {
      return (field: NightField.woke, fault: NightFault.wakeNotAfterAsleep);
    }
    if (minutes > longestMinutes) {
      return (field: NightField.woke, fault: NightFault.tooLong);
    }
    if (timesOf(draft, now).wokeAt!.isAfter(now)) {
      return (field: NightField.woke, fault: NightFault.wakeAhead);
    }
    return null;
  }

  /// The moments [draft] stands for at [now]. The night the card is about
  /// falls asleep near now: up to 20 h before, or 4 h ahead. Another one
  /// wakes up on its [day], or the evening before from [Night.nextDayHour].
  NightTimes timesOf(NightDraft draft, DateTime now) {
    final woke = draft.woke;
    if (current) {
      final asleepAt = nearNow(draft.asleep, now);
      return (
        asleepAt: asleepAt,
        wokeAt: woke == null ? null : _firstAfter(asleepAt, woke),
      );
    }
    final wokeAt = _at(
      DateTime(day.year, day.month, day.day - (woke! >= Night.nextDayHour * 60 ? 1 : 0)),
      woke,
    );
    return (asleepAt: _lastBefore(wokeAt, draft.asleep), wokeAt: wokeAt);
  }

  /// Whether [draft] wakes up at least a moment after falling asleep, within
  /// the longest night and not later than [now].
  bool _wakesBy(NightDraft draft, DateTime now) {
    final minutes = draft.minutes!;
    return minutes >= _shortestFilled &&
        minutes <= longestMinutes &&
        !timesOf(draft, now).wokeAt!.isAfter(now);
  }

  /// The time of falling asleep a night not typed in yet starts from: in the
  /// evening of the night to come the usual time to fall asleep from now,
  /// else 23:00.
  int _defaultAsleep(DateTime now) {
    final soon = now.add(targets.latency);
    final evening = current && now.hour >= Night.nextDayHour;
    return evening && (soon.hour >= 18 || soon.day != now.day)
        ? minuteOf(soon) ~/ 5 * 5
        : 23 * 60;
  }
}

/// Minutes in a day.
const _day = 24 * 60;

/// The minutes from midnight of [at].
int minuteOf(DateTime at) => at.hour * 60 + at.minute;

/// The moment at [minute] from midnight near [now]: from 20 h before it up
/// to 4 h after it.
DateTime nearNow(int minute, DateTime now) {
  DateTime on(int days) => _at(DateTime(now.year, now.month, now.day + days), minute);
  final today = on(0);
  if (today.difference(now) > const Duration(hours: 4)) return on(-1);
  if (now.difference(today) >= const Duration(hours: 20)) return on(1);
  return today;
}

/// The name of the night that belongs to [day], e.g. "niedz. → pon.".
String nightName(DateTime day, WeekdayNames weekdays) {
  final before = DateTime(day.year, day.month, day.day - 1);
  return '${weekdays.abbreviated(before.weekday)} → '
      '${weekdays.abbreviated(day.weekday)}';
}

DateTime _dateOf(DateTime at) => DateTime(at.year, at.month, at.day);

DateTime _at(DateTime date, int minute) =>
    DateTime(date.year, date.month, date.day, minute ~/ 60, minute % 60);

/// The first moment at [minute] from midnight after [at].
DateTime _firstAfter(DateTime at, int minute) {
  final sameDay = _at(at, minute);
  return sameDay.isAfter(at) ? sameDay : _at(DateTime(at.year, at.month, at.day + 1), minute);
}

/// The last moment at [minute] from midnight before [at].
DateTime _lastBefore(DateTime at, int minute) {
  final sameDay = _at(at, minute);
  return sameDay.isBefore(at) ? sameDay : _at(DateTime(at.year, at.month, at.day - 1), minute);
}
