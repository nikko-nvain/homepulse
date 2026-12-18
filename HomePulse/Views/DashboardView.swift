import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var monitoring: MonitoringStore
    private var snapshot: MonitoringSnapshot { monitoring.snapshot }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                Text("Demo · Sample data").font(.subheadline).foregroundStyle(.secondary)
                VStack(alignment: .leading, spacing: 12) {
                    Label(snapshot.overallStatus == .normal ? "Everything is OK" : "There is a problem",
                          systemImage: snapshot.overallStatus.symbol)
                        .font(.title2.bold())
                    StatusBadge(status: snapshot.overallStatus)
                }
                .padding(22)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(snapshot.overallStatus.color.opacity(0.16), in: RoundedRectangle(cornerRadius: 22))
                VStack(alignment: .leading, spacing: 12) {
                    Label("Server", systemImage: "server.rack").font(.headline)
                    Text(snapshot.server.isOnline ? "Server Online" : "Server Offline").font(.title2.bold())
                    Text(snapshot.overallStatus == .critical ? "Disk Critical" : "Normal")
                        .foregroundStyle(snapshot.overallStatus.color)
                    Text("Uptime: \(snapshot.server.uptime)").foregroundStyle(.secondary)
                }
                .padding(22)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(HomePulseTheme.card, in: RoundedRectangle(cornerRadius: 22))
                NavigationLink {
                    ResourcesView()
                } label: {
                    VStack(alignment: .leading, spacing: 16) {
                        Label("Resources", systemImage: "chart.bar").font(.headline)
                        ForEach(snapshot.metrics.resources) { metric in
                            HStack {
                                Text(metric.name).fixedSize(horizontal: false, vertical: true)
                                Spacer()
                                Text("\(metric.value)% · \(metric.status.rawValue)")
                                    .foregroundStyle(metric.status.color)
                            }
                        }
                        Label("View Resources", systemImage: "arrow.right")
                            .font(.headline).foregroundStyle(.cyan).frame(minHeight: 44)
                    }
                    .padding(22)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(HomePulseTheme.card, in: RoundedRectangle(cornerRadius: 22))
                }
                .buttonStyle(.plain)
                .accessibilityHint("Opens CPU, RAM and disk details")
                VStack(alignment: .leading, spacing: 12) {
                    Label("Internet Online", systemImage: "network").font(.headline)
                    Text("External IP: \(snapshot.internet.externalIP)")
                    Text("Ping: \(snapshot.internet.ping) ms")
                    Text("Last Check: \(snapshot.lastCheck)").foregroundStyle(.secondary)
                }
                .padding(22)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(HomePulseTheme.card, in: RoundedRectangle(cornerRadius: 22))
            }.padding(20)
        }
        .background(HomePulseTheme.background)
        .navigationTitle("HomePulse")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink { SettingsView() } label: {
                    Image(systemName: "gearshape").frame(minWidth: 44, minHeight: 44)
                }
                .accessibilityLabel("Settings")
                .accessibilityHint("Opens monitoring scenarios and saved connections")
            }
        }
    }
}

#Preview("Dashboard") {
    NavigationStack { DashboardView() }
        .environmentObject(MonitoringStore())
        .modelContainer(for: ServerConnection.self, inMemory: true)
        .preferredColorScheme(.dark)
}
