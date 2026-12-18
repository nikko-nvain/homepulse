protocol MonitoringService {
    func snapshot(for scenario: MonitoringScenario) -> MonitoringSnapshot
}

struct MockMonitoringService: MonitoringService {
    func snapshot(for scenario: MonitoringScenario) -> MonitoringSnapshot {
        let disk = scenario == .diskCritical ? 95 : 74
        let status: HealthStatus = disk >= 90 ? .critical : .normal
        return MonitoringSnapshot(
            server: ServerStatus(isOnline: true, uptime: "14d 8h"),
            internet: InternetStatus(isOnline: true, externalIP: "123.45.67.89", ping: 32),
            metrics: SystemMetrics(resources: [
                ResourceMetric(name: "CPU", value: 35, status: .normal, systemImage: "cpu"),
                ResourceMetric(name: "RAM", value: 62, status: .normal, systemImage: "memorychip"),
                ResourceMetric(name: "Disk Storage", value: disk, status: status, systemImage: "internaldrive")
            ]),
            overallStatus: status,
            lastCheck: "22:50"
        )
    }
}
