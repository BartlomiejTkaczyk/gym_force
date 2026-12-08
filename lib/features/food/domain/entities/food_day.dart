import 'package:health_force_mockup/features/food/domain/entities/day_nutrition.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_supplement.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_water.dart';
import 'package:health_force_mockup/features/food/domain/enums/food_day_status.dart';

/// One day in Jedzenie: its supplements, its water and its calories, and
/// the rule for where the day stands.
class FoodDay {
  const FoodDay({
    required this.date,
    required this.supplements,
    required this.water,
    required this.nutrition,
  });

  /// The day, at midnight.
  final DateTime date;
  final List<DaySupplement> supplements;
  final DayWater water;
  final DayNutrition nutrition;

  /// Whether every goal of the day is met: each supplement taken, the water
  /// drunk and the calories on target.
  bool get goalsMet =>
      supplements.every((supplement) => supplement.taken) &&
      water.goalReached &&
      nutrition.caloriesOnTarget;

  /// Where the day stands at [now]:
  /// - every goal met: [FoodDayStatus.done], on any day;
  /// - a past day otherwise: [FoodDayStatus.missed];
  /// - today, with a supplement whose reminder time has come and that is
  ///   not taken: [FoodDayStatus.supplementDue];
  /// - anything else: [FoodDayStatus.nothingToDo].
  FoodDayStatus statusAt(DateTime now) {
    if (goalsMet) return FoodDayStatus.done;

    final today = DateTime(now.year, now.month, now.day);
    if (date.isBefore(today)) return FoodDayStatus.missed;
    if (date.isAfter(today)) return FoodDayStatus.nothingToDo;

    final minute = _minuteOfDay(now);
    return supplements.any((supplement) => supplement.isDueAt(minute))
        ? FoodDayStatus.supplementDue
        : FoodDayStatus.nothingToDo;
  }

  /// When the next supplement not taken yet becomes due, if that is later
  /// on the same day as [now] and this day is that day; null otherwise.
  DateTime? nextDueAfter(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    if (!date.isAtSameMomentAs(today)) return null;

    final minute = _minuteOfDay(now);
    final upcoming = [
      for (final supplement in supplements)
        if (!supplement.taken &&
            (supplement.reminderMinuteOfDay ?? -1) > minute)
          supplement.reminderMinuteOfDay!,
    ];
    if (upcoming.isEmpty) return null;

    final next = upcoming.reduce((a, b) => a < b ? a : b);
    return DateTime(now.year, now.month, now.day, next ~/ 60, next % 60);
  }

  static int _minuteOfDay(DateTime time) => time.hour * 60 + time.minute;
}
