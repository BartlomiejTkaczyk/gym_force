/// The keys of the device settings kept in shared_preferences. Only these
/// are read at start and can be written.
abstract final class PreferenceKeys {
  /// The language the user chose: the name of a `LanguageChoice` value.
  static const languageChoice = 'languageChoice';

  /// Version last written by the browser demo.
  static const demoDataVersion = 'gym_force.demoDataVersion';

  static const all = {languageChoice, demoDataVersion};
}
