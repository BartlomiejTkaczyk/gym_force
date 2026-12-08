import 'package:drift/drift.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';

/// The food settings: the daily goals and the water. Holds one row at most;
/// until the first change there is none.
@DataClassName('FoodSettingsRow')
class FoodSettings extends Table {
  /// Always 1: the app has one set of food settings.
  IntColumn get id => integer().withDefault(const Constant(1))();

  IntColumn get caloriesKcal => integer()();

  IntColumn get proteinGrams => integer()();

  IntColumn get carbsGrams => integer()();

  IntColumn get fatGrams => integer()();

  /// How many glasses of water a day.
  IntColumn get waterGlasses => integer()();

  /// How much one glass holds.
  IntColumn get glassMl => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}

/// The supplements the user takes, one row each.
@DataClassName('SupplementRow')
class Supplements extends Table {
  /// A UUID made in the app.
  TextColumn get id => text()();

  TextColumn get name => text()();

  /// As the user wrote it, e.g. "5 g" or "1 kapsułka".
  TextColumn get dose => text()();

  /// The name of the shape the supplement is drawn in, e.g. `scoop`.
  TextColumn get shape => text()();

  /// The name of the colour the supplement is drawn in, e.g. `violet`.
  TextColumn get color => text()();

  /// The time of the daily reminder; null without one.
  IntColumn get reminderMinuteOfDay => integer().nullable()();

  /// The place on the list, counted from 0.
  IntColumn get position => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// The supplements taken, one row per supplement and day. A supplement
/// without a row for a day was not taken that day.
@DataClassName('SupplementIntakeRow')
class SupplementIntakes extends Table {
  TextColumn get supplementId =>
      text().references(Supplements, #id, onDelete: KeyAction.cascade)();

  /// The day it was taken.
  TextColumn get takenDate => text().map(const CalendarDateConverter())();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {supplementId, takenDate};
}

/// The water drunk, one row per day with the day's total. A day without a
/// row has none drunk.
@DataClassName('WaterIntakeRow')
class WaterIntakes extends Table {
  TextColumn get intakeDate => text().map(const CalendarDateConverter())();

  IntColumn get drunkMl => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {intakeDate};
}

/// The calories and macros eaten, one row per day with the day's totals. A
/// day without a row has nothing eaten.
@DataClassName('NutritionIntakeRow')
class NutritionIntakes extends Table {
  TextColumn get intakeDate => text().map(const CalendarDateConverter())();

  IntColumn get caloriesKcal => integer()();

  IntColumn get proteinGrams => integer()();

  IntColumn get carbsGrams => integer()();

  IntColumn get fatGrams => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {intakeDate};
}
