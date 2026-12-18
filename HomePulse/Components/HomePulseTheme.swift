import SwiftUI

enum HomePulseTheme {
    static let background = Color.black
    static let card = Color(red: 0.11, green: 0.11, blue: 0.12)
}

extension HealthStatus {
    var color: Color {
        switch self {
        case .normal: return Color(red: 0.35, green: 0.90, blue: 0.55)
        case .warning: return Color(red: 1, green: 0.72, blue: 0.28)
        case .critical: return Color(red: 1, green: 0.45, blue: 0.42)
        }
    }

    var symbol: String {
        switch self {
        case .normal: return "checkmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .critical: return "xmark.octagon.fill"
        }
    }
}

extension ResourceMetric {
    var accentColor: Color {
        switch systemImage {
        case "cpu": return Color(red: 0.60, green: 0.62, blue: 1)
        case "memorychip": return Color(red: 1, green: 0.45, blue: 1)
        default: return Color(red: 1, green: 0.70, blue: 0.30)
        }
    }

    var progressColor: Color {
        status == .normal ? accentColor : status.color
    }
}
