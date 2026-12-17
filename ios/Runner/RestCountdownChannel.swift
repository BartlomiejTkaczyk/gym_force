import ActivityKit
import Flutter
import Foundation

/// The rest countdown of lib/features/training/infrastructure/adapters/
/// live_activity_rest_countdown.dart: starts, moves and ends the Live
/// Activity drawn by the RestActivity extension. Before iOS 16.2, or with
/// Live Activities turned off in the settings, it does nothing.
enum RestCountdownChannel {
  static func register(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "gym_force/rest_countdown",
      binaryMessenger: messenger
    )
    channel.setMethodCallHandler { call, result in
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
      let next = arguments["next"] as? String
    else {
      throw RestCountdownError.badArguments
    }
    let state = RestActivityAttributes.ContentState(
      startedAt: startedAt,
      endsAt: endsAt,
      next: next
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

  /// A moment sent from Dart as milliseconds since the epoch.
  private static func date(_ value: Any?) -> Date? {
    guard let milliseconds = (value as? NSNumber)?.doubleValue else { return nil }
    return Date(timeIntervalSince1970: milliseconds / 1000)
  }
}

private enum RestCountdownError: Error {
  case badArguments
}
