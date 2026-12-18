import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var monitoring: MonitoringStore
    @State private var isLive = false
    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                Picker("Monitoring Mode", selection: $isLive) {
                    Text("Demo").tag(false)
                    Text("Live").tag(true)
                }.pickerStyle(.segmented)
                if !isLive {
                    Picker("Scenario", selection: $monitoring.selectedScenario) {
                        ForEach(MonitoringScenario.allCases) { scenario in
                            Text(scenario.rawValue).tag(scenario)
                        }
                    }.pickerStyle(.segmented)
                }
                Text("Monitoring is simulated. Live saves connection settings only.")
                    .font(.footnote).foregroundStyle(.secondary)
            }.padding()
            ConnectionsView(isLive: isLive)
        }
        .background(HomePulseTheme.background)
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview("Settings") {
    NavigationStack { SettingsView() }
        .environmentObject(MonitoringStore())
        .modelContainer(for: ServerConnection.self, inMemory: true)
        .preferredColorScheme(.dark)
}
