import SwiftUI

struct EditorView: View {
    @EnvironmentObject private var store: DashboardStore

    var body: some View {
        NavigationStack {
            List {
                Section("Araç Ekranı Canlı Önizleme") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(store.config.activeWidgets) { kind in
                                previewTile(kind)
                                    .frame(width: 162, height: 156)
                                    .padding(12)
                                    .background(
                                        LinearGradient(
                                            colors: store.config.selectedTheme.gradientColors,
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        in: RoundedRectangle(cornerRadius: store.config.cornerRadius, style: .continuous)
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: store.config.cornerRadius, style: .continuous)
                                            .stroke(Color.white.opacity(0.16), lineWidth: 1)
                                    )
                            }
                        }
                        .padding(.vertical, 6)
                    }
                    .listRowBackground(Color.clear)
                }

                Section("Görünüm Ayarları") {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Köşe Yuvarlaklığı")
                            Spacer()
                            Text("\(Int(store.config.cornerRadius)) pt")
                                .foregroundStyle(.secondary)
                        }
                        Slider(value: $store.config.cornerRadius, in: 10...28, step: 1)
                    }
                }

                Section("Aktif Widget Sıralaması (Sürükleyerek Taşı)") {
                    ForEach(store.config.activeWidgets) { kind in
                        HStack(spacing: 12) {
                            Image(systemName: kind.iconName)
                                .foregroundStyle(store.config.selectedAccent.color)
                                .frame(width: 24)
                            VStack(alignment: .leading) {
                                Text(kind.title)
                                Text(kind.subtitle)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .onMove { source, destination in
                        store.config.activeWidgets.move(fromOffsets: source, toOffset: destination)
                    }
                }

                Section("Tüm Widget'lar") {
                    ForEach(DashboardWidgetKind.allCases) { kind in
                        Toggle(isOn: Binding(
                            get: { store.isWidgetActive(kind) },
                            set: { _ in store.toggleWidget(kind) }
                        )) {
                            Label(kind.title, systemImage: kind.iconName)
                        }
                    }
                }
            }
            .navigationTitle("Düzenleyici")
            .toolbar {
                EditButton()
            }
        }
    }

    @ViewBuilder
    private func previewTile(_ kind: DashboardWidgetKind) -> some View {
        switch kind {
        case .weatherTime: WeatherTimeCardView(config: store.config)
        case .speedTrip: SpeedTripCardView(config: store.config)
        case .mediaPlayer:
            MediaPlayerCardView(config: store.config) {
                store.config.metrics.isPlaying.toggle()
            }
        case .vehicleStatus: VehicleStatusCardView(config: store.config)
        }
    }
}
