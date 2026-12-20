import ActivityKit
import AppIntents
import SwiftUI
import WidgetKit

/// The countdown of a rest on the Lock Screen and in the Dynamic Island: a
/// track from set to set that fills as the rest goes by. The system counts
/// the time itself; the app only says when the rest ends. Past that moment
/// the activity is stale and says the rest is over. Its texts come from
/// the app, in the app's language.
struct RestActivityWidget: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: RestActivityAttributes.self) { context in
      VStack(spacing: 18) {
        HStack(alignment: .firstTextBaseline) {
          RestTitle(state: context.state, isOver: context.isStale)
          Spacer(minLength: 12)
          RestTime(state: context.state, isOver: context.isStale)
        }
        SetTrack(state: context.state, isOver: context.isStale)
        NextSetRow(state: context.state, isOver: context.isStale)
      }
      .padding(.horizontal, 20)
      .padding(.top, 20)
      .padding(.bottom, 18)
      .activityBackgroundTint(Color.black)
      .activitySystemActionForegroundColor(RestColors.apricot)
    } dynamicIsland: { context in
      DynamicIsland {
        DynamicIslandExpandedRegion(.leading, priority: 1) {
          RestTitle(state: context.state, isOver: context.isStale)
            .padding(.leading, 6)
        }
        DynamicIslandExpandedRegion(.trailing) {
          RestTime(state: context.state, isOver: context.isStale)
            .padding(.trailing, 6)
        }
        DynamicIslandExpandedRegion(.bottom) {
          VStack(spacing: 16) {
            SetTrack(state: context.state, isOver: context.isStale)
            NextSetRow(state: context.state, isOver: context.isStale)
          }
          .padding(.horizontal, 6)
          .padding(.top, 10)
          .padding(.bottom, 4)
        }
      } compactLeading: {
        // The first half of the way from the set done to the next one;
        // the track seems to go on behind the camera.
        HStack(spacing: 0) {
          SetStop(set: context.state.nextSet - 1, look: .done, size: 19)
            .zIndex(1)
          TrackSegment(
            interval: firstHalf(context.state),
            isFull: context.isStale,
            height: 9
          )
          .frame(width: 26)
          .padding(.leading, -9)
        }
      } compactTrailing: {
        HStack(spacing: 6) {
          HStack(spacing: 0) {
            TrackSegment(
              interval: secondHalf(context.state),
              isFull: context.isStale,
              height: 9
            )
            .frame(width: 14)
            .padding(.trailing, -9)
            SetStop(
              set: context.state.nextSet,
              look: context.isStale ? .now : .ahead,
              size: 19
            )
            .zIndex(1)
          }
          RestTime(state: context.state, isOver: context.isStale)
        }
      } minimal: {
        ZStack {
          Circle().fill(RestColors.apricot)
          Image(systemName: context.isStale ? "checkmark" : "dumbbell.fill")
            .font(.system(size: 11, weight: .bold))
            .foregroundStyle(RestColors.night)
        }
        .frame(width: 23, height: 23)
      }
      .keylineTint(RestColors.apricot)
    }
  }
}

/// E.g. "Rest · Leg press", or "Rest is over" once it is over.
private struct RestTitle: View {
  let state: RestActivityAttributes.ContentState
  let isOver: Bool

  var body: some View {
    Text(isOver ? state.texts.overTitle : state.texts.title)
      .font(.system(size: 17, weight: .medium))
      .foregroundStyle(RestColors.apricotSoft)
      .lineLimit(1)
      .minimumScaleFactor(0.8)
  }
}

/// The time left, counted down by the system, e.g. "1:05"; e.g. "Now" once
/// the rest is over.
private struct RestTime: View {
  let state: RestActivityAttributes.ContentState
  let isOver: Bool

  var body: some View {
    Group {
      if isOver {
        Text(state.texts.now)
      } else {
        // A counting text takes all the width it is offered.
        Text(timerInterval: whole(state), countsDown: true)
          .monospacedDigit()
          .multilineTextAlignment(.trailing)
          .frame(maxWidth: 58, alignment: .trailing)
      }
    }
    .font(.system(size: 17, weight: .semibold))
    .foregroundStyle(RestColors.apricot)
    .lineLimit(1)
  }
}

/// The sets of the exercise as stops on a track. Those done are ticked;
/// the way to the next one fills as the rest goes by.
private struct SetTrack: View {
  let state: RestActivityAttributes.ContentState
  let isOver: Bool

  var body: some View {
    let count = max(state.setCount, state.nextSet, 2)
    // Smaller stops for an exercise of many sets.
    let stop: CGFloat = count <= 5 ? 38 : (count <= 7 ? 30 : 24)
    let bar: CGFloat = (stop * 0.52).rounded()

    HStack(spacing: 0) {
      ForEach(1...count, id: \.self) { set in
        if set > 1 {
          segment(to: set, height: bar)
            // Runs under the stops at both its ends.
            .padding(.horizontal, -stop / 2)
        }
        SetStop(set: set, look: look(of: set), size: stop)
          .zIndex(1)
      }
    }
    .background(
      Capsule().fill(RestColors.track).frame(height: bar)
    )
    .accessibilityElement(children: .ignore)
    .accessibilityLabel(
      isOver ? state.texts.trackOverLabel : state.texts.trackLabel
    )
  }

  private func look(of set: Int) -> SetStop.Look {
    if set < state.nextSet { return .done }
    if set == state.nextSet && isOver { return .now }
    return .ahead
  }

  /// The piece of the track that leads to [set].
  @ViewBuilder
  private func segment(to set: Int, height: CGFloat) -> some View {
    if set < state.nextSet {
      Rectangle().fill(RestColors.apricot).frame(height: height)
    } else if set == state.nextSet {
      TrackSegment(interval: whole(state), isFull: isOver, height: height)
    } else {
      Color.clear.frame(height: height)
    }
  }
}

