import SwiftUI

struct StatusBadge: View {
    let status: HealthStatus

    var body: some View {
        Label(status.rawValue, systemImage: status.symbol)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(status.color)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(status.color.opacity(0.14), in: Capsule())
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Status: \(status.rawValue)")
    }
}
