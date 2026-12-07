import 'package:drift/drift.dart';
import 'package:health_force_mockup/features/setting/domain/entities/supplement.dart';
import 'package:health_force_mockup/features/setting/domain/enums/supplement_color.dart';
import 'package:health_force_mockup/features/setting/domain/enums/supplement_shape.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

/// Turns a stored supplement into the domain model.
extension SupplementRowMapper on SupplementRow {
  Supplement toDomain() => Supplement(
    id: id,
    name: name,
    dose: dose,
    shape: SupplementShape.values.byName(shape),
    color: SupplementColor.values.byName(color),
    reminderMinuteOfDay: reminderMinuteOfDay,
  );
}

/// Turns the domain model into what is stored.
extension SupplementToRow on Supplement {
  /// The row of a new supplement at [position] on the list.
  SupplementsCompanion toRow({
    required int position,
    required DateTime updatedAt,
  }) => SupplementsCompanion.insert(
    id: id,
    name: name,
    dose: dose,
    shape: shape.name,
    color: color.name,
    reminderMinuteOfDay: Value(reminderMinuteOfDay),
    position: position,
    updatedAt: Value(updatedAt),
  );

  /// The columns an edit changes. The id and the place on the list stay.
  SupplementsCompanion toChanges({required DateTime updatedAt}) =>
      SupplementsCompanion(
        name: Value(name),
        dose: Value(dose),
        shape: Value(shape.name),
        color: Value(color.name),
        reminderMinuteOfDay: Value(reminderMinuteOfDay),
        updatedAt: Value(updatedAt),
      );
}
