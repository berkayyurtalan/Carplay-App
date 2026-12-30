import SwiftUI

struct ExploreView: View {
    @EnvironmentObject private var store: DashboardStore
    @State private var searchText = ""
    @State private var segment: ExploreSegment = .widgets

    enum ExploreSegment: String, CaseIterable, Identifiable {
        case widgets = "Widget'lar"
        case themes = "Temalar"
        case layouts = "Düzenler"
        var id: String { rawValue }
    }

    private var filteredWidgets: [DashboardWidgetKind] {
        guard !searchText.isEmpty else { return DashboardWidgetKind.allCases }
        return DashboardWidgetKind.allCases.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.subtitle.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Picker("Bölüm", selection: $segment) {
                        ForEach(ExploreSegment.allCases) { item in
                            Text(item.rawValue).tag(item)
                        }
                    }
                    .pickerStyle(.segmented)

                    themeStrip
                    accentStrip

                    switch segment {
                    case .widgets:
                        widgetsGrid
                    case .themes:
                        themesDetailList
                    case .layouts:
                        layoutsPreview
                    }
                }
                .padding()
            }
            .background(
                LinearGradient(
                    colors: store.config.selectedTheme.gradientColors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Dashboard Studio")
            .searchable(text: $searchText, prompt: "Widget veya tema ara")
        }
    }

    private var themeStrip: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Aktif Tema")
                .font(.headline)
                .foregroundStyle(.white)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(DashboardTheme.allCases) { theme in
                        let isSelected = store.config.selectedTheme == theme
                        Button {
                            withAnimation(.spring(duration: 0.3)) {
                                store.config.selectedTheme = theme
                            }
                        } label: {
                            VStack(spacing: 6) {
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(
                                        LinearGradient(
                                            colors: theme.gradientColors,
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 84, height: 52)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                                            .stroke(
                                                isSelected ? store.config.selectedAccent.color : Color.white.opacity(0.18),
                                                lineWidth: isSelected ? 2.5 : 1
                                            )
                                    )
                                Text(theme.title)
                                    .font(.caption2)
                                    .foregroundStyle(isSelected ? .white : .white.opacity(0.7))
                                    .lineLimit(1)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private var accentStrip: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Vurgu Rengi")
                .font(.headline)
                .foregroundStyle(.white)

            HStack(spacing: 12) {
                ForEach(AccentPalette.allCases) { palette in
                    let isSelected = store.config.selectedAccent == palette
                    Button {
                        withAnimation(.spring(duration: 0.25)) {
                            store.config.selectedAccent = palette
                        }
                    } label: {
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(palette.color)
                            .frame(height: 36)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .stroke(.white, lineWidth: isSelected ? 2.5 : 0)
                            )
                            .overlay(
                                Image(systemName: "checkmark")
                                    .font(.caption.bold())
                                    .foregroundStyle(.white)
                                    .opacity(isSelected ? 1 : 0)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var widgetsGrid: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Canlı Widget Önizlemeleri")
                .font(.headline)
                .foregroundStyle(.white)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(filteredWidgets) { kind in
                    let active = store.isWidgetActive(kind)
                    GlassCard(cornerRadius: store.config.cornerRadius) {
                        VStack(spacing: 10) {
                            widgetPreview(kind)
                                .frame(height: 126)

                            Button {
                                withAnimation(.spring(duration: 0.25)) {
                                    store.toggleWidget(kind)
                                }
                            } label: {
                                Label(
                                    active ? "Eklendi" : "Ekle",
                                    systemImage: active ? "checkmark.circle.fill" : "plus.circle"
                                )
                                .font(.caption.weight(.semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 6)
                                .background(
                                    active ? store.config.selectedAccent.color : Color.white.opacity(0.14),
                                    in: Capsule()
                                )
                                .foregroundStyle(.white)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
        }
    }

    private var themesDetailList: some View {
        VStack(spacing: 10) {
            ForEach(DashboardTheme.allCases) { theme in
                Button {
                    withAnimation { store.config.selectedTheme = theme }
                } label: {
                    GlassCard(cornerRadius: 14) {
                        HStack(spacing: 14) {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(LinearGradient(colors: theme.gradientColors, startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 64, height: 42)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(theme.title)
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.white)
                                Text("Yüksek kontrastlı gece sürüş paleti")
                                    .font(.caption)
                                    .foregroundStyle(.white.opacity(0.65))
                            }
                            Spacer()
                            if store.config.selectedTheme == theme {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(store.config.selectedAccent.color)
                            }
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var layoutsPreview: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Geniş Ekran Düzen Önizlemesi")
                .font(.headline)
                .foregroundStyle(.white)

            GlassCard(cornerRadius: 20) {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(store.config.activeWidgets) { kind in
                            widgetPreview(kind)
                                .frame(width: 155, height: 155)
                                .padding(10)
                                .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: store.config.cornerRadius))
                        }
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func widgetPreview(_ kind: DashboardWidgetKind) -> some View {
        switch kind {
        case .weatherTime:
            WeatherTimeCardView(config: store.config)
        case .speedTrip:
            SpeedTripCardView(config: store.config)
        case .mediaPlayer:
            MediaPlayerCardView(config: store.config) {
                store.config.metrics.isPlaying.toggle()
            }
        case .vehicleStatus:
            VehicleStatusCardView(config: store.config)
        }
    }
}
