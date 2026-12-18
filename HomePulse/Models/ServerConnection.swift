import Foundation
import SwiftData

@Model
final class ServerConnection {
    var name: String
    var address: String
    var allowHTTP: Bool
    var createdAt: Date
    // Ссылка на Keychain, а не значение секрета и не дополнительный ID модели.
    var tokenReference: String?

    init(name: String, address: String, allowHTTP: Bool = false,
         createdAt: Date = .now, tokenReference: String? = nil) {
        self.name = name
        self.address = address
        self.allowHTTP = allowHTTP
        self.createdAt = createdAt
        self.tokenReference = tokenReference
    }
}
