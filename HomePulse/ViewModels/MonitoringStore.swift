import Combine

@MainActor
final class MonitoringStore: ObservableObject {
    @Published var selectedScenario: MonitoringScenario = .healthy {
        didSet { snapshot = service.snapshot(for: selectedScenario) }
    }
    @Published private(set) var snapshot: MonitoringSnapshot
    private let service: any MonitoringService

    init(service: any MonitoringService = MockMonitoringService()) {
        self.service = service
        self.snapshot = service.snapshot(for: .healthy)
    }
}
