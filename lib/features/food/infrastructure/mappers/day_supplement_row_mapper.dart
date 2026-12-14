import 'package:gym_force/features/food/domain/entities/day_supplement.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/supplements/supplement_color.dart';
import 'package:gym_force/shared/supplements/supplement_shape.dart';

/// Turns a stored supplement into the supplement of a day.
extension DaySupplementRowMapper on SupplementRow {
  DaySupplement toDaySupplement({required bool taken}) => DaySupplement(
    id: id,
    name: name,
    dose: dose,
    shape: SupplementShape.values.byName(shape),
    color: SupplementColor.values.byName(color),
    reminderMinuteOfDay: reminderMinuteOfDay,
    taken: taken,
  );
}
