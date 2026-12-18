import Foundation
import SwiftUI
import SwiftData

struct AddServerView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var address = ""
    @State private var token = ""
    @State private var allowHTTP = false
    @State private var isSaving = false
    @State private var showError = false
    @State private var errorMessage = ""

    private var normalizedAddress: String? {
        ConnectionAddressValidator.normalizedAddress(address, allowHTTP: allowHTTP)
    }
    var body: some View {
        NavigationStack {
            Form {
                Section("Server") {
                    TextField("Server Name", text: $name).frame(minHeight: 44)
                        .accessibilityLabel("Server name, optional")
                    TextField("Server Address", text: $address).frame(minHeight: 44)
                        .keyboardType(.URL).textInputAutocapitalization(.never).autocorrectionDisabled()
                        .accessibilityLabel("Server address, required")
                        .accessibilityHint("Enter an HTTP or HTTPS URL")
                    SecureField("Server Token (optional)", text: $token).frame(minHeight: 44)
                        .textInputAutocapitalization(.never).autocorrectionDisabled()
                        .accessibilityHint("Saved in the device Keychain, never in the connection database")
                }.listRowBackground(HomePulseTheme.card)
                Section {
                    Toggle("Trusted LAN / VPN (allow HTTP)", isOn: $allowHTTP).frame(minHeight: 44)
                    if !address.isEmpty && normalizedAddress == nil {
                        Text("Enter a valid HTTP(S) URL. HTTP requires Trusted LAN / VPN.")
                            .font(.footnote).foregroundStyle(.orange)
                    }
                } footer: {
                    Text("Save stores settings on this device. Connection is not tested.")
                }.listRowBackground(HomePulseTheme.card)
                Section {
                    Button("Save") { saveConnection() }
                        .frame(minHeight: 44)
                        .buttonStyle(.borderedProminent).tint(.cyan).foregroundStyle(.black)
                        .disabled(normalizedAddress == nil || isSaving)
                        .accessibilityHint("Saves the connection locally and closes the form")
                }.listRowBackground(Color.clear)
            }
            .scrollContentBackground(.hidden).background(HomePulseTheme.background)
            .navigationTitle("Add Server").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }.frame(minHeight: 44).disabled(isSaving)
                }
            }
            .alert("Could not save connection", isPresented: $showError) {
                Button("OK", role: .cancel) { }
            } message: { Text(errorMessage) }
        }.preferredColorScheme(.dark).tint(.cyan)
    }

    private func saveConnection() {
        guard let normalizedAddress, !isSaving else { return }
        isSaving = true
        errorMessage = ""
        let cleanName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let reference = token.isEmpty ? nil : UUID().uuidString
        let keychain = KeychainService()
        do {
            if let reference { try keychain.save(token, reference: reference) }
            let connection = ServerConnection(
                name: cleanName.isEmpty ? "Home Server" : cleanName,
                address: normalizedAddress, allowHTTP: allowHTTP, tokenReference: reference)
            modelContext.insert(connection)
            try modelContext.save()
            dismiss()
        } catch {
            isSaving = false
            modelContext.rollback()
            if let reference {
                do { try keychain.remove(reference: reference) }
                catch { errorMessage = "Save failed. A Keychain item may need manual cleanup." }
            }
            if errorMessage.isEmpty { errorMessage = "Your connection was not saved. Please try again." }
            showError = true
        }
    }
}

#Preview("Add Server") {
    AddServerView().modelContainer(for: ServerConnection.self, inMemory: true)
}
