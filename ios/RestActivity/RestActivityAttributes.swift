import ActivityKit
import Foundation

/// The Live Activity of a rest between sets. Built into both the app, which
/// starts and ends it, and the RestActivity extension, which draws it.
struct RestActivityAttributes: ActivityAttributes {
  struct ContentState: Codable, Hashable {
    var startedAt: Date
    var endsAt: Date
    /// The set that comes after the rest, e.g. "Seria 2 · Suwnica".
    var next: String
  }
}
