import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: DashboardStore
    @State private var selectedTab: AppTab = .explore

    enum AppTab: String {
        case explore, editor, myCar, settings
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            ExploreView()
                .tabItem {
                    Label("Keşfet", systemImage: "safari.fill")
                }
                .tag(AppTab.explore)

            EditorView()
                .tabItem {
                    Label("Düzenleyici", systemImage: "slider.horizontal.3")
                }
                .tag(AppTab.editor)

            MyCarView()
                .tabItem {
                    Label("Aracım", systemImage: "car.fill")
                }
                .tag(AppTab.myCar)

            SettingsView()
                .tabItem {
                    Label("Ayarlar", systemImage: "gearshape.fill")
                }
                .tag(AppTab.settings)
        }
        .tint(store.config.selectedAccent.color)
    }
}
