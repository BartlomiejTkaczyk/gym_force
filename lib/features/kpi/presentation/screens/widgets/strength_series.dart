import 'dart:ui';

import 'package:health_force_mockup/features/kpi/domain/entities/training_history.dart';
import 'package:health_force_mockup/features/kpi/domain/values/calendar_day.dart';

/// An exercise on one training day, as the Siła card shows it.
class StrengthPoint {
  const StrengthPoint({
    required this.date,
    required this.topWeightGrams,
    required this.topReps,
    required this.sets,
    required this.isUp,
  });

  final DateTime date;

  /// The heaviest weight of the day. 80 kg is 80000.
  final int topWeightGrams;

  /// The most repetitions done with that weight in one set.
  final int topReps;

  /// Every set of the day, in order. Never empty.
  final List<LoggedSet> sets;

  /// Whether the heaviest weight is higher than on the training before.
  final bool isUp;

  double get kg => topWeightGrams / 1000;
}

/// An exercise training by training, oldest first, with the colour it is
/// drawn in.
class StrengthSeries {
  const StrengthSeries({
    required this.id,
    required this.name,
    required this.planId,
    required this.color,
    required this.points,
  });

  final String id;
  final String name;

  /// 'A' or 'B'.
  final String planId;
  final Color color;

  /// Never empty.
  final List<StrengthPoint> points;

  /// The training of [date]; null when the exercise was not done that day.
  StrengthPoint? pointOn(DateTime date) {
    for (final point in points) {
      if (point.date.isSameDay(date)) return point;
    }
    return null;
  }
}

/// A training plan with the results of its exercises.
class StrengthPlan {
  const StrengthPlan({
    required this.id,
    required this.focus,
    required this.dates,
    required this.exercises,
  });

  /// 'A' or 'B'.
  final String id;

  /// The muscle groups of the plan; null when it has none.
  final String? focus;

  /// The days with a result of any of its exercises, oldest first.
  final List<DateTime> dates;

  /// The exercises with results, in the order of the plan.
  final List<StrengthSeries> exercises;

  /// E.g. "Trening A".
  String get name => 'Trening $id';
}

/// One colour per exercise, in the order of its plan; a longer plan starts
/// the list again. The exercises of A are in sage and slate tones, those of
/// B in earth tones.
const _colors = {
  'A': [
    Color(0xFF496D56),
    Color(0xFF536C90),
    Color(0xFF858142),
    Color(0xFF277578),
    Color(0xFF474C50),
  ],
  'B': [
    Color(0xFFAB532C),
    Color(0xFF884454),
    Color(0xFF987326),
    Color(0xFFA76552),
    Color(0xFF604634),
  ],
};

/// The plans with the results of their exercises, A before B; a plan
/// without a result is left out.
///
/// An exercise belongs to its own plan. A day with two trainings of an
/// exercise shows the sets of both together.
List<StrengthPlan> strengthPlansOf(TrainingHistory history) {
  // The exercises by id, each with its sets by day, oldest day first.
  final latest = <String, LoggedExercise>{};
  final days = <String, List<(DateTime, List<LoggedSet>)>>{};
  for (final training in history.withResults) {
    for (final exercise in training.exercises) {
      latest[exercise.id] = exercise;
      final list = days.putIfAbsent(exercise.id, () => []);
      if (list.isNotEmpty && list.last.$1.isSameDay(training.date)) {
        list.last = (list.last.$1, [...list.last.$2, ...exercise.sets]);
      } else {
        list.add((training.date, exercise.sets));
      }
    }
  }

  final byPlan = <String, List<LoggedExercise>>{};
  for (final exercise in latest.values) {
    byPlan.putIfAbsent(exercise.planId, () => []).add(exercise);
  }

  return [
    for (final planId in byPlan.keys.toList()..sort())
      _planOf(
        planId,
        history.planFocus[planId],
        byPlan[planId]!..sort(
          (a, b) => a.position != b.position
              ? a.position.compareTo(b.position)
              : a.name.compareTo(b.name),
        ),
        days,
      ),
  ];
}

StrengthPlan _planOf(
  String planId,
  String? focus,
  List<LoggedExercise> exercises,
  Map<String, List<(DateTime, List<LoggedSet>)>> days,
) {
  final colors = _colors[planId] ?? _colors['A']!;
  final series = [
    for (final (index, exercise) in exercises.indexed)
      StrengthSeries(
        id: exercise.id,
        name: exercise.name,
        planId: planId,
        color: colors[index % colors.length],
        points: _pointsOf(days[exercise.id]!),
      ),
  ];
  final dates = <DateTime>[];
  for (final exercise in series) {
    for (final point in exercise.points) {
      if (!dates.any((date) => date.isSameDay(point.date))) {
        dates.add(point.date);
      }
    }
  }

  return StrengthPlan(
    id: planId,
    focus: focus,
    dates: dates..sort(),
    exercises: series,
  );
}

/// The days of an exercise (oldest first) as points: the heaviest weight of
/// each, the most repetitions with it in one set, and whether it is heavier
/// than the day before it.
List<StrengthPoint> _pointsOf(List<(DateTime, List<LoggedSet>)> days) {
  final points = <StrengthPoint>[];
  for (final (date, sets) in days) {
    final top = sets
        .map((set) => set.weightGrams)
        .reduce((a, b) => a > b ? a : b);
    points.add(
      StrengthPoint(
        date: date,
        topWeightGrams: top,
        topReps: sets
            .where((set) => set.weightGrams == top)
            .map((set) => set.reps)
            .reduce((a, b) => a > b ? a : b),
        sets: sets,
        isUp: points.isNotEmpty && top > points.last.topWeightGrams,
      ),
    );
  }
  return points;
}
