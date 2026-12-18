import Foundation

struct ServerStatus {
    let isOnline: Bool
    let uptime: String
}
struct InternetStatus {
    let isOnline: Bool
    let externalIP: String
    let ping: Int
}
struct SystemMetrics {
    let resources: [ResourceMetric]
}
struct MonitoringSnapshot {
    let server: ServerStatus
    let internet: InternetStatus
    let metrics: SystemMetrics
    let overallStatus: HealthStatus
    let lastCheck: String
}
enum MonitoringScenario: String, CaseIterable, Identifiable {
    case healthy = "Healthy"
    case diskCritical = "Disk Critical"
    var id: Self { self }
}
