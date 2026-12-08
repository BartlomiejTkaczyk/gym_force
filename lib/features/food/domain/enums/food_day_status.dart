/// Where a day in Jedzenie stands; `FoodDay.statusAt` holds the rule.
enum FoodDayStatus {
  /// Nothing to do now: the default.
  nothingToDo,

  /// A supplement's reminder time has come and it is not taken yet.
  supplementDue,

  /// Every goal of the day met.
  done,

  /// The day is over and not every goal was met.
  missed,
}
