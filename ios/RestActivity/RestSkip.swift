import ActivityKit
import AppIntents
import Foundation
import UserNotifications

/// "Pomiń" on the countdown of a rest. Built into both targets: the
/// extension draws the button, and the system runs its intent in the app.
enum RestSkip {
  /// Where the moment of the skip waits for the app's Dart side to take it,
  /// in milliseconds since the epoch.
  static let skippedAtKey = "rest_countdown.skipped_at"

  /// Tells the Dart side at once, when it is awake; set by the app.
  static var onSkip: (() -> Void)?

  /// Ends the rest as far as the system goes: takes the countdown and the
  /// notification of its end away. The app's Dart side ends it in the
  /// training.
  @available(iOS 16.2, *)
  static func skip() async {
    UserDefaults.standard.set(
      Date().timeIntervalSince1970 * 1000,
      forKey: skippedAtKey
    )
    // The app has no other notification than the end of a rest.
    UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    for activity in Activity<RestActivityAttributes>.activities {
      await activity.end(nil, dismissalPolicy: .immediate)
    }
    await MainActor.run { onSkip?() }
  }
}

@available(iOS 17.0, *)
struct SkipRestIntent: LiveActivityIntent {
  static var title: LocalizedStringResource = "Pomiń przerwę"
  static var isDiscoverable: Bool = false

  func perform() async throws -> some IntentResult {
    await RestSkip.skip()
    return .result()
  }
}
