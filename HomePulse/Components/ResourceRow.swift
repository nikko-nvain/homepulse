import SwiftUI

struct ResourceRow: View {
    let metric: ResourceMetric

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 14) {
                Image(systemName: metric.systemImage)
                    .font(.title2)
                    .foregroundStyle(.black)
                    .frame(width: 52, height: 52)
                    .background(metric.accentColor, in: RoundedRectangle(cornerRadius: 14))
                Text(metric.name)
                    .font(.title3.weight(.semibold))
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 8)
                Text("\(metric.value)%")
                    .font(.title2.weight(.bold))
                    .monospacedDigit()
                    .lineLimit(1)
            }
                VStack(alignment: .leading, spacing: 8) {
                    Label(metric.name, systemImage: metric.systemImage).font(.title3.bold())
                    Text("\(metric.value)%").font(.title2.bold()).monospacedDigit()
                }
            }
            HStack {
                Text("Usage")
                    .foregroundStyle(.secondary)
                Spacer()
                StatusBadge(status: metric.status)
            }
            ProgressView(value: Double(metric.value), total: 100)
                .tint(metric.progressColor)
                .accessibilityLabel("\(metric.name) usage")
                .accessibilityValue("\(metric.value) percent")
        }
        .padding(20)
        .frame(minHeight: 44)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(HomePulseTheme.card, in: RoundedRectangle(cornerRadius: 22))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(metric.name), \(metric.status.rawValue)")
        .accessibilityValue("\(metric.value) percent")
        .accessibilityHint("Opens resource details")
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(metric.accentColor.opacity(0.25), lineWidth: 1)
        }
    }
}
