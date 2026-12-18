import SwiftUI
import SwiftData

@main
struct HomePulseApp: App {
    @StateObject private var monitoring = MonitoringStore()
    private let container: ModelContainer?

    init() {
        let configuration = ModelConfiguration(cloudKitDatabase: .none)
        container = try? ModelContainer(for: ServerConnection.self, configurations: configuration)
    }

    var body: some Scene {
        WindowGroup {
            if let container {
                TabView {
                    NavigationStack { DashboardView() }
                        .tabItem { Label("Dashboard", systemImage: "house") }
                    NavigationStack { ResourcesView() }
                        .tabItem { Label("Resources", systemImage: "chart.bar") }
                    NavigationStack { SettingsView() }
                        .tabItem { Label("Settings", systemImage: "gearshape") }
                }
                .environmentObject(monitoring)
                .modelContainer(container)
                .preferredColorScheme(.dark)
                .tint(.cyan)
            } else {
                ContentUnavailableView("Storage unavailable", systemImage: "externaldrive.badge.exclamationmark",
                    description: Text("Connection storage could not be opened. Restart the app or contact the team."))
                    .preferredColorScheme(.dark)
            }
        }
    }
}
