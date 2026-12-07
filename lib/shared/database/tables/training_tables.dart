import 'package:drift/drift.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';

/// The training plan of each week that was set. A week without a row follows
/// the latest week set before it.
@DataClassName('TrainingWeekRow')
class TrainingWeeks extends Table {
  /// The Monday the week starts on.
  TextColumn get weekStartDate => text().map(const CalendarDateConverter())();

  /// How many trainings the week has, with or without a day.
  IntColumn get trainingCount => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {weekStartDate};
}

/// The days of a week with a training, each with its own start time.
@DataClassName('TrainingDayRow')
class TrainingDays extends Table {
  TextColumn get weekStartDate => text()
      .references(TrainingWeeks, #weekStartDate, onDelete: KeyAction.cascade)
      .map(const CalendarDateConverter())();

  /// [DateTime.monday] (1) to [DateTime.sunday] (7).
  IntColumn get weekday => integer()();

  IntColumn get startMinuteOfDay => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {weekStartDate, weekday};
}
