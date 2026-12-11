import 'package:drift/drift.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';

/// The KPI settings: the start of the plan, the limits of each measurement
/// and how often it is taken. Holds one row at most; until the first change
/// there is none.
@DataClassName('KpiSettingsRow')
class KpiSettings extends Table {
  /// Always 1: the app has one set of KPI settings.
  IntColumn get id => integer().withDefault(const Constant(1))();

  /// The day of the first measurements; null until the user sets it.
  TextColumn get planStartDate =>
      text().map(const CalendarDateConverter()).nullable()();

  /// How far the weight may move and still count as steady. 0.5 kg is 500.
  IntColumn get steadyWeightGrams => integer()();

  /// The loss up to which the weight counts as slightly lower.
  IntColumn get slightLossGrams => integer()();

  /// The weeks over which the weight is compared.
  IntColumn get weightPeriodWeeks => integer()();

  /// The days of the week to weigh on, as bits: Monday is bit 0.
  IntColumn get weighDays => integer()();

  /// The weeks over which the waist is compared.
  IntColumn get waistPeriodWeeks => integer()();

  /// The least the waist should lose in that time. 0.5 cm is 5.
  IntColumn get waistLossMinMm => integer()();

  /// The most the waist should lose in that time.
  IntColumn get waistLossMaxMm => integer()();

  /// The days between two measurements of the waist.
  IntColumn get waistEveryDays => integer()();

  /// The least the arm, the chest and the thigh should gain.
  IntColumn get circumferenceGainMinMm => integer()();

  /// The most the arm, the chest and the thigh should gain.
  IntColumn get circumferenceGainMaxMm => integer()();

  /// The weeks over which the arm, the chest and the thigh are compared.
  IntColumn get circumferencePeriodWeeks => integer()();

  /// The days between two measurements of the arm, the chest and the thigh.
  IntColumn get circumferenceEveryDays => integer()();

  /// Whether the earlier body photos show without being asked for.
  BoolColumn get showPreviousPhotos => boolean()();

  /// The days between two sets of body photos.
  IntColumn get photosEveryDays => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}

/// The weigh-ins, one row per day. A day weighed again keeps the new weight.
@DataClassName('WeightMeasurementRow')
class WeightMeasurements extends Table {
  TextColumn get measurementDate => text().map(const CalendarDateConverter())();

  /// 71.3 kg is 71300.
  IntColumn get weightGrams => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {measurementDate};
}

/// The circumferences measured, one row per day and body part. A part
/// measured again that day keeps the new length.
@DataClassName('CircumferenceMeasurementRow')
class CircumferenceMeasurements extends Table {
  TextColumn get measurementDate => text().map(const CalendarDateConverter())();

  /// The name of the part measured: `waist`, `arm`, `chest` or `thigh`.
  TextColumn get bodyPart => text()();

  /// 87.4 cm is 874.
  IntColumn get lengthMm => integer()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {measurementDate, bodyPart};
}

/// The body photos, in the order they were added on their day.
///
/// The picture itself is stored here, already made smaller when picked.
/// Lists read only the other columns and load a picture when it is shown.
@DataClassName('ProgressPhotoRow')
class ProgressPhotos extends Table {
  /// A UUID.
  TextColumn get id => text()();

  /// The day the photo belongs to.
  TextColumn get photoDate => text().map(const CalendarDateConverter())();

  /// The place among the photos of that day, from 0.
  IntColumn get position => integer()();

  /// The picture, usually a JPEG.
  BlobColumn get image => blob()();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
