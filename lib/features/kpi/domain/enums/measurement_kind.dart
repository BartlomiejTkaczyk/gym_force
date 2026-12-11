/// What the KPI Area asks the user to take, each on its own days.
enum MeasurementKind {
  weight,
  waist,

  /// The arm, the chest and the thigh, measured together.
  circumferences,
  photos,

  /// A look back after every four weeks of the plan.
  summary,
}
