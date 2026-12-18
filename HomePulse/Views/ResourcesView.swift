import SwiftUI

struct ResourcesView: View {
    @EnvironmentObject private var monitoring: MonitoringStore
    var body: some View {
        List(monitoring.snapshot.metrics.resources) { metric in
            NavigationLink {
                ResourceDetailView(metric: metric, lastCheck: monitoring.snapshot.lastCheck)
            } label: {
                ResourceRow(metric: metric)
            }
            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(HomePulseTheme.background)
        .navigationTitle("Resources")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(HomePulseTheme.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}

#Preview("Resources") {
    NavigationStack { ResourcesView() }
        .environmentObject(MonitoringStore())
        .preferredColorScheme(.dark)
}
