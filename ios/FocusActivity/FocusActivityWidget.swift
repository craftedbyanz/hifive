// The FocusActivity widget extension: a running focus session on the lock
// screen and in the Dynamic Island, drawn in hifive's indigo with the plant
// the learner is growing; and the "Ôn hôm nay" home screen widget.
import ActivityKit
import SwiftUI
import WidgetKit

@main
struct FocusActivityBundle: WidgetBundle {
  var body: some Widget {
    FocusLiveActivity()
    TodayWidget()
  }
}

private let ink = Color(red: 0.16, green: 0.18, blue: 0.55)
private let mint = Color(red: 0.62, green: 0.93, blue: 0.70)

struct FocusLiveActivity: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: FocusAttributes.self) { context in
      LockScreenView(attributes: context.attributes, state: context.state)
        .activityBackgroundTint(ink.opacity(0.82))
        .activitySystemActionForegroundColor(.white)
    } dynamicIsland: { context in
      DynamicIsland {
        DynamicIslandExpandedRegion(.leading) {
          PlantImage(version: context.state.plant).frame(width: 56, height: 56)
        }
        DynamicIslandExpandedRegion(.trailing) {
          TimerText(state: context.state)
            .font(.system(size: 30, weight: .semibold).monospacedDigit())
            .foregroundColor(mint)
            .frame(maxWidth: 110, alignment: .trailing)
        }
        DynamicIslandExpandedRegion(.bottom) {
          VStack(alignment: .leading, spacing: 6) {
            TagLabel(attributes: context.attributes)
            SessionProgress(state: context.state)
          }
        }
      } compactLeading: {
        Image(systemName: "leaf.fill").foregroundColor(mint)
      } compactTrailing: {
        TimerText(state: context.state)
          .monospacedDigit()
          .foregroundColor(mint)
          .frame(maxWidth: 52)
      } minimal: {
        Image(systemName: "leaf.fill").foregroundColor(mint)
      }
    }
  }
}

private struct LockScreenView: View {
  let attributes: FocusAttributes
  let state: FocusAttributes.ContentState

  var body: some View {
    HStack(spacing: 14) {
      ZStack {
        Circle().fill(
          LinearGradient(
            colors: [Color(red: 0.93, green: 1, blue: 0.86), Color(red: 0.80, green: 0.93, blue: 0.62)],
            startPoint: .top, endPoint: .bottom))
        // The picture is round and fills the circle, edge to edge.
        PlantImage(version: state.plant)
      }
      .frame(width: 76, height: 76)
      .clipShape(Circle())
      VStack(alignment: .leading, spacing: 6) {
        TimerText(state: state)
          .font(.system(size: 34, weight: .semibold).monospacedDigit())
          .foregroundColor(.white)
        TagLabel(attributes: attributes)
        SessionProgress(state: state)
      }
      Spacer(minLength: 0)
      if #available(iOS 17, *) {
        Button(intent: StopFocusIntent()) {
          Image(systemName: "xmark")
            .font(.system(size: 15, weight: .bold))
            .foregroundColor(.white)
            .frame(width: 36, height: 36)
            .background(Circle().fill(Color.white.opacity(0.18)))
        }
        .buttonStyle(.plain)
      }
    }
    .padding(16)
  }
}

/// The time left, counting down by itself; up from the start for the
/// stopwatch.
private struct TimerText: View {
  let state: FocusAttributes.ContentState

  var body: some View {
    if let end = state.end, end > state.start {
      Text(timerInterval: state.start...end, countsDown: true)
    } else {
      Text(state.start, style: .timer)
    }
  }
}

private struct SessionProgress: View {
  let state: FocusAttributes.ContentState

  var body: some View {
    if let end = state.end, end > state.start {
      ProgressView(timerInterval: state.start...end, countsDown: false) {
        EmptyView()
      } currentValueLabel: {
        EmptyView()
      }
      .tint(mint)
    }
  }
}

private struct TagLabel: View {
  let attributes: FocusAttributes

  var body: some View {
    HStack(spacing: 6) {
      Circle().fill(Color(hex: attributes.color) ?? mint).frame(width: 8, height: 8)
      Text(attributes.tag)
        .font(.system(size: 14, weight: .medium))
        .foregroundColor(.white.opacity(0.8))
        .lineLimit(1)
    }
  }
}

/// The plant the app last drew into the shared container, or a leaf until
/// it has.
private struct PlantImage: View {
  let version: Int

