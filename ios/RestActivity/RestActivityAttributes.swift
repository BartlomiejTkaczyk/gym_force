import ActivityKit
import Foundation

/// The Live Activity of a rest between sets. Built into both the app, which
/// starts and ends it, and the RestActivity extension, which draws it.
@available(iOS 16.2, *)
struct RestActivityAttributes: ActivityAttributes {
  struct ContentState: Codable, Hashable {
    var startedAt: Date
    var endsAt: Date
    /// The exercise the rest is in, e.g. "Leg press".
    var exercise: String
    /// The number of the set that comes after the rest, from 1.
    var nextSet: Int
    /// How many sets the exercise has.
    var setCount: Int
    /// What the countdown says, in the app's language.
    var texts: Texts
  }

  /// The texts of the countdown, ready in the app's language: the app has
  /// its own choice of language, which the system's translations would not
  /// follow. Made in lib/features/training/presentation/formatters/
  /// rest_countdown_format.dart.
  struct Texts: Codable, Hashable {
    /// While the rest goes on, e.g. "Rest · Leg press".
    var title: String
    /// Once the rest is over, e.g. "Rest is over".
    var overTitle: String
    /// In place of the time left once the rest is over, e.g. "Now".
    var now: String
    /// Above [nextSet], e.g. "Next".
    var next: String
    /// The set after the rest, e.g. "Set 2".
    var nextSet: String
    /// The set to do once the rest is over, e.g. "Time for set 2".
    var setNow: String
    /// The button that ends the rest, e.g. "Skip".
    var skip: String
    /// What VoiceOver says for the track of sets while the rest goes on.
    var trackLabel: String
    /// What VoiceOver says for the track once the rest is over.
    var trackOverLabel: String
  }
}
