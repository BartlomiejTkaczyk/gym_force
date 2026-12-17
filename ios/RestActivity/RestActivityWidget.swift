import ActivityKit
import SwiftUI
import WidgetKit

/// The countdown of a rest on the Lock Screen and in the Dynamic Island.
/// The system counts the time down itself; the app only says when the rest
/// ends. Past that moment the activity is stale and says the rest is over.
struct RestActivityWidget: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: RestActivityAttributes.self) { context in
      LockScreenView(state: context.state, isOver: context.isStale)
        .activityBackgroundTint(RestColors.night)
        .activitySystemActionForegroundColor(RestColors.apricot)
    } dynamicIsland: { context in
      DynamicIsland {
        DynamicIslandExpandedRegion(.leading) {
          Label(context.isStale ? "Koniec przerwy" : "Przerwa", systemImage: "timer")
            .font(.headline)
            .foregroundStyle(RestColors.apricot)
        }
        DynamicIslandExpandedRegion(.trailing) {
          Countdown(state: context.state, isOver: context.isStale)
            .font(.title2.monospacedDigit().weight(.semibold))
        }
        DynamicIslandExpandedRegion(.bottom) {
          VStack(alignment: .leading, spacing: 6) {
            Text(context.state.next)
              .font(.subheadline)
              .lineLimit(1)
            RestProgress(state: context.state, isOver: context.isStale)
          }
        }
      } compactLeading: {
        Image(systemName: "timer")
          .foregroundStyle(RestColors.apricot)
      } compactTrailing: {
        Countdown(state: context.state, isOver: context.isStale)
          .font(.body.monospacedDigit())
          .frame(maxWidth: 48)
      } minimal: {
        Image(systemName: context.isStale ? "checkmark" : "timer")
          .foregroundStyle(RestColors.apricot)
      }
      .keylineTint(RestColors.apricot)
    }
  }
}

private struct LockScreenView: View {
  let state: RestActivityAttributes.ContentState
  let isOver: Bool

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      HStack {
        Label(isOver ? "Koniec przerwy" : "Przerwa", systemImage: "timer")
          .font(.headline)
          .foregroundStyle(RestColors.apricot)
        Spacer()
        Countdown(state: state, isOver: isOver)
          .font(.title.monospacedDigit().weight(.semibold))
          .foregroundStyle(.white)
      }
      Text(state.next)
        .font(.subheadline)
        .foregroundStyle(.white.opacity(0.8))
        .lineLimit(1)
      RestProgress(state: state, isOver: isOver)
    }
    .padding(16)
  }
}

/// The time left, counted down by the system: e.g. "1:05".
private struct Countdown: View {
  let state: RestActivityAttributes.ContentState
  let isOver: Bool

  var body: some View {
    if isOver {
      Text("0:00")
    } else {
      Text(timerInterval: interval(state), countsDown: true)
        .multilineTextAlignment(.trailing)
    }
  }
}

private struct RestProgress: View {
  let state: RestActivityAttributes.ContentState
  let isOver: Bool

  var body: some View {
    if isOver {
      ProgressView(value: 0)
        .tint(RestColors.apricot)
    } else {
      ProgressView(timerInterval: interval(state), countsDown: true) {
        EmptyView()
      } currentValueLabel: {
        EmptyView()
      }
      .tint(RestColors.apricot)
    }
  }
}

/// From the start of the rest to its end; never backwards, which a range
/// does not allow.
private func interval(_ state: RestActivityAttributes.ContentState) -> ClosedRange<Date> {
  state.startedAt...max(state.startedAt, state.endsAt)
}

/// The app's colours, from lib/shared/theme/app_colors.dart.
private enum RestColors {
  /// AppColors.brand400.
  static let apricot = Color(red: 0xF5 / 255, green: 0xA4 / 255, blue: 0x6F / 255)
  /// AppColors.night900.
  static let night = Color(red: 0x30 / 255, green: 0x33 / 255, blue: 0x2C / 255)
}