  var body: some View {
    if let url = FileManager.default
      .containerURL(forSecurityApplicationGroupIdentifier: focusAppGroup)?
      .appendingPathComponent(focusPlantFile(version)),
      let image = UIImage(contentsOfFile: url.path)
    {
      Image(uiImage: image).resizable().scaledToFit()
    } else {
      Image(systemName: "leaf.fill")
        .resizable()
        .scaledToFit()
        .foregroundColor(mint)
        .padding(14)
    }
  }
}

private extension Color {
  init?(hex: String) {
    var text = hex.trimmingCharacters(in: .whitespaces)
    if text.hasPrefix("#") { text.removeFirst() }
    guard text.count == 6, let value = UInt32(text, radix: 16) else { return nil }
    self.init(
      red: Double((value >> 16) & 0xff) / 255,
      green: Double((value >> 8) & 0xff) / 255,
      blue: Double(value & 0xff) / 255)
  }
}

// MARK: - Home screen widget

/// What the app last sent (`todayWidgetData` in the app): words due now and
/// at each coming hour, today's new words until the study day ends, the
/// streak, the study tree, and every word already in the app's language.
private struct TodayData: Decodable {
  struct Point: Decodable {
    let at: Double
    let due: Int
  }
  struct Labels: Decodable {
    let title, due, done, fresh, tree, streak: String
  }
  let points: [Point]
  let fresh: Int
  let freshUntil: Double
  let streak: Int
  let growing: Int
  let needed: Int
  let labels: Labels

  static func load() -> TodayData? {
    guard let json = UserDefaults(suiteName: focusAppGroup)?.string(forKey: todayWidgetKey),
      let data = json.data(using: .utf8)
    else { return nil }
    return try? JSONDecoder().decode(TodayData.self, from: data)
  }
}

private struct TodayEntry: TimelineEntry {
  let date: Date
  let data: TodayData?
  /// Words due at [date], from the point in force then.
  let due: Int
  /// Whether today's new words still count at [date].
  let freshToday: Bool
}

private struct TodayProvider: TimelineProvider {
  func placeholder(in context: Context) -> TodayEntry {
    TodayEntry(date: Date(), data: nil, due: 0, freshToday: false)
  }

  func getSnapshot(in context: Context, completion: @escaping (TodayEntry) -> Void) {
    completion(entries().first ?? placeholder(in: context))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<TodayEntry>) -> Void) {
    let list = entries()
    completion(Timeline(entries: list.isEmpty ? [placeholder(in: context)] : list, policy: .atEnd))
  }

  /// One entry a point, from the one in force now on; the app sends new
  /// ones whenever something changes.
  private func entries() -> [TodayEntry] {
    guard let data = TodayData.load() else { return [] }
    let now = Date()
    let points = data.points.map { (Date(timeIntervalSince1970: $0.at / 1000), $0.due) }
    let current = points.last(where: { $0.0 <= now }) ?? points.first
    let freshUntil = Date(timeIntervalSince1970: data.freshUntil / 1000)
    var list: [TodayEntry] = []
    if let current {
      list.append(TodayEntry(date: now, data: data, due: current.1, freshToday: now < freshUntil))
    }
    for (at, due) in points where at > now {
      list.append(TodayEntry(date: at, data: data, due: due, freshToday: at < freshUntil))
    }
    return list
  }
}

struct TodayWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: todayWidgetKind, provider: TodayProvider()) { entry in
      TodayView(entry: entry)
    }
    .configurationDisplayName("hifive")
    .description("Ôn hôm nay · Today's review")
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}

private struct TodayView: View {
  @Environment(\.widgetFamily) private var family
  let entry: TodayEntry

  private var fresh: Int { entry.freshToday ? entry.data?.fresh ?? 0 : 0 }
  private var done: Bool { entry.due == 0 && fresh == 0 }

  var body: some View {
    content
      .widgetURL(URL(string: "hifive://today"))
      .modifier(TodayBackground())
  }

