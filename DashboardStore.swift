import Foundation
import SwiftUI
#if canImport(WidgetKit)
import WidgetKit
#endif

/// Hem ana uygulama hem de WidgetKit uzantısı tarafından paylaşılan yapılandırma deposu.
/// Xcode'da Signing & Capabilities -> App Groups üzerinden aynı grup ID'sini tanımlayın.
final class DashboardStore: ObservableObject {
    static let appGroupID = "group.com.yourcompany.dashboardstudio"
    static let configKey = "dashboard_studio_config_v1"

    static let shared = DashboardStore()

    @Published var config: DashboardConfig {
        didSet {
            save()
        }
    }

    private let defaults: UserDefaults

    init(userDefaults: UserDefaults? = nil) {
        if let userDefaults {
            self.defaults = userDefaults
        } else if let groupDefaults = UserDefaults(suiteName: Self.appGroupID) {
            self.defaults = groupDefaults
        } else {
            self.defaults = .standard
        }
        self.config = Self.load(from: self.defaults)
    }

    var isUsingAppGroup: Bool {
        UserDefaults(suiteName: Self.appGroupID) != nil
    }

    static func load(from defaults: UserDefaults? = nil) -> DashboardConfig {
        let store = defaults ?? UserDefaults(suiteName: appGroupID) ?? .standard
        guard let data = store.data(forKey: configKey),
              let decoded = try? JSONDecoder().decode(DashboardConfig.self, from: data) else {
            return DashboardConfig()
        }
        return decoded
    }

    func save() {
        guard let data = try? JSONEncoder().encode(config) else { return }
        defaults.set(data, forKey: Self.configKey)
        #if canImport(WidgetKit)
        WidgetCenter.shared.reloadAllTimelines()
        #endif
    }

    func toggleWidget(_ kind: DashboardWidgetKind) {
        if let index = config.activeWidgets.firstIndex(of: kind) {
            if config.activeWidgets.count > 1 {
                config.activeWidgets.remove(at: index)
            }
        } else {
            config.activeWidgets.append(kind)
        }
    }

    func isWidgetActive(_ kind: DashboardWidgetKind) -> Bool {
        config.activeWidgets.contains(kind)
    }

    func resetToDefaults() {
        config = DashboardConfig()
    }

    // MARK: - Unit Formatters

    func formattedSpeed(_ kmh: Double) -> Int {
        config.measurementSystem == .metric ? Int(kmh.rounded()) : Int((kmh * 0.621371).rounded())
    }

    func formattedDistance(_ km: Double) -> Int {
        config.measurementSystem == .metric ? Int(km.rounded()) : Int((km * 0.621371).rounded())
    }

    func formattedTemp(_ celsius: Double) -> Int {
        config.measurementSystem == .metric ? Int(celsius.rounded()) : Int(((celsius * 9 / 5) + 32).rounded())
    }

    func formattedPressure(_ psi: Double) -> String {
        if config.measurementSystem == .metric {
            return String(format: "%.1f", psi * 0.0689476)
        }
        return String(format: "%.0f", psi)
    }
}
