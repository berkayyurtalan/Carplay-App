import SwiftUI

struct GlassCard<Content: View>: View {
    let cornerRadius: Double
    let content: () -> Content

    init(cornerRadius: Double = 18, @ViewBuilder content: @escaping () -> Content) {
        self.cornerRadius = cornerRadius
        self.content = content
    }

    var body: some View {
        content()
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color.white.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .stroke(Color.white.opacity(0.14), lineWidth: 1)
                    )
            )
    }
}

struct WeatherTimeCardView: View {
    let config: DashboardConfig

    var body: some View {
        let temp = config.measurementSystem == .metric
            ? Int(config.metrics.temperatureC.rounded())
            : Int(((config.metrics.temperatureC * 9 / 5) + 32).rounded())

        VStack(alignment: .leading, spacing: 8) {
            Text("Hava & Saat")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.white.opacity(0.75))

            Text(Date.now, style: .time)
                .font(.system(size: 26, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            HStack(spacing: 8) {
                Image(systemName: "cloud.sun.fill")
                    .font(.title3)
                    .symbolRenderingMode(.multicolor)
                VStack(alignment: .leading, spacing: 1) {
                    Text("\(temp)\(config.measurementSystem.tempUnit)")
                        .font(.headline)
                        .foregroundStyle(.white)
                    Text(config.metrics.weatherCondition)
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.75))
                        .lineLimit(1)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
}

struct SpeedTripCardView: View {
    let config: DashboardConfig

    var body: some View {
        let speed = config.measurementSystem == .metric
            ? Int(config.metrics.speedKmh.rounded())
            : Int((config.metrics.speedKmh * 0.621371).rounded())
        let range = config.measurementSystem == .metric
            ? Int(config.metrics.rangeKm.rounded())
            : Int((config.metrics.rangeKm * 0.621371).rounded())
        let trip = config.measurementSystem == .metric
            ? Int(config.metrics.tripDistanceKm.rounded())
            : Int((config.metrics.tripDistanceKm * 0.621371).rounded())

        VStack(spacing: 8) {
            Text("Hız & Sürüş")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.white.opacity(0.75))
                .frame(maxWidth: .infinity, alignment: .leading)

            Gauge(value: min(config.metrics.speedKmh, 220), in: 0...220) {
                EmptyView()
            } currentValueLabel: {
                VStack(spacing: -2) {
                    Text("\(speed)")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Text(config.measurementSystem.speedUnit)
                        .font(.system(size: 9, weight: .medium))
                        .foregroundStyle(.white.opacity(0.7))
                }
            }
            .gaugeStyle(.accessoryCircularCapacity)
            .tint(config.selectedAccent.color)
            .scaleEffect(1.05)

            HStack {
                Text("Menzil")
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.65))
                Spacer()
                Text("\(range) \(config.measurementSystem.distanceUnit)")
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.white)
            }
            HStack {
                Text("Yol")
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.65))
                Spacer()
                Text("\(trip) \(config.measurementSystem.distanceUnit)")
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.white)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct MediaPlayerCardView: View {
    let config: DashboardConfig
    var onTogglePlay: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 8) {
            Text("Medya Oynatıcı")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.white.opacity(0.75))
                .frame(maxWidth: .infinity, alignment: .leading)

            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [config.selectedAccent.color.opacity(0.85), Color(hex: 0x3B1D5E)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 48, height: 48)
                .overlay(
                    Image(systemName: "music.note")
                        .font(.title3)
                        .foregroundStyle(.white)
                )

            VStack(spacing: 2) {
                Text(config.metrics.trackTitle)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text(config.metrics.trackArtist)
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.65))
                    .lineLimit(1)
            }

            HStack(spacing: 16) {
                Image(systemName: "backward.fill")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.8))
                Button {
                    onTogglePlay?()
                } label: {
                    Image(systemName: config.metrics.isPlaying ? "pause.fill" : "play.fill")
                        .font(.callout)
                        .foregroundStyle(.white)
                }
                .buttonStyle(.plain)
                Image(systemName: "forward.fill")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.8))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct VehicleStatusCardView: View {
    let config: DashboardConfig

    var body: some View {
        let range = config.measurementSystem == .metric
            ? Int(config.metrics.fuelRangeKm.rounded())
            : Int((config.metrics.fuelRangeKm * 0.621371).rounded())
        let engineTemp = config.measurementSystem == .metric
            ? Int(config.metrics.engineTempC.rounded())
            : Int(((config.metrics.engineTempC * 9 / 5) + 32).rounded())

        VStack(alignment: .leading, spacing: 8) {
            Text("Araç Durumu")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.white.opacity(0.75))

            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("\(formatPsi(config.metrics.frontLeftPsi))")
                    Text("\(formatPsi(config.metrics.rearLeftPsi))")
                }
                .font(.system(size: 9, weight: .medium, design: .monospaced))
                .foregroundStyle(.white.opacity(0.8))

                Spacer()
                Image(systemName: "car.top.radiowaves.front.fill")
                    .font(.title2)
                    .foregroundStyle(config.selectedAccent.color)
                Spacer()

                VStack(alignment: .trailing, spacing: 6) {
                    Text("\(formatPsi(config.metrics.frontRightPsi))")
                    Text("\(formatPsi(config.metrics.rearRightPsi))")
                }
                .font(.system(size: 9, weight: .medium, design: .monospaced))
                .foregroundStyle(.white.opacity(0.8))
            }

            ProgressView(value: Double(config.metrics.batteryPercent), total: 100)
                .tint(.green)

            HStack {
                Text("Şarj \(config.metrics.batteryPercent)%")
                Spacer()
                Text("\(range) \(config.measurementSystem.distanceUnit)")
            }
            .font(.system(size: 10, weight: .medium))
            .foregroundStyle(.white.opacity(0.85))

            HStack {
                Text("Motor")
                Spacer()
                Text("\(engineTemp)\(config.measurementSystem.tempUnit)")
            }
            .font(.system(size: 10))
            .foregroundStyle(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private func formatPsi(_ psi: Double) -> String {
        if config.measurementSystem == .metric {
            return String(format: "%.1f bar", psi * 0.0689476)
        }
        return String(format: "%.0f PSI", psi)
    }
}
