import Foundation

// Post quote structure
struct UserQuote: Identifiable, Codable, Equatable {
    let id: UUID
    var text: String
    var createdAt: Date

    init(
        id: UUID = UUID(),
        text: String,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.text = text
        self.createdAt = createdAt
    }
}
