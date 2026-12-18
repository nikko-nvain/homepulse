import SwiftUI

struct ConnectionRow: View {
    let connection: ServerConnection

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                Label(connection.name, systemImage: "server.rack")
                    .font(.headline)
                Spacer(minLength: 8)
                Label("Saved", systemImage: "checkmark.circle.fill")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.cyan)
            }
            Text(connection.address)
                .font(.subheadline.monospaced())
                .foregroundStyle(.secondary)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
            Text("Trusted LAN / VPN: \(connection.allowHTTP ? "On" : "Off")")
                .font(.subheadline)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(HomePulseTheme.card, in: RoundedRectangle(cornerRadius: 22))
        .accessibilityElement(children: .combine)
        // Токен не выводится в строке или accessibilityLabel.
    }
}
