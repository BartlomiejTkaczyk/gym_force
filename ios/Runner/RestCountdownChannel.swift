import ActivityKit
import Flutter
import Foundation

/// The rest countdown of lib/features/training/infrastructure/adapters/
/// live_activity_rest_countdown.dart: starts, moves and ends the Live
/// Activity drawn by the RestActivity extension, and passes on "Skip"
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
      let setCount = (arguments["setCount"] as? NSNumber)?.intValue,
      let textMap = arguments["texts"] as? [String: String],
      let texts = RestActivityAttributes.Texts(textMap)
    else {
      throw RestCountdownError.badArguments
    }
    let state = RestActivityAttributes.ContentState(
      startedAt: startedAt,
      endsAt: endsAt,
      exercise: exercise,
      nextSet: nextSet,
      setCount: setCount,
      texts: texts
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

  /// When "Skip" was pressed on the countdown, in milliseconds since the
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

@available(iOS 16.2, *)
extension RestActivityAttributes.Texts {
  /// The texts sent from Dart; nil when one is missing. In an extension,
  /// so the struct keeps its memberwise initializer.
  init?(_ map: [String: String]) {
    guard
      let title = map["title"],
      let overTitle = map["overTitle"],
      let now = map["now"],
      let next = map["next"],
      let nextSet = map["nextSet"],
      let setNow = map["setNow"],
      let skip = map["skip"],
      let trackLabel = map["trackLabel"],
      let trackOverLabel = map["trackOverLabel"]
    else {
      return nil
    }
    self.init(
      title: title,
      overTitle: overTitle,
      now: now,
      next: next,
      nextSet: nextSet,
      setNow: setNow,
      skip: skip,
      trackLabel: trackLabel,
      trackOverLabel: trackOverLabel
    )
  }
}

private enum RestCountdownError: Error {
  case badArguments
}
