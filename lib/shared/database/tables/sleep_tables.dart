import 'package:drift/drift.dart';

/// The sleep settings. Holds one row at most; until the first change there is
/// none.
@DataClassName('SleepSettingsRow')
class SleepSettings extends Table {
  /// Always 1: the app has one set of sleep settings.
  IntColumn get id => integer().withDefault(const Constant(1))();

  /// How long the user wants to sleep.
  IntColumn get goalMinutes => integer()();

  /// How long falling asleep usually takes.
  IntColumn get fallAsleepMinutes => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}