/// A piece of the track that fills over [interval], from left to right;
/// drawn by the system's own bar, the only one it moves by itself.
private struct TrackSegment: View {
  let interval: ClosedRange<Date>
  let isFull: Bool
  let height: CGFloat

  var body: some View {
    ZStack {
      Rectangle().fill(RestColors.track)
      if isFull {
        Rectangle().fill(RestColors.apricot)
      } else {
        ProgressView(timerInterval: interval, countsDown: false) {
          EmptyView()
        } currentValueLabel: {
          EmptyView()
        }
        .progressViewStyle(.linear)
        .tint(RestColors.apricot)
        // The system's bar is 4 points high.
        .scaleEffect(x: 1, y: height / 4, anchor: .center)
      }
    }
    .frame(height: height)
    .clipped()
  }
}

/// A set on the track.
private struct SetStop: View {
  enum Look {
    /// Done: ticked.
    case done
    /// The one the rest has just ended before: lit up.
    case now
    /// Still to do.
    case ahead
  }

  let set: Int
  let look: Look
  let size: CGFloat

  var body: some View {
    ZStack {
      Circle().fill(background)
      if look == .done {
        Image(systemName: "checkmark")
          .font(.system(size: size * 0.42, weight: .heavy))
          .foregroundStyle(RestColors.night)
      } else {
        Text("\(set)")
          .font(.system(size: size * 0.42, weight: .bold))
          .foregroundStyle(look == .now ? RestColors.night : RestColors.apricotLight)
      }
    }
    .frame(width: size, height: size)
    .overlay(
      Circle()
        .stroke(RestColors.apricot.opacity(look == .now ? 0.4 : 0), lineWidth: size * 0.13)
        .padding(-size * 0.065)
    )
  }

  private var background: Color {
    switch look {
    case .done: return RestColors.apricot
    case .now: return RestColors.apricotLight
    case .ahead: return RestColors.stop
    }
  }
}

/// What comes after the rest, with "Skip" while it goes on.
private struct NextSetRow: View {
  let state: RestActivityAttributes.ContentState
  let isOver: Bool

  var body: some View {
    HStack(spacing: 12) {
      ZStack {
        Circle().fill(RestColors.track)
        Image(systemName: "dumbbell.fill")
          .font(.system(size: 17, weight: .semibold))
          .foregroundStyle(RestColors.apricot)
      }
      .frame(width: 44, height: 44)

      VStack(alignment: .leading, spacing: 1) {
        if isOver {
          Text(state.texts.setNow)
            .font(.system(size: 17, weight: .bold))
            .foregroundStyle(.white)
          Text(state.exercise)
            .font(.system(size: 13))
            .foregroundStyle(.white.opacity(0.6))
        } else {
          Text(state.texts.next)
            .font(.system(size: 13))
            .foregroundStyle(.white.opacity(0.6))
          Text(state.texts.nextSet)
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(.white)
        }
      }
      .lineLimit(1)

      Spacer(minLength: 8)

      if !isOver {
        SkipButton(label: state.texts.skip)
      }
    }
  }
}

/// "Skip": ends the rest without opening the app. Buttons on a Live
/// Activity came with iOS 17; before it there is none.
private struct SkipButton: View {
  let label: String

  var body: some View {
    if #available(iOS 17.0, *) {
      Button(intent: SkipRestIntent()) {
        Label(label, systemImage: "forward.end.fill")
          .font(.system(size: 15, weight: .semibold))
          .foregroundStyle(.white)
          .padding(.horizontal, 16)
          .frame(height: 44)
          .background(Capsule().fill(RestColors.button))
      }
      .buttonStyle(.plain)
    }
  }
}

/// From the start of the rest to its end; never backwards, which a range
/// does not allow.
private func whole(_ state: RestActivityAttributes.ContentState) -> ClosedRange<Date> {
  state.startedAt...max(state.startedAt, state.endsAt)
}

private func middle(_ state: RestActivityAttributes.ContentState) -> Date {
  let range = whole(state)
  return range.lowerBound.addingTimeInterval(
    range.upperBound.timeIntervalSince(range.lowerBound) / 2
  )
}

private func firstHalf(_ state: RestActivityAttributes.ContentState) -> ClosedRange<Date> {
  whole(state).lowerBound...middle(state)
}

private func secondHalf(_ state: RestActivityAttributes.ContentState) -> ClosedRange<Date> {
  middle(state)...whole(state).upperBound
}

/// One colour in a few shades on black: the app's apricot, from
/// lib/shared/theme/app_colors.dart, and browns mixed from it.
private enum RestColors {
  /// AppColors.brand400.
  static let apricot = Color(red: 0xF5 / 255, green: 0xA4 / 255, blue: 0x6F / 255)
  /// AppColors.brand300.
  static let apricotLight = Color(red: 0xFF / 255, green: 0xC4 / 255, blue: 0x99 / 255)
  /// The title: apricot, a step quieter.
  static let apricotSoft = Color(red: 0xD8 / 255, green: 0x97 / 255, blue: 0x6A / 255)
  /// The empty track.
  static let track = Color(red: 0x4A / 255, green: 0x2E / 255, blue: 0x1C / 255)
  /// A set still to do.
  static let stop = Color(red: 0x6B / 255, green: 0x42 / 255, blue: 0x29 / 255)
  /// AppColors.night900.
  static let night = Color(red: 0x30 / 255, green: 0x33 / 255, blue: 0x2C / 255)
  /// "Skip".
  static let button = Color(red: 0x2C / 255, green: 0x2C / 255, blue: 0x2A / 255)
}
