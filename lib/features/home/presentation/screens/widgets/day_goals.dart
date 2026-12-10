/// A goal of a day, drawn around the day's date in the week on Home. The
/// order is the order of their places: from the top, clockwise.
enum DayGoal { sleep, supplements, calories, protein, water, training }

/// How a goal stands on a day.
enum DayGoalState {
  /// Met.
  met,

  /// Not met, or not yet.
  open,

  /// Nothing to do on that day.
  rest,
}

/// How the goals of one day stand.
typedef DayGoals = Map<DayGoal, DayGoalState>;

/// Gives the goals of a day, or null when nothing is known about it.
typedef DayGoalsOf = DayGoals? Function(DateTime date);
