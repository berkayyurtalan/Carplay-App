import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var store: DashboardStore
    @State private var showResetAlert = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Birim Sistemi") {
                    Picker("Ölçü Birimleri", selection: $store.config.measurementSystem) {
                        ForEach(MeasurementSystem.allCases) { unit in
                            Text(unit.title).tag(unit)
                        }
                    }
                    .pickerStyle(.inline)
                }

                Section("WidgetKit & App Group Durumu") {
                    HStack {
                        Text("Grup Kimliği")
                        Spacer()
                        Text(DashboardStore.appGroupID)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    HStack {
                        Text("Bağlantı")
                        Spacer()
                        Label(
                            store.isUsingAppGroup ? "Aktif" : "Yerel Yedek",
                            systemImage: store.isUsingAppGroup ? "checkmark.circle.fill" : "exclamationmark.triangle.fill"
                        )
                        .font(.caption)
                        .foregroundStyle(store.isUsingAppGroup ? .green : .orange)
                    }
                }

                Section {
                    Button("Varsayılan Ayarlara Sıfırla", role: .destructive) {
                        showResetAlert = true
                    }
                }
            }
            .navigationTitle("Ayarlar")
            .alert("Tüm özelleştirmeler sıfırlansın mı?", isPresented: $showResetAlert) {
                Button("Sıfırla", role: .destructive) {
                    store.resetToDefaults()
                }
                Button("Vazgeç", role: .cancel) {}
            }
        }
    }
}
