import SwiftUI

// MARK: - Themes & Colors

enum DashboardTheme: String, CaseIterable, Codable, Identifiable {
    case carbonDark
    case midnightNebula
    case synthwaveGrid
    case matteObsidian

    var id: String { rawValue }

    var title: String {
        switch self {
        case .carbonDark: return "Carbon Dark"
        case .midnightNebula: return "Midnight Nebula"
        case .synthwaveGrid: return "Synthwave Grid"
        case .matteObsidian: return "Matte Obsidian"
        }
    }

    var gradientColors: [Color] {
        switch self {
        case .carbonDark:
            return [Color(hex: 0x161B24), Color(hex: 0x0B0E14)]
        case .midnightNebula:
            return [Color(hex: 0x1A153A), Color(hex: 0x0B1020), Color(hex: 0x1E1028)]
        case .synthwaveGrid:
            return [Color(hex: 0x0B1F3A), Color(hex: 0x1B1033), Color(hex: 0x090D16)]
        case .matteObsidian:
            return [Color(hex: 0x1F242B), Color(hex: 0x12151A)]
        }
    }
}

enum AccentPalette: String, CaseIterable, Codable, Identifiable {
    case electricBlue
    case emerald
    case amber
    case violet

    var id: String { rawValue }

    var title: String {
        switch self {
        case .electricBlue: return "Elektrik Mavi"
        case .emerald: return "Zümrüt Yeşil"
        case .amber: return "Kehribar"
        case .violet: return "Mor"
        }
    }

    var color: Color {
        switch self {
        case .electricBlue: return Color(hex: 0x2F80FF)
        case .emerald: return Color(hex: 0x2ECC71)
        case .amber: return Color(hex: 0xFF9F1C)
        case .violet: return Color(hex: 0x8B5CF6)
        }
    }
}

enum MeasurementSystem: String, CaseIterable, Codable, Identifiable {
    case metric
    case imperial

    var id: String { rawValue }

    var title: String {
        switch self {
        case .metric: return "Metrik (km/h, °C)"
        case .imperial: return "Emperyal (mph, °F)"
        }
    }

    var speedUnit: String { self == .metric ? "km/h" : "mph" }
    var distanceUnit: String { self == .metric ? "km" : "mi" }
    var tempUnit: String { self == .metric ? "°C" : "°F" }
    var pressureUnit: String { self == .metric ? "bar" : "PSI" }
}

// MARK: - Widgets

enum DashboardWidgetKind: String, CaseIterable, Codable, Identifiable {
    case weatherTime
    case speedTrip
    case mediaPlayer
    case vehicleStatus

    var id: String { rawValue }

    var title: String {
        switch self {
        case .weatherTime: return "Hava & Saat"
        case .speedTrip: return "Hız & Sürüş"
        case .mediaPlayer: return "Medya Oynatıcı"
        case .vehicleStatus: return "Araç Durumu"
        }
    }

    var subtitle: String {
        switch self {
        case .weatherTime: return "Saat, sıcaklık ve haftalık tahmin"
        case .speedTrip: return "Anlık hız göstergesi ve menzil"
        case .mediaPlayer: return "Çalan parça ve kontrol düğmeleri"
        case .vehicleStatus: return "Şarj, lastik basıncı ve motor ısısı"
        }
    }

    var iconName: String {
        switch self {
        case .weatherTime: return "cloud.sun.fill"
        case .speedTrip: return "speedometer"
        case .mediaPlayer: return "music.note"
        case .vehicleStatus: return "car.fill"
        }
    }
}

// MARK: - Vehicle & Media Metrics

struct VehicleMetrics: Codable, Equatable {
    var speedKmh: Double = 88
    var tripDistanceKm: Double = 142
    var rangeKm: Double = 365
    var batteryPercent: Int = 88
    var fuelRangeKm: Double = 460
    var temperatureC: Double = 22
    var engineTempC: Double = 86
    var frontLeftPsi: Double = 34
    var frontRightPsi: Double = 34
    var rearLeftPsi: Double = 34
    var rearRightPsi: Double = 34
    var weatherCondition: String = "Parçalı Bulutlu"
    var trackTitle: String = "Midnight Drive"
    var trackArtist: String = "Aero Synth"
    var isPlaying: Bool = true
}

// MARK: - Persisted App Config

struct DashboardConfig: Codable, Equatable {
    var selectedTheme: DashboardTheme = .carbonDark
    var selectedAccent: AccentPalette = .electricBlue
    var measurementSystem: MeasurementSystem = .metric
    var activeWidgets: [DashboardWidgetKind] = DashboardWidgetKind.allCases
    var cornerRadius: Double = 18
    var metrics: VehicleMetrics = VehicleMetrics()
}

// MARK: - Color Hex Helper

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: alpha
        )
    }
}
