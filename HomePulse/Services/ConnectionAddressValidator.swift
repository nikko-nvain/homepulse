import Foundation

struct ConnectionAddressValidator {
    static func normalizedAddress(_ raw: String, allowHTTP: Bool) -> String? {
        let text = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty,
              !text.unicodeScalars.contains(where: CharacterSet.whitespacesAndNewlines.contains),
              let parts = URLComponents(string: text),
              let scheme = parts.scheme?.lowercased(),
              scheme == "https" || (scheme == "http" && allowHTTP),
              let host = parts.host, !host.isEmpty,
              !host.contains(" "),
              parts.user == nil, parts.password == nil,
              parts.fragment == nil else { return nil }
        if let port = parts.port, !(1...65535).contains(port) { return nil }
        return parts.url?.absoluteString
    }
}
