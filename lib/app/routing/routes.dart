/// Route paths, kept apart from the router to avoid import cycles.
abstract final class Routes {
  /// Home with no Area selected.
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

  /// The training plan with [letter] ('A' or 'B'), opened from Profile.
  static String trainingPlan(String letter) => '$profile/plans/$letter';

  /// Today's training, opened from the start card of Trening.
  static const trainingSession = '/training';
}
