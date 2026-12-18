import SwiftUI
import SwiftData

struct ConnectionsView: View {
    var isLive = true
    @Query(sort: \ServerConnection.createdAt, order: .reverse)
    private var connections: [ServerConnection]
    @State private var showAddServer = false

    var body: some View {
        ZStack {
            List(connections) { connection in
                ConnectionRow(connection: connection)
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .opacity(isLive ? 1 : 0)
            .allowsHitTesting(isLive)
            .accessibilityHidden(!isLive)
            if !isLive {
                ContentUnavailableView("Demo Mode", systemImage: "play.rectangle",
                    description: Text("Choose Live to manage saved server connections."))
            } else if connections.isEmpty {
                ContentUnavailableView("No saved servers", systemImage: "server.rack",
                    description: Text("Use Add Server to save your first connection."))
            }
        }
        .background(HomePulseTheme.background)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { showAddServer = true } label: {
                    Label("Add Server", systemImage: "plus").frame(minHeight: 44)
                }
                .disabled(!isLive)
                .accessibilityHint("Opens a form for a new server connection")
            }
        }
        .sheet(isPresented: $showAddServer) { AddServerView() }
    }
}

#Preview("Connections") {
    NavigationStack { ConnectionsView().navigationTitle("Connections") }
        .modelContainer(for: ServerConnection.self, inMemory: true)
        .preferredColorScheme(.dark)
}
