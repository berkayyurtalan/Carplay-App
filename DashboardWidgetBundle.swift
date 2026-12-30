import WidgetKit
import SwiftUI

@main
struct DashboardWidgetBundle: WidgetBundle {
    var body: some Widget {
        WeatherTimeWidget()
        SpeedTripWidget()
        MediaPlayerWidget()
        VehicleStatusWidget()
    }
}
