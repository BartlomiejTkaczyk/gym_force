/// Route paths, kept apart from the router to avoid import cycles.
abstract final class Routes {
  /// Home with no Area selected.
  static const home = '/home';

  /// Home with the Area [areaId] selected.
  static String homeArea(String areaId) => '$home/$areaId';
}
