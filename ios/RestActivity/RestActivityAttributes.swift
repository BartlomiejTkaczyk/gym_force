import ActivityKit
import Foundation

/// The Live Activity of a rest between sets. Built into both the app, which
/// starts and ends it, and the RestActivity extension, which draws it.
struct RestActivityAttributes: ActivityAttributes {
  struct ContentState: Codable, Hashable {
    var startedAt: Date
    var endsAt: Date
    /// The exercise the rest is in, e.g. "Suwnica".
    var exercise: String
    /// The number of the set that comes after the rest, from 1.
    var nextSet: Int
    /// How many sets the exercise has.
    var setCount: Int
  }
}
