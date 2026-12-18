import ActivityKit
import Flutter
import Foundation

/// The rest countdown of lib/features/training/infrastructure/adapters/
/// live_activity_rest_countdown.dart: starts, moves and ends the Live
/// Activity drawn by the RestActivity extension, and passes on "Pomiń"
/// pressed there. Before iOS 16.2, or with Live Activities turned off in
/// the settings, it does nothing.
enum RestCountdownChannel {
  static func register(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "gym_force/rest_countdown",
      binaryMessenger: messenger
    )
    RestSkip.onSkip = { channel.invokeMethod("skipped", arguments: nil) }
    channel.setMethodCallHandler { call, result in
      if call.method == "takeSkip" {
        result(takeSkip())
        return
      }
      guard #available(iOS 16.2, *) else {
        result(nil)
        return
      }
      Task { @MainActor in
        do {
          switch call.method {
          case "show":
            try await show(call.arguments as? [String: Any] ?? [:])
          case "end":
            await end()
          default:
            result(FlutterMethodNotImplemented)
            return
          }
          result(nil)
        } catch {
          result(
            FlutterError(
              code: "rest_countdown",
              message: String(describing: error),
              details: nil
            )
          )
        }
      }
    }
  }

  @available(iOS 16.2, *)
  private static func show(_ arguments: [String: Any]) async throws {
    guard
      let startedAt = date(arguments["startedAt"]),
      let endsAt = date(arguments["endsAt"]),
      let exercise = arguments["exercise"] as? String,
      let nextSet = (arguments["nextSet"] as? NSNumber)?.intValue,
      let setCount = (arguments["setCount"] as? NSNumber)?.intValue
    else {
      throw RestCountdownError.badArguments
    }
    let state = RestActivityAttributes.ContentState(
      startedAt: startedAt,
      endsAt: endsAt,
      exercise: exercise,
      nextSet: nextSet,
      setCount: setCount
    )
    // Stale from the end of the rest on: the activity then says it is over,
    // even with the app asleep.
    let content = ActivityContent(state: state, staleDate: endsAt)

    let activities = Activity<RestActivityAttributes>.activities
    if let current = activities.first {
      await current.update(content)
      for other in activities.dropFirst() {
        await other.end(nil, dismissalPolicy: .immediate)
      }
      return
    }
    guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
    _ = try Activity.request(
      attributes: RestActivityAttributes(),
      content: content,
      pushType: nil
    )
  }

  @available(iOS 16.2, *)
  private static func end() async {
    for activity in Activity<RestActivityAttributes>.activities {
      await activity.end(nil, dismissalPolicy: .immediate)
    }
  }

  /// When "Pomiń" was pressed on the countdown, in milliseconds since the
  /// epoch, given once; nil if it was not.
  private static func takeSkip() -> NSNumber? {
    let defaults = UserDefaults.standard
    guard let at = defaults.object(forKey: RestSkip.skippedAtKey) as? NSNumber else {
      return nil
    }
    defaults.removeObject(forKey: RestSkip.skippedAtKey)
    return at
  }

  /// A moment sent from Dart as milliseconds since the epoch.
  private static func date(_ value: Any?) -> Date? {
    guard let milliseconds = (value as? NSNumber)?.doubleValue else { return nil }
    return Date(timeIntervalSince1970: milliseconds / 1000)
  }
}

private enum RestCountdownError: Error {
  case badArguments
}
