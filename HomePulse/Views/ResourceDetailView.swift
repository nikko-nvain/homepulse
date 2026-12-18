import SwiftUI

struct ResourceDetailView: View {
    let metric: ResourceMetric
    @State private var showStatusGuide = false

    // Время приходит из того же снимка MonitoringService.
    let lastCheck: String

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                usageCard
                Button(showStatusGuide ? "Hide Status Guide" : "Show Status Guide") {
                    showStatusGuide.toggle()
                }
                .frame(minHeight: 44)
                .buttonStyle(.borderedProminent)
                .tint(.cyan)
                .foregroundStyle(.black)
                .accessibilityHint("Shows or hides the resource status thresholds")

                if showStatusGuide {
                    StatusGuide()
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(HomePulseTheme.background)
        .navigationTitle("Resource Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(HomePulseTheme.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .preferredColorScheme(.dark)
    }

    private var usageCard: some View {
        VStack(alignment: .leading, spacing: 20) {
            Label(metric.name, systemImage: metric.systemImage)
                .font(.title2.weight(.bold))
                .foregroundStyle(metric.accentColor)
            HStack(alignment: .firstTextBaseline) {
                Text("Usage")
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(metric.value)%")
                    .font(.largeTitle.weight(.bold))
                    .monospacedDigit()
            }
            ProgressView(value: Double(metric.value), total: 100)
                .tint(metric.progressColor)
                .accessibilityLabel("\(metric.name) usage")
                .accessibilityValue("\(metric.value) percent")
            StatusBadge(status: metric.status)
            Divider()
            VStack(alignment: .leading, spacing: 6) {
                Text("Last Check")
                    .foregroundStyle(.secondary)
                Text(lastCheck)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(HomePulseTheme.card, in: RoundedRectangle(cornerRadius: 22))
    }
}

#Preview("Disk Critical") {
    NavigationStack {
        ResourceDetailView(metric: ResourceMetric.samples[2],
            lastCheck: MockMonitoringService().snapshot(for: .diskCritical).lastCheck)
    }
}
