/// Route paths, kept apart from the router to avoid import cycles.
abstract final class Routes {
  /// Home with the first Area selected.
  static const home = '/home';

  /// Home with the Area [areaId] selected.
  static String homeArea(String areaId) => '$home/$areaId';

  /// The user's profile and the way to the settings.
  static const profile = '/profile';

  /// The sleep settings, opened from Profile.
  static const sleepSettings = '$profile/sleep-settings';

  /// The food settings, opened from Profile.
  static const foodSettings = '$profile/food-settings';

  /// The training settings, opened from Profile.
  static const trainingSettings = '$profile/training-settings';

  /// The KPI settings, opened from Profile.
  static const kpiSettings = '$profile/kpi-settings';

  /// The account and the exchange of data with it, opened from Profile.
  static const account = '$profile/account';

  /// The training plan with [letter] ('A' or 'B'), opened from Profile.
  static String trainingPlan(String letter) => '$profile/plans/$letter';

  /// The developer's screen, opened from Profile in developer mode.
  static const developer = '$profile/developer';

  /// The full view of KPI, opened from the KPI Area on Home.
  static const kpiOverview = '/kpi';

  /// The training on [date], opened from the start card of Trening.
  static String trainingSession(DateTime date) => '/training/${dateText(date)}';

  /// [date] as it stands in a path: `RRRR-MM-DD`.
  static String dateText(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }
}