  @ViewBuilder private var content: some View {
    if let data = entry.data {
      if family == .systemMedium {
        HStack(spacing: 16) {
          TreeCircle().frame(width: 92, height: 92)
          VStack(alignment: .leading, spacing: 6) {
            Text(data.labels.title.uppercased())
              .font(.system(size: 11, weight: .bold))
              .tracking(1.2)
              .foregroundColor(.white.opacity(0.65))
            Count(entry: entry, data: data, done: done, size: 30)
            if fresh > 0 && !done { FreshLabel(text: data.labels.fresh) }
            TreeProgress(data: data)
          }
          Spacer(minLength: 0)
        }
      } else {
        VStack(alignment: .leading, spacing: 4) {
          HStack(alignment: .top) {
            TreeCircle().frame(width: 52, height: 52)
            Spacer(minLength: 0)
            StreakLabel(data: data)
          }
          Spacer(minLength: 0)
          Count(entry: entry, data: data, done: done, size: 26)
          if fresh > 0 && !done { FreshLabel(text: data.labels.fresh) }
        }
      }
    } else {
      VStack(spacing: 8) {
        Image(systemName: "leaf.fill").font(.system(size: 30)).foregroundColor(mint)
        Text("hifive").font(.system(size: 17, weight: .bold)).foregroundColor(.white)
      }
    }
  }
}

/// hifive's indigo behind the widget, as on the lock screen.
private struct TodayBackground: ViewModifier {
  private let fill = LinearGradient(
    colors: [Color(red: 0.24, green: 0.27, blue: 0.70), ink],
    startPoint: .topLeading, endPoint: .bottomTrailing)

  func body(content: Content) -> some View {
    if #available(iOS 17, *) {
      content.containerBackground(for: .widget) { fill }
    } else {
      content.padding(16).background(fill)
    }
  }
}

/// The words due, or "done" with a tick once nothing is left today.
private struct Count: View {
  let entry: TodayEntry
  let data: TodayData
  let done: Bool
  let size: CGFloat

  var body: some View {
    if done {
      HStack(spacing: 6) {
        Image(systemName: "checkmark.seal.fill").foregroundColor(mint)
        Text(data.labels.done)
          .foregroundColor(.white)
          .lineLimit(1)
          .minimumScaleFactor(0.7)
      }
      .font(.system(size: size * 0.62, weight: .bold))
    } else {
      VStack(alignment: .leading, spacing: 0) {
        Text("\(entry.due)")
          .font(.system(size: size + 8, weight: .heavy).monospacedDigit())
          .foregroundColor(.white)
        Text(data.labels.due)
          .font(.system(size: 13, weight: .semibold))
          .foregroundColor(.white.opacity(0.75))
          .lineLimit(1)
      }
    }
  }
}

private struct FreshLabel: View {
  let text: String
  var body: some View {
    Text(text)
      .font(.system(size: 12, weight: .bold))
      .foregroundColor(mint)
      .lineLimit(1)
  }
}

private struct StreakLabel: View {
  let data: TodayData
  var body: some View {
    HStack(spacing: 3) {
      Image(systemName: "flame.fill")
        .foregroundColor(data.streak > 0 ? Color(red: 1, green: 0.55, blue: 0.2) : .white.opacity(0.4))
      Text(data.labels.streak).foregroundColor(.white)
    }
    .font(.system(size: 12, weight: .bold))
  }
}

/// The study tree's waterings towards its next tree, with the streak.
private struct TreeProgress: View {
  let data: TodayData
  var body: some View {
    VStack(alignment: .leading, spacing: 4) {
      HStack {
        Text(data.labels.tree)
          .font(.system(size: 11, weight: .semibold))
          .foregroundColor(.white.opacity(0.75))
          .lineLimit(1)
        Spacer(minLength: 4)
        StreakLabel(data: data)
      }
      ProgressView(value: Double(min(data.growing, data.needed)), total: Double(max(data.needed, 1)))
        .tint(mint)
    }
  }
}

/// The study tree as the app last drew it, on its sunlit patch.
private struct TreeCircle: View {
  var body: some View {
    ZStack {
      Circle().fill(
        LinearGradient(
          colors: [Color(red: 0.93, green: 1, blue: 0.86), Color(red: 0.80, green: 0.93, blue: 0.62)],
          startPoint: .top, endPoint: .bottom))
      if let url = FileManager.default
        .containerURL(forSecurityApplicationGroupIdentifier: focusAppGroup)?
        .appendingPathComponent(todayTreeFile),
        let image = UIImage(contentsOfFile: url.path)
      {
        Image(uiImage: image).resizable().scaledToFit()
      } else {
        Image(systemName: "leaf.fill")
          .resizable()
          .scaledToFit()
          .foregroundColor(Color(red: 0.3, green: 0.6, blue: 0.35))
          .padding(14)
      }
    }
    .clipShape(Circle())
  }
}

