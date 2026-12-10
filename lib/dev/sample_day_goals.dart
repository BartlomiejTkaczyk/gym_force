import 'package:health_force_mockup/features/home/presentation/screens/widgets/day_goals.dart';

/// Made-up goals of [date] for the week on Home. They follow nothing the
/// user does: they stand in until the Areas tell how their goals went.
DayGoals sampleDayGoals(DateTime date) => {
  for (final goal in DayGoal.values) goal: _stateOf(goal, date),
};

DayGoalState _stateOf(DayGoal goal, DateTime date) {
  // No training at the weekend.
  if (goal == DayGoal.training && date.weekday >= DateTime.saturday) {
    return DayGoalState.rest;
  }
  // Each goal is missed on other days.
  return (date.day + goal.index * 2) % 4 == 0
      ? DayGoalState.open
      : DayGoalState.met;
}
