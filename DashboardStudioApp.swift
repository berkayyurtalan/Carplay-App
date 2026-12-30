import SwiftUI

@main
struct DashboardStudioApp: App {
    @StateObject private var store = DashboardStore.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .preferredColorScheme(.dark)
        }
    }
}
