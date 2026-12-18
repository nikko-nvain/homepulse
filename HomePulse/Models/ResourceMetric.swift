import Foundation

struct ResourceMetric: Identifiable {
    let id = UUID()
    let name: String
    let value: Int
    let status: HealthStatus
    let systemImage: String
}

extension ResourceMetric {
    // Один учебный снимок. Статические записи сохраняют UUID при обновлении UI.
    static let samples = [
        ResourceMetric(
            name: "CPU",
            value: 35,
            status: .normal,
            systemImage: "cpu"
        ),
        ResourceMetric(
            name: "RAM",
            value: 62,
            status: .normal,
            systemImage: "memorychip"
        ),
        ResourceMetric(
            name: "Disk Storage",
            value: 95,
            status: .critical,
            systemImage: "internaldrive"
        )
    ]
}
