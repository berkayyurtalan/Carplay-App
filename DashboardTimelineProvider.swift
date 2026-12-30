import WidgetKit
import SwiftUI

struct DashboardWidgetEntry: TimelineEntry {
    let date: Date
    let config: DashboardConfig
}

struct DashboardTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> DashboardWidgetEntry {
        DashboardWidgetEntry(date: .now, config: DashboardConfig())
    }

    func getSnapshot(in context: Context, completion: @escaping (DashboardWidgetEntry) -> Void) {
        completion(DashboardWidgetEntry(date: .now, config: DashboardStore.load()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<DashboardWidgetEntry>) -> Void) {
        let entry = DashboardWidgetEntry(date: .now, config: DashboardStore.load())
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 15, to: .now) ?? .now.addingTimeInterval(900)
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }
}
