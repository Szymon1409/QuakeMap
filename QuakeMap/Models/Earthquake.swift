import Foundation
import CoreLocation

enum MagnitudeLevel {
    case low
    case moderate
    case high

    var label: String {
        switch self {
        case .low: return "Słaby"
        case .moderate: return "Umiarkowany"
        case .high: return "Silny"
        }
    }
}

struct Earthquake: Identifiable {
    let id: String
    let magnitude: Double
    let place: String
    let time: Date
    let coordinate: CLLocationCoordinate2D


    var level: MagnitudeLevel {
        if magnitude >= 5.0 { return .high }
        if magnitude >= 3.0 { return .moderate }
        return .low
    }

    var magnitudeText: String {
        Self.magnitudeText(for: magnitude)
    }

    static func magnitudeText(for value: Double) -> String {
        String(format: "M %.1f", value)
    }

    func distance(from location: CLLocation) -> CLLocationDistance {
        let epicenter = CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
        return epicenter.distance(from: location)
    }

    func distanceText(from location: CLLocation?) -> String {
        guard let location else { return "Brak lokalizacji" }
        let meters = distance(from: location)
        if meters < 1000 {
            return String(format: "%.0f m", meters)
        }
        return String(format: "%.0f km", meters / 1000)
    }
}
