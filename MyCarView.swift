import SwiftUI

struct MyCarView: View {
    @EnvironmentObject private var store: DashboardStore

    var body: some View {
        NavigationStack {
            Form {
                Section("Canlı Sürüş Değerleri (Widget'lara Senkronize)") {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Hız")
                            Spacer()
                            Text("\(store.formattedSpeed(store.config.metrics.speedKmh)) \(store.config.measurementSystem.speedUnit)")
                                .foregroundStyle(.secondary)
                        }
                        Slider(value: $store.config.metrics.speedKmh, in: 0...220, step: 1)
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Şarj / Batarya")
                            Spacer()
                            Text("%\(store.config.metrics.batteryPercent)")
                                .foregroundStyle(.secondary)
                        }
                        Slider(
                            value: Binding(
                                get: { Double(store.config.metrics.batteryPercent) },
                                set: { store.config.metrics.batteryPercent = Int($0) }
                            ),
                            in: 0...100,
                            step: 1
                        )
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Tahmini Menzil")
                            Spacer()
                            Text("\(store.formattedDistance(store.config.metrics.rangeKm)) \(store.config.measurementSystem.distanceUnit)")
                                .foregroundStyle(.secondary)
                        }
                        Slider(value: $store.config.metrics.rangeKm, in: 0...650, step: 5)
                    }
                }

                Section("Lastik Basınçları") {
                    pressureRow("Ön Sol", value: $store.config.metrics.frontLeftPsi)
                    pressureRow("Ön Sağ", value: $store.config.metrics.frontRightPsi)
                    pressureRow("Arka Sol", value: $store.config.metrics.rearLeftPsi)
                    pressureRow("Arka Sağ", value: $store.config.metrics.rearRightPsi)
                }

                Section("Medya Bilgisi") {
                    TextField("Parça Adı", text: $store.config.metrics.trackTitle)
                    TextField("Sanatçı", text: $store.config.metrics.trackArtist)
                    Toggle("Oynatılıyor", isOn: $store.config.metrics.isPlaying)
                }
            }
            .navigationTitle("Aracım")
        }
    }

    private func pressureRow(_ title: String, value: Binding<Double>) -> some View {
        HStack {
            Text(title)
            Spacer()
            Stepper(
                "\(store.formattedPressure(value.wrappedValue)) \(store.config.measurementSystem.pressureUnit)",
                value: value,
                in: 24...45,
                step: 1
            )
        }
    }
}
