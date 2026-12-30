import WidgetKit
import SwiftUI

struct WeatherTimeWidget: Widget {
    let kind = "WeatherTimeWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardTimelineProvider()) { entry in
            WeatherTimeWidgetView(entry: entry)
                .containerBackground(for: .widget) {
                    LinearGradient(
                        colors: entry.config.selectedTheme.gradientColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                }
        }
        .configurationDisplayName("Hava & Saat")
        .description("Seçili temanızla saat ve anlık hava durumunu gösterir.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct WeatherTimeWidgetView: View {
    let entry: DashboardWidgetEntry

    var body: some View {
        let temp = entry.config.measurementSystem == .metric
            ? Int(entry.config.metrics.temperatureC.rounded())
            : Int(((entry.config.metrics.temperatureC * 9 / 5) + 32).rounded())

        VStack(alignment: .leading, spacing: 6) {
            Text(entry.date, style: .time)
                .font(.system(size: 26, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
            HStack(spacing: 6) {
                Image(systemName: "cloud.sun.fill")
                    .symbolRenderingMode(.multicolor)
                Text("\(temp)\(entry.config.measurementSystem.tempUnit)")
                    .font(.headline)
                    .foregroundStyle(.white)
            }
            Text(entry.config.metrics.weatherCondition)
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.75))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
}

struct SpeedTripWidget: Widget {
    let kind = "SpeedTripWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardTimelineProvider()) { entry in
            SpeedTripWidgetView(entry: entry)
                .containerBackground(for: .widget) {
                    LinearGradient(
                        colors: entry.config.selectedTheme.gradientColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                }
        }
        .configurationDisplayName("Hız & Sürüş")
        .description("Anlık hız göstergesi ve menzil bilgisini gösterir.")
        .supportedFamilies([.systemSmall])
    }
}

struct SpeedTripWidgetView: View {
    let entry: DashboardWidgetEntry

    var body: some View {
        let speed = entry.config.measurementSystem == .metric
            ? Int(entry.config.metrics.speedKmh.rounded())
            : Int((entry.config.metrics.speedKmh * 0.621371).rounded())
        let range = entry.config.measurementSystem == .metric
            ? Int(entry.config.metrics.rangeKm.rounded())
            : Int((entry.config.metrics.rangeKm * 0.621371).rounded())

        VStack(spacing: 6) {
            Gauge(value: min(entry.config.metrics.speedKmh, 220), in: 0...220) {
                EmptyView()
            } currentValueLabel: {
                Text("\(speed)")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }
            .gaugeStyle(.accessoryCircularCapacity)
            .tint(entry.config.selectedAccent.color)

            Text("Menzil: \(range) \(entry.config.measurementSystem.distanceUnit)")
                .font(.caption2.weight(.medium))
                .foregroundStyle(.white.opacity(0.8))
        }
    }
}

struct MediaPlayerWidget: Widget {
    let kind = "MediaPlayerWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardTimelineProvider()) { entry in
            MediaPlayerWidgetView(entry: entry)
                .containerBackground(for: .widget) {
                    LinearGradient(
                        colors: entry.config.selectedTheme.gradientColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                }
        }
        .configurationDisplayName("Medya Oynatıcı")
        .description("Çalan parça ve sanatçı bilgisini görüntüler.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct MediaPlayerWidgetView: View {
    let entry: DashboardWidgetEntry

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: entry.config.metrics.isPlaying ? "waveform.circle.fill" : "play.circle.fill")
                .font(.largeTitle)
                .foregroundStyle(entry.config.selectedAccent.color)
            Text(entry.config.metrics.trackTitle)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.white)
                .lineLimit(1)
            Text(entry.config.metrics.trackArtist)
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.7))
                .lineLimit(1)
        }
    }
}

struct VehicleStatusWidget: Widget {
    let kind = "VehicleStatusWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardTimelineProvider()) { entry in
            VehicleStatusWidgetView(entry: entry)
                .containerBackground(for: .widget) {
                    LinearGradient(
                        colors: entry.config.selectedTheme.gradientColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                }
        }
        .configurationDisplayName("Araç Durumu")
        .description("Şarj yüzdesi, menzil ve motor sıcaklığını özetler.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct VehicleStatusWidgetView: View {
    let entry: DashboardWidgetEntry

    var body: some View {
        let range = entry.config.measurementSystem == .metric
            ? Int(entry.config.metrics.fuelRangeKm.rounded())
            : Int((entry.config.metrics.fuelRangeKm * 0.621371).rounded())

        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "car.fill")
                    .foregroundStyle(entry.config.selectedAccent.color)
                Text("Araç Durumu")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.white)
            }
            ProgressView(value: Double(entry.config.metrics.batteryPercent), total: 100)
                .tint(.green)
            HStack {
                Text("Şarj %\(entry.config.metrics.batteryPercent)")
                Spacer()
                Text("\(range) \(entry.config.measurementSystem.distanceUnit)")
            }
            .font(.caption2)
            .foregroundStyle(.white.opacity(0.85))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
}
