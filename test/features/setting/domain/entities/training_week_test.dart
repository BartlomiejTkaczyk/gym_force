import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/setting/domain/entities/training_week.dart';

final _monday = DateTime(2026, 12, 14);

TrainingWeek _weekOn(List<int> weekdays, {int trainingCount = 4}) =>
    TrainingWeek(
      start: _monday,
      trainingCount: trainingCount,
      days: [
        for (final weekday in weekdays)
          TrainingDay(weekday: weekday, startMinuteOfDay: 18 * 60),
      ],
    );

void main() {
  test('the first week has four trainings, none on a day', () {
    expect(TrainingWeek.initial(_monday), _weekOn(const []));
  });

  test('the number of trainings is never below the days with one', () {
    final week = _weekOn(const [DateTime.monday, DateTime.thursday]);

    expect(week.trainingCountRange.min, 2);
    expect(week.withTrainingCount(1).trainingCount, 2);
    expect(week.withTrainingCount(9).trainingCount, 7);
    expect(_weekOn(const []).trainingCountRange.min, 1);
  });

  test('a start time changes only its day', () {
    final week = _weekOn(const [DateTime.monday, DateTime.thursday]);

    final changed = week.withStartTime(DateTime.thursday, 7 * 60);

    expect(changed.days, const [
      TrainingDay(weekday: DateTime.monday, startMinuteOfDay: 18 * 60),
      TrainingDay(weekday: DateTime.thursday, startMinuteOfDay: 7 * 60),
    ]);
  });
}
