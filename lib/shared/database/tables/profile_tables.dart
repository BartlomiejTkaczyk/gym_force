import 'package:drift/drift.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';

/// The profile of the app's user. Holds one row at most.
@DataClassName('UserProfileRow')
class UserProfiles extends Table {
  /// Always 1: the app has one user.
  IntColumn get id => integer().withDefault(const Constant(1))();

  TextColumn get firstName => text()();

  TextColumn get lastName => text()();

  /// The day the user started working on themselves; days before it are not
  /// rated. Null until it is set.
  TextColumn get startDate =>
      text().map(const CalendarDateConverter()).nullable()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}
