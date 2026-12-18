import SwiftUI

struct StatusGuide: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Status Guide")
                .font(.headline)
            guideRow(.normal, range: "Below 80%")
            Divider()
            guideRow(.warning, range: "80% to below 90%")
            Divider()
            guideRow(.critical, range: "90% or higher")
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(HomePulseTheme.card, in: RoundedRectangle(cornerRadius: 22))
    }

    private func guideRow(_ status: HealthStatus, range: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(status.rawValue, systemImage: status.symbol)
                .foregroundStyle(status.color)
                .font(.subheadline.weight(.semibold))
            Text(range)
                .font(.subheadline)
        }
    }
}
